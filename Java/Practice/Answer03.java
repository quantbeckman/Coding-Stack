import java.nio.ByteBuffer;
class Main {
  public static void main(String[] args)
      throws Exception {
    ByteBuffer b = ByteBuffer.allocate(8);
    b.putInt(40).putInt(2505);
    b.flip();
    ByteBuffer check = b.duplicate();
    check.position(4);
    check.putInt(0, 55);
    System.out.println(check.getInt());
    System.out.println(b.position());
    System.out.println(b.getInt());
  }
}
