public class Status {
    public static void main(String[] args) {
        int total = 100, filled = 40;
        String side = "B";
        if (total <= 0 || filled < 0 || filled > total) {
            throw new IllegalArgumentException("Quantities");
        } else if (filled == 0) {
            System.out.println("Open");
        } else {
            String text = filled == total ? "Done" : "Partial";
            System.out.println(text);
        }
        int sign = switch (side) {
            case "B" -> 1;
            case "S" -> -1;
            default -> throw new IllegalArgumentException("Side");
        };
        System.out.println(sign * filled);
    }
}
