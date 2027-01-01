public class Amount {
    public static void main(String[] args) {
        if (args.length != 1) {
            System.out.println("Enter a quantity");
            return;
        }
        int q = Integer.parseInt(args[0]);
        long total = 2503L * q; // cents
        System.out.println("Total = " + total);
    }
}
