public class Study22 {
  static String avg(int cost, int q) {
    if (q == 0) return "missing";
    return String.valueOf((double) cost / q);
  }
  public static void main(String[] args) {
    System.out.println(avg(200, 4));
  }
}
