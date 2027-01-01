import java.util.concurrent.CompletableFuture;
class Main {
  public static void main(String[] args)
      throws Exception {
    var qty = new CompletableFuture<Integer>();
    var px = new CompletableFuture<Integer>();
    var value = qty.thenCombine(px,
        (q, p) -> (long) q * p);
    qty.complete(40);
    System.out.println(value.isDone());
    px.complete(2505);
    System.out.println(value.join());
  }
}
