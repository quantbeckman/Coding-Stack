import java.util.List;

public class Tests {
    static void check(boolean ok) {
        if (!ok) throw new AssertionError();
    }
    public static void main(String[] args) {
        var a = new Reconcile.Fill("E1", 40, 2500);
        var b = new Reconcile.Fill("E2", 60, 2505);
        check(Reconcile.cost(List.of()) == 0);
        check(Reconcile.cost(List.of(a, a)) == 100000);
        check(Reconcile.cost(List.of(b, a, a)) == 250300);
        try {
            var other = new Reconcile.Fill("E1", 40, 2501);
            Reconcile.cost(List.of(a, other));
            throw new AssertionError("Conflict ignored");
        } catch (IllegalArgumentException ex) {
            check("E1".equals(ex.getMessage()));
        }
        System.out.println("OK");
    }
}
