public class Study32 {
  static class Ticket {
    final int lot;
    Ticket() { this(100); }
    Ticket(int q) { lot = q; }
  }
  public static void main(String[] args) {
    var a = new Ticket(25);
    System.out.println(a.lot);
  }
}
