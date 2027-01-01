import java.util.concurrent.*;
public class Study74 {
  public static void main(String[] args) {
    var q = new ArrayBlockingQueue<String>(2);
    q.offer("E1");
    System.out.println(q.offer("E2"));
    System.out.println(q.size());
  }
}
