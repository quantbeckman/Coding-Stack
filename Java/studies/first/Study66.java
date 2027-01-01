import java.nio.charset.StandardCharsets;
public class Study66 {
  public static void main(String[] args) {
    String s = "A\u20AC";
    var b = s.getBytes(StandardCharsets.UTF_8);
    System.out.println(s.length());
    System.out.println(b.length);
  }
}
