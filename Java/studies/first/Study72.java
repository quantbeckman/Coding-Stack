import java.util.concurrent.atomic.*;
public class Study72 {
  public static void main(String[] args) {
    var next = new AtomicInteger(12);
    boolean won = next.compareAndSet(11, 13);
    System.out.println(won);
    System.out.println(next.get());
  }
}
