folder=$(mktemp -d) || exit 1
trap 'rm -rf -- "$folder"' EXIT
cd "$folder" || exit 1
printf 'T1 12\nT2 8\n' > accepted
printf 'T2 8\nT1 12\n' > incoming

if cmp -s accepted incoming; then
    echo 'Already received'
else
    rc=$?
    case $rc in
        1) echo 'Inspect changes' ;;
        *) echo 'Comparison failed' ;;
    esac
fi
