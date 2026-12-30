mkdir leap-log

numactl -N 0 sudo bash scripts/runner-ur-leap.sh 10 bfs > leap-log/bfs-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-leap.sh 10 bfs > leap-log/bfs-kron-90.log

numactl -N 0 sudo bash scripts/runner-ur-leap.sh 10 cc > leap-log/cc-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-leap.sh 10 cc > leap-log/cc-kron-90.log

numactl -N 0 sudo bash scripts/runner-ur-leap.sh 10 pr > leap-log/pr-ur-90.log
numactl -N 0 sudo bash scripts/runner-kron-leap.sh 10 pr > leap-log/pr-kron-90.log
