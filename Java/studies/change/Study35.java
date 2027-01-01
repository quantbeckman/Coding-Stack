public class Study35 {
  static class Route { int fee() { return 3; } }
  static class Urgent extends Route {
    @Override int fee() { return super.fee() + 2; }
  }
  public static void main(String[] args) {
    System.out.println(new Urgent().fee());
  }
}
