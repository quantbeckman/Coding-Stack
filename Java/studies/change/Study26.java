public class Study26 {
  public static void main(String[] args) {
    int[] bid = {2500, 2499};
    int[] saved = bid.clone();
    bid[0] = 2501;
    System.out.println(saved[0]);
  }
}
