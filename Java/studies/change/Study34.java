public class Study34 {
  static class Plan { int cents() { return 5; } }
  static class Discount extends Plan {
    @Override int cents() { return 2; }
  }
  public static void main(String[] args) {
    Plan fee = new Discount();
    System.out.println(fee.cents());
  }
}
