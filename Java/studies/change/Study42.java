import java.util.*;
public class Study42 {
  public static void main(String[] args) {
    var q = new ArrayList<>(List.of(4, 6, 8));
    var part = new ArrayList<>(q.subList(1, 3));
    part.set(0, 9);
    System.out.println(q);
  }
}
