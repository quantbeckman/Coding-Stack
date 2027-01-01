import java.util.concurrent.ConcurrentHashMap;
class Main {
  public static void main(String[] args)
      throws Exception {
    var fills =
        new ConcurrentHashMap<String,Integer>();
    for (int q : new int[]{40, 40}) {
      Integer old = fills.putIfAbsent("BX17", q);
      if (old == null)
        System.out.println("book");
      else if (old == q)
        System.out.println("copy");
      else
        System.out.println("check");
    }
    System.out.println(fills.get("BX17"));
  }
}
