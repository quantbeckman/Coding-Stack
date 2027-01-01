public class Balance {
    private long units;
    Balance(long inicial) {
        this.units = inicial;
    }
    void apply(long change) {
        units = Math.addExact(units, change);
    }
    long read() { return units; }

    public static void main(String[] args) {
        Balance desk = new Balance(0);
        Balance copy = desk;
        copy.apply(40);
        desk.apply(60);
        System.out.println(desk.read());
    }
}
