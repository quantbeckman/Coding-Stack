import java.nio.file.Files;
import jdk.jfr.*;
import jdk.jfr.consumer.RecordingFile;
class Main {
  @Name("desk.Backlog")
  static class Backlog extends Event { int waiting; }
  public static void main(String[] args)
      throws Exception {
    var p = Files.createTempFile("log", ".jfr");
    try (var r = new Recording()) {
      r.enable(Backlog.class);
      r.start();
      var b = new Backlog();
      b.waiting = 0;
      b.commit();
      r.stop(); r.dump(p);
      for (var e : RecordingFile.readAllEvents(p))
        if (e.getEventType().getName()
            .equals("desk.Backlog"))
          System.out.println(e.getInt("waiting"));
    } finally { Files.deleteIfExists(p); }
  }
}
