import java.util.concurrent.CompletableFuture;
class Main {
  public static void main(String[] args)
      throws Exception {
    var px = new CompletableFuture<Integer>();
    int qty = 0;
    var report = px.handle((p, err) -> {
      if (err != null) return "review";
      return "value " + (long) qty * p;
    });
    px.complete(2500);
    System.out.println(report.join());
  }
}
