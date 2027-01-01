import java.util.*;
import java.util.function.*;
public class Study53 {
  public static void main(String[] args) {
    var watched = Set.of("ABC", "DEF");
    var held = Set.of("DEF");
    Predicate<String> check = watched::contains;
    System.out.println(check.test("ABC"));
  }
}
