import java.util.*;
public class Study46 {
  public static void main(String[] args) {
    var tape = new TreeMap<Integer, Integer>();
    tape.put(10, 2500);
    tape.put(15, 2504);
    var row = tape.lowerEntry(15);
    System.out.println(row.getValue());
  }
}
