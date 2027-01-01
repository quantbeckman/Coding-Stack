public class Average {
    public static void main(String[] args) {
        int[] q = {40, 60};
        int[] p = {2500, 2505};
        long cost = 0, quantity = 0;
        for (int i = 0; i < q.length; i++) {
            cost += (long) q[i] * p[i];
            quantity += q[i];
        }
        if (quantity > 0) {
            System.out.println((double) cost / quantity);
        }
    }
}
