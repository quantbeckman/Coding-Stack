import java.util.function.*;
public class Study51 {
  public static void main(String[] args) {
    int fee = 2;
    IntUnaryOperator net = x -> x - fee;
    System.out.println(net.applyAsInt(12));
  }
}
