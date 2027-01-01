import java.util.*;

public class Reconcile {
    record Fill(String id, int q, int p) {}
    static long cost(List<Fill> journal) {
        Map<String, Fill> seen = new HashMap<>();
        long total = 0;
        for (Fill f : journal) {
            if (f.id() == null || f.id().isBlank()
                    || f.q() <= 0 || f.p() <= 0)
                throw new IllegalArgumentException("Input");
            var prior = seen.putIfAbsent(f.id(), f);
            if (prior == null) {
                long amt = Math.multiplyExact((long) f.q(), f.p());
                total = Math.addExact(total, amt);
            } else if (!prior.equals(f)) {
                throw new IllegalArgumentException(f.id());
            }
        }
        return total;
    }
    public static void main(String[] args) {
        var a = new Fill("E1", 40, 2500);
        var b = new Fill("E2", 60, 2505);
        System.out.println(cost(List.of(a, b, a)));
    }
}
