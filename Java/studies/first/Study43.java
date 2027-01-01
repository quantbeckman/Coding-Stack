import java.util.*;
public class Study43 {
  public static void main(String[] args) {
    var seen = new LinkedHashSet<String>();
    seen.add("E2");
    seen.add("E1");
    System.out.println(seen.add("E2"));
    System.out.println(seen);
  }
}
