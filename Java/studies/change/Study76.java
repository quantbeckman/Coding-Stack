import java.util.concurrent.*;
public class Study76 {
  public static void main(String[] args) {
    var gross = CompletableFuture.completedFuture(40);
    var net = gross.thenApply(x -> x - 3);
    System.out.println(gross.join());
  }
}
