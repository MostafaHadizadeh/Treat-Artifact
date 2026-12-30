mkdir treat-log

numactl -N 0 sudo bash scripts/runner-ur-treat.sh 10 bfs > treat-log/bfs-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-treat.sh 10 bfs > treat-log/bfs-kron-90.log

numactl -N 0 sudo bash scripts/runner-ur-treat.sh 10 cc > treat-log/cc-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-treat.sh 10 cc > treat-log/cc-kron-90.log

numactl -N 0 sudo bash scripts/runner-ur-treat.sh 10 pr > treat-log/pr-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-treat.sh 10 pr > treat-log/pr-kron-90.log
