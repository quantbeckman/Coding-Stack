import java.nio.ByteBuffer;
class Main {
  public static void main(String[] args)
      throws Exception {
    ByteBuffer b = ByteBuffer.allocate(4);
    b.put((byte)9).put((byte)196).put((byte)9);
    b.flip();
    while (b.remaining() >= 2)
      System.out.println(b.getShort());
    b.compact();
    System.out.println(b.position());
    b.put((byte)201);
    b.flip();
    if (b.remaining() >= 2)
      System.out.println(b.getShort());
  }
}
