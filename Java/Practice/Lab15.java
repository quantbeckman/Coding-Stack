import java.util.concurrent.atomic.AtomicLong;
class Main {
  public static void main(String[] args)
      throws Exception {
    var done = new AtomicLong();
    done.addAndGet(3);
    long closed = done.getAndSet(0);
    done.incrementAndGet();
    long current = done.get();
    System.out.println(closed);
    System.out.println(current);
    System.out.println(closed + current);
  }
}
