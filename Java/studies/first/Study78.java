public class Study78 {
  public static void main(String[] args) {
    Object gate = new Object();
    synchronized (gate) {
      System.out.println(Thread.holdsLock(gate));
    }
  }
}
