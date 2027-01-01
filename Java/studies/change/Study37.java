public class Study37 {
  record Fill(String id, int qty) {}
  public static void main(String[] args) {
    var a = new Fill("E1", 40);
    var b = new Fill("E1", 45);
    System.out.println(a.equals(b));
  }
}
