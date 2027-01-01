text=$(printf 'A\nB\n\nX')
printf '%d %q\n' "${#text}" "$text"
