import java.util.ArrayList;
import java.util.concurrent.ArrayBlockingQueue;
class Main {
  public static void main(String[] args)
      throws Exception {
    var q = new ArrayBlockingQueue<Integer>(2);
    var held = new ArrayList<Integer>();
    for (int size : new int[]{40, 35, 25})
      if (!q.offer(size)) held.add(size);
    var batch = new ArrayList<Integer>();
    q.drainTo(batch, 2);
    System.out.println(batch);
    System.out.println(held);
    System.out.println(q.size());
  }
}
