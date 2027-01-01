import java.util.concurrent.Executors;
class Main {
  static int open = 10;
  static int apply(int n) {
    if (n == 0) open = 0;
    else if (n <= open) open -= n;
    else return -1;
    return open;
  }
  public static void main(String[] args)
      throws Exception {
    var pool = Executors.newSingleThreadExecutor();
    try {
      int[] order = {0, 4};
      var a = pool.submit(() -> apply(order[0]));
      var b = pool.submit(() -> apply(order[1]));
      System.out.println(a.get());
      System.out.println(b.get());
    } finally {
      pool.shutdown();
    }
  }
}
