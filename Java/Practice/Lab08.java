import java.util.concurrent.atomic.AtomicReference;
class Main {
  record Quote(int seq, int px) {}
  public static void main(String[] args)
      throws Exception {
    var live = new AtomicReference<>(
        new Quote(14, 2500));
    Quote seen = live.get();
    live.set(new Quote(15, 2502));
    boolean wrote = live.compareAndSet(
        seen, new Quote(14, 2499));
    System.out.println(wrote);
    System.out.println(live.get().seq());
    System.out.println(live.get().px());
  }
}
