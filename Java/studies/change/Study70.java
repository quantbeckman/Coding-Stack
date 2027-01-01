import java.time.*;
public class Study70 {
  public static void main(String[] args) {
    var zone = ZoneId.of("America/New_York");
    var day = LocalDate.of(2024, 3, 9);
    var start = day.atTime(12, 0).atZone(zone);
    System.out.println(start.plusHours(24));
  }
}
