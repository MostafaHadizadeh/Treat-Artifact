mkdir linux-log

numactl -N 0 sudo bash scripts/runner-ur-linux.sh 10 bfs > linux-log/bfs-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-linux.sh 10 bfs > linux-log/bfs-kron-90.log

numactl -N 0 sudo bash scripts/runner-ur-linux.sh 10 cc > linux-log/cc-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-linux.sh 10 cc > linux-log/cc-kron-90.log

numactl -N 0 sudo bash scripts/runner-ur-linux.sh 10 pr > linux-log/pr-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-linux.sh 10 pr > linux-log/pr-kron-90.log
