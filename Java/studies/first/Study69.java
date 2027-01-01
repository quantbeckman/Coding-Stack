import java.time.OffsetDateTime;
public class Study69 {
  public static void main(String[] args) {
    String local = "2024-11-03T01:30:00";
    var t = OffsetDateTime.parse(local + "-04:00");
    System.out.println(t.toInstant());
  }
}
