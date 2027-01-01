import java.util.concurrent.*;

public class Tasks {
    public static void main(String[] args)
            throws InterruptedException, ExecutionException {
        ExecutorService pool = Executors.newFixedThreadPool(2);
        try {
            Future<Long> a = pool.submit(() -> 40L * 2500);
            Future<Long> b = pool.submit(() -> 60L * 2505);
            System.out.println(Math.addExact(a.get(), b.get()));
        } finally {
            pool.shutdown();
        }
    }
}
