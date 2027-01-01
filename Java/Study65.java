import java.io.*;
public class Study65 {
  public static void main(String[] args)
      throws IOException {
    var src = new StringReader("E1\nE2");
    try (var r = new BufferedReader(src)) {
      r.readLine();
      System.out.println(r.readLine());
    }
  }
}
