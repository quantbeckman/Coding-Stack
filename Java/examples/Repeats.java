import java.util.*;

public class Repeats {
    record Fill(String id, String symbol, long q) {}
    public static void main(String[] args) {
        var a = new Fill("E1", "ABC", 40);
        var b = new Fill("E2", "ABC", 60);
        List<Fill> journal = List.of(a, b, a);
        Set<String> seen = new HashSet<>();
        Map<String, Long> net = new HashMap<>();
        for (Fill f : journal) {
            if (seen.add(f.id())) {
                net.merge(f.symbol(), f.q(), Math::addExact);
            }
        }
        System.out.println(net);
    }
}
