public class Study78 {
  public static void main(String[] args) {
    Object gate = new Object();
    synchronized (new Object()) {
      System.out.println(Thread.holdsLock(gate));
    }
  }
}
