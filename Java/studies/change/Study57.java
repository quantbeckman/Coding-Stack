import java.util.*;
public class Study57 {
  public static void main(String[] args) {
    var factors = List.of(1.25, 0.5);
    var end = factors.stream()
        .reduce(0.0, (a, b) -> a * b);
    System.out.println(end);
  }
}
