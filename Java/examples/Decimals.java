import java.math.BigDecimal;
import java.math.RoundingMode;

public class Decimals {
    public static void main(String[] args) {
        var price = new BigDecimal("25.005");
        var q = BigDecimal.valueOf(3);
        var mode = RoundingMode.HALF_UP;
        var before = price.setScale(2, mode).multiply(q);
        var after = price.multiply(q).setScale(2, mode);
        System.out.println(before + " " + after);
        var avg = after.divide(q, 4, mode);
        System.out.println(avg);
    }
}
