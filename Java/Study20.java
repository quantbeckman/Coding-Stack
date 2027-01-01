public class Study20 {
  public static void main(String[] args) {
    int total = 0;
    for (int q : new int[]{40, -1, 60}) {
      if (q < 0) continue;
      total += q;
    }
    System.out.println(total);
  }
}
