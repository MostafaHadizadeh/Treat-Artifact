
swapoff -a
swapon /mnt/swapfile

bash prepare.sh $1
#ptra=$2
q=5
echo 1 > /sys/kernel/mm/swap/vma_ra_enabled
echo 1 > /sys/kernel/mm/swap/per_thread_ra_enabled
echo $q > /sys/kernel/mm/swap/blk_queue_ra

for i in $(seq 1 10);
do
        echo $i/10
        # Reset page cache
        echo 3 > /proc/sys/vm/drop_caches

        cgexec -g memory:limitmemory /mnt/gapbs/$2 -f $PWD/urand.sg -n 10

done
