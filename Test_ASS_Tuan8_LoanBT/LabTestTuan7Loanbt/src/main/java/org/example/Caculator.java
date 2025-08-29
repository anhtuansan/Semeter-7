package org.example;

public class Caculator {
    public int add(int num1, int num2) {
        return num1 + num2;
    }

    // Phương thức thực hiện phép trừ
    public int sub(int num1, int num2) {
        return num1 - num2;
    }

    // Phương thức thực hiện phép nhân
    public long mul(int num1, int num2) {
        return num1 * num2;
    }

    // Phương thức thực hiện phép chia
    public int div(int num1, int num2) {
        if (num2 == 0) {
            throw new ArithmeticException("Cannot divide by zero");
        }
        return num1 / num2;
    }
}
