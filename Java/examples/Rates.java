public class Rates {
    interface Fee {
        long charge(int q);
    }
    static class Linear implements Fee {
        @Override public long charge(int q) {
            return 2L * q;
        }
    }
    static long invoice(Fee t, int q) {
        return t.charge(q);
    }
    public static void main(String[] args) {
        Fee minimum = q -> Math.max(50L, q);
        System.out.println(invoice(new Linear(), 100));
        System.out.println(invoice(minimum, 100));
        System.out.println(minimum.charge(40) + minimum.charge(60));
    }
}
