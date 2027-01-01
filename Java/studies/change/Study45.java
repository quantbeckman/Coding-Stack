import java.util.*;
public class Study45 {
  public static void main(String[] args) {
    var q = new HashMap<String, Integer>();
    q.put("ABC", 40);
    q.merge("ABC", 60, Integer::max);
    System.out.println(q.get("ABC"));
  }
}
