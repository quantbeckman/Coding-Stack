import java.util.stream.IntStream;
public class Study54 {
  public static void main(String[] args) {
    var x = IntStream.of(-4, 0, 8);
    double avg = x.filter(v -> v >= 0)
                  .average().orElseThrow();
    System.out.println(avg);
  }
}
