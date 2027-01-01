session=2027-01-05
expected=(2027-01-04 2027-01-05)
eligible=no
for day in "${expected[@]}"; do
    if [[ $session == "$day" ]]; then
        eligible=yes
        break
    fi
done
printf '%s %s\n' "$session" "$eligible"
