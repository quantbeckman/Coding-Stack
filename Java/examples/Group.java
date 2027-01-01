import java.util.*;
import java.util.stream.Collectors;

public class Group {
    record Fill(String order, int q) {}
    public static void main(String[] args) {
        var data = List.of(new Fill("O1", 40), new Fill("O1", 60),
                            new Fill("O2", 15), new Fill("O3", 0));
        var lots = data.stream()
            .filter(f -> f.q() > 0)
            .collect(Collectors.groupingBy(Fill::order,
                         Collectors.summingLong(Fill::q)));
        long invoice = lots.values().stream()
            .mapToLong(q -> Math.max(50L, q))
            .sum();
        System.out.println(invoice);
    }
}
