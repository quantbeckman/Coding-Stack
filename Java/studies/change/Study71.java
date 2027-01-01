public class Study71 {
  public static void main(String[] args)
      throws InterruptedException {
    var t = new Thread(() -> {
      var x = Thread.currentThread();
      System.out.println(x.getName());
    }, "feed");
    t.start();
    t.join();
  }
}
