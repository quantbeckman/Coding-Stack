import java.util.*;
class Main {
  public static void main(String[] args)
      throws Exception {
    var broker = Map.of("E1", 40, "E2", 60);
    var desk = Map.of("E1", 40, "E3", 60);
    var ids = new TreeSet<>(broker.keySet());
    ids.addAll(desk.keySet());
    int total = 0;
    for (var id : ids) {
      int diff = desk.getOrDefault(id, 0)
               - broker.getOrDefault(id, 0);
      total += diff;
      if (diff != 0)
        System.out.println(id + " " + diff);
    }
    System.out.println("net " + total);
  }
}
