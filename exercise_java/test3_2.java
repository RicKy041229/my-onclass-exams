package exercise_java;
import java.util.Random;
import java.util.Scanner;

public class test3_2 {
    public static void main(String[] args) {
        Scanner reader = new Scanner(System.in);
        Random random = new Random();
        System.out.println("1-100的数，猜这个数");
        int realNumber = random.nextInt(100) + 1;
        int yourGuess = 0;
        System.out.println("输入你的猜测：");
        yourGuess = reader.nextInt();
        while (yourGuess != realNumber) {
            if (yourGuess >= realNumber) {
                System.out.println("猜大了，重新输入：");
                yourGuess = reader.nextInt();
            }
            if (yourGuess <= realNumber) {
                System.out.println("猜小了，重新输入：");
                yourGuess = reader.nextInt();
            }
        }
        while (yourGuess == realNumber) {
            System.out.println("猜对了");
            break;
        }
    }
}
