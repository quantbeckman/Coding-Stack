import java.util.*;
public class Study56 {
  public static void main(String[] args) {
    var a = List.of(4, 6);
    var b = List.of(9);
    var s = List.of(a, b).stream();
    System.out.println(s.flatMap(List::stream).count());
  }
}
