import java.util.concurrent.atomic.*;
public class Study73 {
  public static void main(String[] args) {
    var q = new AtomicLong(40);
    long report = q.getAndAdd(60);
    System.out.println(report);
    System.out.println(q.get());
  }
}
