import java.util.concurrent.Semaphore;
class Main {
  public static void main(String[] args)
      throws Exception {
    var slots = new Semaphore(3);
    boolean first = slots.tryAcquire();
    boolean second = slots.tryAcquire();
    boolean third = slots.tryAcquire();
    System.out.println(third);
    if (first) slots.release();
    if (!third) third = slots.tryAcquire();
    System.out.println(third);
    if (second) slots.release();
    if (third) slots.release();
    System.out.println(slots.availablePermits());
  }
}
