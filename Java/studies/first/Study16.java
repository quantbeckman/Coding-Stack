public class Study16 {
  public static void main(String[] args) {
    String state = "C";
    String action = switch (state) {
      case "C", "F" -> "closed";
      case "P" -> "pending";
      default -> "inspect";
    };
    System.out.println(action);
  }
}
