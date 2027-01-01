public class Study62 {
  public static void main(String[] args) {
    try {
      int n = Integer.parseInt("0");
      System.out.println(100 / n);
    } catch (NumberFormatException |
             ArithmeticException e) {
      System.out.println(e.getClass().getSimpleName());
    }
  }
}
