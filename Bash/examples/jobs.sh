#!/usr/bin/env bash
check_feed() {
    local market=$1
    sleep 0.1
    [[ $market == ABC ]]
}
markets=(ABC XYZ)
pids=()
for market in "${markets[@]}"; do
    check_feed "$market" &
    pids+=("$!")
done
failed=0
for i in "${!pids[@]}"; do
    if wait "${pids[i]}"; then
        printf '%s ready\n' "${markets[i]}"
    else
        printf '%s failed\n' "${markets[i]}" >&2
        failed=1
    fi
done
exit "$failed"
