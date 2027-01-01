public class Study36 {
  interface Market {
    default int tick() { return 1; }
  }
  static class Venue implements Market {
    public int tick() { return 5; }
  }
  public static void main(String[] args) {
    Venue v = new Venue();
    System.out.println(v.tick());
  }
}
