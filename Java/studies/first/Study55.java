import java.util.*;
public class Study55 {
  public static void main(String[] args) {
    var xs = List.of(9, 3, 5, 1);
    var r = xs.stream().limit(2).sorted().toList();
    System.out.println(r);
  }
}
