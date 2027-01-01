public class Price {
    static long cost(long q, long p) {
        if (q <= 0 || p <= 0) {
            throw new IllegalArgumentException("Nonpositive input");
        }
        return Math.multiplyExact(q, p);
    }
    public static void main(String[] args) {
        long a = cost(40, 2500);
        long b = cost(60, 2505);
        System.out.println(Math.addExact(a, b));
    }
}
