// Java (javac -> bytecode -> JVM): javac Main.java && java Main
public class Main {
    public static void main(String[] args) {
        int total = 0;
        System.out.println("Hello from Java");
        for (int i = 1; i <= 5; i++) {
            total += i;
            System.out.println(i + " " + total);
        }
        System.out.println("Java OK");
    }
}
