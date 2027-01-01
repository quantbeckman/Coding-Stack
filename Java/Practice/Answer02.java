import java.util.Arrays;
import java.util.Objects;
class Main {
  record Tick(String stock) {}
  public static void main(String[] args)
      throws Exception {
    Tick[] slots = {new Tick("AX"),
                    new Tick("BY"),
                    new Tick("CZ")};
    int head = 0;
    while (head < 2) {
      slots[head] = null;
      head++;
    }
    long kept = Arrays.stream(slots)
        .filter(Objects::nonNull).count();
    System.out.println(slots.length - head);
    System.out.println(kept);
  }
}
