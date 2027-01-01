public class Shortfall {
    enum Side { BUY, SELL }
    record Trade(long qty, long price) {}

    static long cost(Side side, Trade... rows) {
        long sign = switch (side) {
            case BUY -> 1L;
            case SELL -> -1L;
        };
        long result = 0;
        for (Trade t : rows)
            result += sign * t.qty() * (t.price() - 2502) + 10;
        return result;
    }

    public static void main(String[] args) {
        var a = new Trade(40, 2500);
        var b = new Trade(60, 2505);
        System.out.println(cost(Side.BUY, a, b));
        System.out.println(cost(Side.SELL, a, b));
    }
}
