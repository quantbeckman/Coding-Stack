import java.io.IOException;
import java.nio.file.*;

public class Reader {
    public static void main(String[] args) throws IOException {
        var path = Path.of("data.txt");
        try (var in = Files.newBufferedReader(path)) {
            String row;
            long total = 0;
            while ((row = in.readLine()) != null) {
                String[] c = row.split(",", -1);
                if (c.length != 2 || c[0].isBlank())
                    throw new IllegalArgumentException(row);
                int q = Integer.parseInt(c[1].strip());
                if (q <= 0) throw new IllegalArgumentException(row);
                total = Math.addExact(total, q);
            }
            System.out.println(total);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Quantity", e);
        }
    }
}
