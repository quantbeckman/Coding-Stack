import java.util.concurrent.*;
public class Study75 {
  public static void main(String[] args)
      throws Exception {
    var pool = Executors.newSingleThreadExecutor();
    try {
      Future<Integer> f = pool.submit(() -> 40 * 25 - 5);
      System.out.println(f.get());
    } finally {
      pool.shutdown();
    }
  }
}
