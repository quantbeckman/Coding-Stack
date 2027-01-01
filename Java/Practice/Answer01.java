class Main {
  record Book(int[] offers) {}
  public static void main(String[] args)
      throws Exception {
    int[] feed = {2500, 2504};
    Book decision = new Book(feed.clone());
    int original = decision.offers()[0];

    feed[0] = 2502;
    int saved = decision.offers()[0];
    System.out.println(original);
    System.out.println(saved);
    System.out.println(feed == decision.offers());
  }
}
