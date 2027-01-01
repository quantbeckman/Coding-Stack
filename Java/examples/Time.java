import java.time.*;

public class Time {
    public static void main(String[] args) {
        var a = OffsetDateTime.parse("2024-11-03T01:30:00-04:00");
        var b = OffsetDateTime.parse("2024-11-03T01:30:00-05:00");
        Instant start = a.toInstant();
        Instant end = b.toInstant();
        System.out.println(start);
        System.out.println(end);
        var elapsed = Duration.between(start, end);
        System.out.println(elapsed.toMinutes());
        var zone = ZoneId.of("America/New_York");
        System.out.println(end.atZone(zone).toLocalDate());
    }
}
