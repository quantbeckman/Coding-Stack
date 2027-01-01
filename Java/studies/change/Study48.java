import java.util.*;
public class Study48 {
  public static void main(String[] args) {
    var q = new PriorityQueue<Integer>(
        Comparator.reverseOrder());
    q.addAll(List.of(2501, 2505, 2503));
    System.out.println(q.poll());
  }
}
