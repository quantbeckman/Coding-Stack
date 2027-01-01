public class Study16 {
  public static void main(String[] args) {
    String state = "X";
    String action = switch (state) {
      case "C", "F" -> "closed";
      case "P" -> "pending";
      default -> "inspect";
    };
    System.out.println(action);
  }
}
