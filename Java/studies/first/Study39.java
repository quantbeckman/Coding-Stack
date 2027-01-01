public class Study39 {
  enum Side {
    BUY(1), SELL(-1);
    final int sign;
    Side(int s) { sign = s; }
  }
  public static void main(String[] args) {
    Side side = Side.SELL;
    System.out.println(side.sign * 30);
  }
}
