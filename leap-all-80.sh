mkdir leap-log 

numactl -N 0 sudo bash scripts/runner-ur-leap.sh 9 bfs > leap-log/bfs-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-leap.sh 9 bfs > leap-log/bfs-kron-80.log

numactl -N 0 sudo bash scripts/runner-ur-leap.sh 9 cc > leap-log/cc-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-leap.sh 9 cc > leap-log/cc-kron-80.log

numactl -N 0 sudo bash scripts/runner-ur-leap.sh 9 pr > leap-log/pr-ur-80.log
numactl -N 0 sudo bash scripts/runner-kron-leap.sh 9 pr > leap-log/pr-kron-80.log
