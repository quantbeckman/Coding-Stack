public class Study40 {
  sealed interface Event permits Fill, Cancel {}
  record Fill(int qty) implements Event {}
  record Cancel() implements Event {}
  public static void main(String[] args) {
    Event e = new Cancel();
    if (e instanceof Fill f) {
      System.out.println(f.qty());
    } else {
      System.out.println("cancel");
    }
  }
}
