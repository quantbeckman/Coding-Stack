import java.lang.annotation.*;
public class Study79 {
  @Retention(RetentionPolicy.RUNTIME)
  @interface Unit {}
  @Unit static class Price {}
  public static void main(String[] args) {
    var type = Price.class;
    boolean found = type.isAnnotationPresent(Unit.class);
    System.out.println(found);
  }
}
