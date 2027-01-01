import java.util.*;
import java.util.stream.Collectors;
public class Study59 {
  public static void main(String[] args) {
    var q = List.of(10, 20, -5);
    var m = q.stream().collect(Collectors.groupingBy(
        x -> x > 0, Collectors.summingInt(x -> x)));
    System.out.println(m.get(true));
  }
}
