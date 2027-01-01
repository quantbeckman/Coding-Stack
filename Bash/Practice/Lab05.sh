ready=5
deadline=6
now=0
delay=1
while :; do
    printf 'Check %d\n' "$now"
    if (( now >= ready )); then
        echo 'Available'
        break
    fi
    if (( now + delay > deadline )); then
        echo 'No further check'
        break
    fi
    ((now += delay))
    ((delay *= 2))
done
