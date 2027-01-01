public class Checked {
    static abstract class Schedule {
        private final long floor;
        Schedule(long floor) { this.floor = floor; }
        abstract long variable(int q);
        final long charge(int q) {
            if (q <= 0) throw new IllegalArgumentException("Size");
            return Math.max(floor, variable(q));
        }
    }
    static final class PerShare extends Schedule {
        PerShare() { super(50); }
        @Override long variable(int q) { return q; }
    }
    public static void main(String[] args) {
        Schedule fee = new PerShare();
        System.out.println(fee.charge(40));
    }
}
