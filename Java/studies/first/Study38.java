public class Study38 {
  record Symbol(String code) {
    Symbol { code = code.strip(); }
  }
  public static void main(String[] args) {
    var s = new Symbol(" ABC ");
    System.out.println(s.code().length());
  }
}
