import java.nio.file.Path;
class Main {
  public static void main(String[] args)
      throws Exception {
    var root = Path.of("src");
    var main = root.resolve("main/java");
    var tests = root.resolve("test/java");
    var files = new String[]{
        "src/main/java/desk/Fee.java",
        "src/test/java/desk/FeeTest.java"
    };
    for (String file : files) {
      Path p = Path.of(file);
      if (p.startsWith(main))
        System.out.println("application");
      else if (p.startsWith(tests))
        System.out.println("test");
      else System.out.println("outside");
    }
  }
}
