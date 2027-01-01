import java.util.*;
public class Study60 {
  static int backup() {
    System.out.println("backup requested");
    return 24;
  }
  public static void main(String[] args) {
    var price = Optional.of(25);
    System.out.println(price.orElseGet(Study60::backup));
  }
}
