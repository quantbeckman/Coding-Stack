public class Study18 {
  public static void main(String[] args) {
    int cash = 240, lots = 0;
    while (cash >= 100) {
      cash -= 100;
      lots++;
    }
    System.out.println(lots);
    System.out.println(cash);
  }
}
