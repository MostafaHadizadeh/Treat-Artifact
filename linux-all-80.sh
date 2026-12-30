mkdir linux-log

numactl -N 0 sudo bash scripts/runner-ur-linux.sh 9 bfs > linux-log/bfs-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-linux.sh 9 bfs > linux-log/bfs-kron-80.log

numactl -N 0 sudo bash scripts/runner-ur-linux.sh 9 cc > linux-log/cc-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-linux.sh 9 cc > linux-log/cc-kron-80.log

numactl -N 0 sudo bash scripts/runner-ur-linux.sh 9 pr > linux-log/pr-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-linux.sh 9 pr > linux-log/pr-kron-80.log
