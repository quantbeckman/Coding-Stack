public class Study30 {
  public static void main(String[] args) {
    String id = "AB123";
    String rule = "[A-Z]{2}[0-9]{2,3}";
    System.out.println(id.matches(rule));
  }
}
