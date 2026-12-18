# Treat: Swap Read-Ahead at Thread Granularity (FAST '27 artifact)

Treat keeps swap read-ahead state per thread instead of per VMA. This artifact currently covers the
GAPBS results (Fig. 10).

This repository provides only the Treat kernel. For the baseline, build an unmodified **Linux 6.12.7**
from kernel.org. The Leap port is not yet included.

**Requirements:** an NVMe swap device, cgroup v2, `numactl`. Paper setup: 2× Xeon Silver 4410Y
(24 hardware threads per socket), 256 GB DDR5, Dell DC NVMe swap, Debian 12.

## Getting Started Instructions

1. Build and install vanilla 6.12.7 and the Treat kernel (`linux-6.12.7/`) with the **same `.config`**.
2. Enable Treat (Treat kernel only):

| Setting | Value |
|---|---|
| Kernel config | `CONFIG_SWAP_PER_THREAD_RA=y` |
| `/sys/kernel/mm/swap/per_thread_ra_enabled` | `true` |
| `/sys/kernel/mm/swap/vma_ra_enabled` | `true` (default; Treat runs inside VMA read-ahead) |
| `/sys/kernel/mm/swap/pt_ra_reclaim_threshold` | hardware threads of the socket used (default `24`) |

3. Install GAPBS:

```bash
git clone https://github.com/sbeamer/gapbs && cd gapbs && make
```

4. Smoke test:

```bash
sudo bash create_swapfile.sh
```

Expected: the same behavior as shown in Fig. 10.

License: GPL-2.0.
