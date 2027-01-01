set -- ABC
n=1
while getopts 'n:' opt; do
  n=$OPTARG
done
shift "$((OPTIND - 1))"
echo "$n $1"
