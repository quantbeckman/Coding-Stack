import java.util.concurrent.Executors;
class Main {
  static int query(int qty) {
    if (!Thread.currentThread().isVirtual())
      throw new IllegalStateException();
    return qty;
  }
  public static void main(String[] args)
      throws Exception {
    try (var pool =
      Executors.newVirtualThreadPerTaskExecutor()) {
      var n = pool.submit(() -> query(14));
      var s = pool.submit(() -> query(21));
      var w = pool.submit(() -> query(18));
      int total = n.get() + s.get() + w.get();
      System.out.println(total);
    }
  }
}
