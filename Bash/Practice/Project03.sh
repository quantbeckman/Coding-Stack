set -eu
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
cp ../daily.sh ../totals.awk "$d/"
cd "$d"
printf 'ABC\t2\t1000\n' >good
bash daily.sh good
cp daily.tsv saved
printf 'ABC\t2\n' >bad
if bash daily.sh bad 2>log; then
    exit 1
else
    [[ $? == 2 ]] || exit 1
fi
cmp saved daily.tsv
echo 'Previous report intact'
