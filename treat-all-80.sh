mkdir treat-log

numactl -N 0 sudo bash scripts/runner-ur-treat.sh 9 bfs > treat-log/bfs-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-treat.sh 9 bfs > treat-log/bfs-kron-80.log

numactl -N 0 sudo bash scripts/runner-ur-treat.sh 9 cc > treat-log/cc-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-treat.sh 9 cc > treat-log/cc-kron-80.log

numactl -N 0 sudo bash scripts/runner-ur-treat.sh 9 pr > treat-log/pr-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-treat.sh 9 pr > treat-log/pr-kron-80.log
