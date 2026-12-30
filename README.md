# Treat: Swap Read-Ahead at Thread Granularity (FAST '27 artifact)

Treat keeps swap read-ahead state per thread instead of per VMA. This artifact currently covers the
GAPBS results (Fig. 10).

This repository provides the Treat kernel. For the baseline, build an unmodified **Linux 6.12.7**
from kernel.org. 

**Requirements:** an NVMe swap device, cgroup v2, `numactl`, cgroup-tools (cgcreate, cgexec). Paper setup: 2× Xeon Silver 4410Y
(24 hardware threads per socket), 256 GB DDR5, Dell DC NVMe swap.

## Getting Started Instructions

1. Build and install vanilla 6.12.7, Leap (you can find it in `comparison/`) and the Treat kernel (`linux-6.12.7/`) with the **same `.config`**.
2. Enable Treat (Treat kernel only):

| Setting | Value |
|---|---|
| Kernel config | `CONFIG_SWAP_PER_THREAD_RA=y` |
| `/sys/kernel/mm/swap/per_thread_ra_enabled` | `true` |
| `/sys/kernel/mm/swap/vma_ra_enabled` | `true` (default; Treat runs inside VMA read-ahead) |
| `/sys/kernel/mm/swap/pt_ra_reclaim_threshold` | hardware threads of the socket used (default `24`) |

3. Install GAPBS:

```bash
cd /mnt
git clone https://github.com/sbeamer/gapbs && cd gapbs && make
cd <path-to-Treat-Artifact-repository>
/mnt/gapbs/converter -g 26 -k20 -b kron.sg
/mnt/gapbs/converter -u 26 -k20 -b urand.sg
mkdir -p linux-log treat-log leap-log
```

4. Testing:

```bash
sudo bash create_swapfile.sh
# running all 90% tests under treat
sudo bash treat-all-90.sh 
# running all 80% tests under treat
sudo bash treat-all-80.sh 
# running all 90% tests under linux
sudo bash linux-all-90.sh 
# running all 80% tests under linux
sudo bash linux-all-80.sh
# running all 90% tests under leap
sudo bash leap-all-90.sh
# running all 80% tests under leap
sudo bash leap-all-80.sh
# comparing the results
bash compare-all.sh 
```

## Detailed Instructions

The scripts above run all six workloads in one boot. For numbers comparable to Fig. 10, reboot before each
workload and run it separately (first argument: memory limit in GiB, 10 = 90%, 9 = 80%):

```bash
#running bfs with ur graph under linux (90%)
numactl -N 0 sudo bash scripts/runner-ur-linux.sh 10 bfs > linux-log/bfs-ur-90.log 
#running cc with kron graph under treat (80%)
numactl -N 0 sudo bash scripts/runner-kron-treat.sh 9 cc > treat-log/cc-kron-80.log
# applications: pr, bfs, cc. graphs: ur, kron. schemes: linux, treat, leap.

# comparing the results of a single workload
bash scripts/compare-sep.sh pr-ur-90
```

Expected: the same behavior as shown in Fig. 10.

License: GPL-2.0.
