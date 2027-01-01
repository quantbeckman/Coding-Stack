import java.util.*;
public class Study49 {
  static <T> T last(List<T> xs) {
    return xs.get(xs.size() - 1);
  }
  public static void main(String[] args) {
    var ticks = List.of("bid", "ask");
    System.out.println(last(ticks));
  }
}
