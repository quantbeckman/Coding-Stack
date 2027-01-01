public class Trade {
    enum Side { BUY, SELL }

    record Fill(String id, Side side, int q, int p) {
        Fill {
            if (id == null || id.isBlank() || side == null
                    || q <= 0 || p <= 0) {
                throw new IllegalArgumentException("Fill");
            }
        }
        int change() { return side == Side.BUY ? q : -q; }
    }
    public static void main(String[] args) {
        var f = new Fill("E1", Side.BUY, 40, 2500);
        System.out.println(f.id() + " " + f.change());
    }
}
