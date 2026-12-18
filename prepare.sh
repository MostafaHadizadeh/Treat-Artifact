cgcreate -a $USER -t $USER -g memory:limitmemory
echo $(($1*1024*1024*1024)) > /sys/fs/cgroup/limitmemory/memory.high

cat /sys/fs/cgroup/limitmemory/memory.high

echo 5 > /proc/sys/vm/page-cluster
echo 200 > /proc/sys/vm/swappiness
q=5
echo $q > /sys/kernel/mm/swap/blk_queue_ra

