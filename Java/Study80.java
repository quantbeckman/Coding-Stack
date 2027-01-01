public class Study80 {
  public static void main(String[] args) {
    int[] fills = {40, 60, 40};
    int sum = 0;
    for (int x : fills) sum += x;
    try {
      if (sum != 100) throw new AssertionError();
      System.out.println("pass");
    } catch (AssertionError err) {
      System.out.println("position mismatch");
    }
  }
}
