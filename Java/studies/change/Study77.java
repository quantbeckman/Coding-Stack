import java.util.concurrent.*;
public class Study77 {
  public static void main(String[] args) {
    var ready = new CountDownLatch(2);
    ready.countDown();
    ready.countDown();
    System.out.println(ready.getCount());
  }
}
