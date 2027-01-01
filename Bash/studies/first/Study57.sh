text=$(printf 'A\nB\n\n')
printf '%d %q\n' "${#text}" "$text"
