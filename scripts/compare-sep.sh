python3 $PWD/seval.py $PWD/linux-log/$1.log > tmp.log
python3 $PWD/seval.py $PWD/treat-log/$1.log >> tmp.log
python3 $PWD/seval.py $PWD/leap-log/$1.log >> tmp.log

var_a=$(grep -oP 'GMean:\s*\K\S+' tmp.log | sed -n '1p')
var_b=$(grep -oP 'GMean:\s*\K\S+' tmp.log | sed -n '2p')
var_c=$(grep -oP 'GMean:\s*\K\S+' tmp.log | sed -n '3p')

echo "Linux: $var_a"
echo "Treat: $var_b"
echo "Leap:  $var_c"
echo "Speedup vs. Linux"

echo "Linux: 1"
awk -v a="$var_a" -v b="$var_b" 'BEGIN { printf "Treat: %.4f\n", a / b }'
awk -v a="$var_a" -v c="$var_c" 'BEGIN { printf "Leap: %.4f\n", a / c }'

rm tmp.log

