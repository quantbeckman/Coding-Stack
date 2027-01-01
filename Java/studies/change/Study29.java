public class Study29 {
  public static void main(String[] args) {
    String row = "ABC,40,";
    String[] fields = row.split(",", -1);
    System.out.println(fields.length);
  }
}
