venue=ARCX
case $venue in
  XNAS|XNYS) echo primary ;;
  A*) echo alternate ;;
  *) echo unknown ;;
esac
