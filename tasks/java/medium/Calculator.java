// Java - Medium

package tasks.java.medium;

public class Calculator {
    public double add(int a, int b) { return a + b; }
    public double add(double a, double b) { return a + b; }

    public double subtract(int a, int b) { return a - b; }
    public double subtract(double a, double b) { return a - b; }

    public double multiply(int a, int b) { return a * b; }
    public double multiply(double a, double b) { return a * b; }

    public double divide(int a, int b) { return (double) a / b; }
    public double divide(double a, double b) { return a / b; }

    public static void main(String[] args) {
        //! Don't change the tests in the main method!
        Calculator calc = new Calculator();

        System.out.println("Addition: " + calc.add(5, 3));
        System.out.println("Subtraction: " + calc.subtract(5, 3));
        System.out.println("Multiplication: " + calc.multiply(5, 3));
        System.out.println("Division: " + calc.divide(5, 3));
    }
}
