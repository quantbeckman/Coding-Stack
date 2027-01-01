import java.util.*;

public class First {
    static <T> Optional<T> first(List<T> rows) {
        if (rows.isEmpty()) return Optional.empty();
        return Optional.of(rows.get(0));
    }
    static double total(List<? extends Number> values) {
        double sum = 0;
        for (Number n : values) sum += n.doubleValue();
        return sum;
    }
    public static void main(String[] args) {
        List<String> ids = List.of();
        System.out.println(first(ids).orElse("No fills"));
        System.out.println(first(List.of(40, 60)).orElseThrow());
        System.out.println(total(List.of(40, 60)));
    }
}
