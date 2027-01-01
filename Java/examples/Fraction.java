public class Fraction {
    public static void main(String[] args) {
        final int ordered = 100;
        int filled = 40;
        double a = filled / ordered;
        var b = (double) filled / ordered;
        boolean partial = filled > 0 && filled < ordered;
        System.out.println(a + " " + b + " " + partial);
    }
}
