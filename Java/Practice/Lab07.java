import java.util.concurrent.ConcurrentHashMap;
class Main {
  public static void main(String[] args)
      throws Exception {
    var used =
        new ConcurrentHashMap<String,Integer>();
    used.put("AX", 60);
    int limit = 100;
    for (int n : new int[]{30, 30}) {
      int after = used.compute("AX", (s, old) ->
          n <= limit - old ? old + n : old);
      System.out.println(after);
    }
    System.out.println(limit - used.get("AX"));
  }
}
