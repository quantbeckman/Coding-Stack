import java.util.Arrays;
class Main {
  public static void main(String[] args)
      throws Exception {
    int[] ms = {2,2,2,2,40,2,2,2,2,2};
    int percent = 91;
    Arrays.sort(ms);
    int rank = (percent * ms.length + 99) / 100;
    System.out.println(rank);
    System.out.println(ms[rank - 1]);
    System.out.println(Arrays.stream(ms).max()
        .orElseThrow());
  }
}
