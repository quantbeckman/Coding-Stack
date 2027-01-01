import java.util.*;
public class Study41 {
  public static void main(String[] args) {
    var ids = new ArrayList<>(List.of(1, 7, 9));
    ids.remove(Integer.valueOf(1));
    System.out.println(ids);
  }
}
