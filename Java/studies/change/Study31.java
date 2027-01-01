public class Study31 {
  static class Account {
    int qty;
    void set(int qty) { this.qty = qty; }
  }
  public static void main(String[] args) {
    var account = new Account();
    account.set(40);
    System.out.println(account.qty);
  }
}
