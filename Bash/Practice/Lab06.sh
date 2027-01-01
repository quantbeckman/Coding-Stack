report='close report.tsv'
target='archive:/incoming/'
cmd=(scp -B "./$report" "$target")

inspect() {
    printf 'Arguments %d\n' "$#"
    local i=0 word
    for word in "$@"; do
        printf '%d <%s>\n' "$i" "$word"
        ((i += 1))
    done
}
inspect "${cmd[@]}"
