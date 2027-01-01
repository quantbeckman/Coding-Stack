import java.util.function.*;
public class Study52 {
  public static void main(String[] args) {
    Predicate<Integer> positive = x -> x > 0;
    Predicate<Integer> small = x -> x <= 100;
    var allow = positive.and(small);
    System.out.println(allow.test(-5));
  }
}
