import java.util.*;
import java.util.stream.Collectors;
public class Study58 {
  record Tick(String name, int price) {}
  public static void main(String[] args) {
    var rows = List.of(new Tick("A", 5),
                       new Tick("A", 8));
    var p = rows.stream().collect(Collectors.toMap(
        Tick::name, Tick::price, (a, b) -> a));
    System.out.println(p.get("A"));
  }
}
