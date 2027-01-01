public class Study64 {
  static class Feed implements AutoCloseable {
    public void close() {
      System.out.println("closed");
    }
  }
  public static void main(String[] args) {
    try (var x = new Feed()) {
      System.out.println("read");
      System.out.println("finish");
    }
  }
}
