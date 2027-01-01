public class Study33 {
  static class Order {
    static int count;
    final int id = ++count;
  }
  public static void main(String[] args) {
    var first = new Order();
    var second = new Order();
    System.out.println(second.id);
  }
}
