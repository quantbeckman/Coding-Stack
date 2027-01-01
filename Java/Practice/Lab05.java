import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.file.Files;
class Main {
  public static void main(String[] args)
      throws Exception {
    var p = Files.createTempFile("lots", ".bin");
    try {
      var data = ByteBuffer.allocate(12);
      data.putInt(40).putInt(60).putInt(25);
      Files.write(p, data.array());
      try (var f = FileChannel.open(p)) {
        f.position(4);
        var b = ByteBuffer.allocate(4);
        if (f.read(b, 8) != 4)
          throw new IllegalStateException();
        System.out.println(b.flip().getInt());
        System.out.println(f.position());
      }
    } finally { Files.deleteIfExists(p); }
  }
}
