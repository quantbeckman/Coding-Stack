import java.util.*;
public class Study44 {
  public static void main(String[] args) {
    var report = new HashMap<String, Integer>();
    report.put("E1", 40);
    report.putIfAbsent("E1", 45);
    System.out.println(report.get("E1"));
  }
}
