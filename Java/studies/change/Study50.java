import java.util.*;
public class Study50 {
  static double sum(List<? extends Number> xs) {
    double cash = 0;
    for (Number x : xs) cash += x.doubleValue();
    return cash;
  }
  public static void main(String[] args) {
    System.out.println(sum(List.of(4.5, 6.25)));
  }
}
