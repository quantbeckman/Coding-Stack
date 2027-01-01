import java.nio.*;
public class Study67 {
  public static void main(String[] args) {
    byte[] raw = {1, 2};
    var b = ByteBuffer.wrap(raw);
    b.order(ByteOrder.BIG_ENDIAN);
    System.out.println(b.getShort());
  }
}
