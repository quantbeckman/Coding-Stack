import java.math.*;
public class Study68 {
  public static void main(String[] args) {
    var px = new BigDecimal("25.005");
    var r = RoundingMode.HALF_EVEN;
    System.out.println(px.setScale(2, r));
  }
}
