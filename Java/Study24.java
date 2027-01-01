public class Study24 {
  static long sum(int... fills) {
    long total = 0;
    for (int q : fills) total += q;
    return total;
  }
  public static void main(String[] args) {
    System.out.println(sum(15, 20));
  }
}
