import java.util.*;
public class Study47 {
  public static void main(String[] args) {
    Deque<String> q = new ArrayDeque<>();
    q.addLast("older");
    q.addLast("newer");
    System.out.println(q.removeFirst());
  }
}
