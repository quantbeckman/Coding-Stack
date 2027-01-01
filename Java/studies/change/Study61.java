public class Study61 {
  public static void main(String[] args) {
    String raw = "4O";
    try {
      System.out.println(Integer.parseInt(raw));
    } catch (NumberFormatException e) {
      System.out.println("bad quantity");
    }
  }
}
