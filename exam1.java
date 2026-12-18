import java.util.Arrays;
import java.util.Random;

//264091016_李锐琦_26信管（专转本）班_Java作业20261030
public class exam1 {
    public static void main(String[] args) {
        System.out.println("264091016_李锐琦_26信管（专转本）班_Java作业20261030");
        System.out.println();
        
        System.out.println("Task 1");
        task1();

        System.out.println("Task 2");
        task2();

        System.out.println("Task 3");
        task3();

        System.out.println("Task 4");
        task4();

        System.out.println("Task 5");
        task5();
    }
    private static void task1() {
        int a = 0;
        System.out.println("符合条件的数：");
        for (int i = 1; i <= 1000; i++) {
            if (i % 7 == 0 || String.valueOf(i).contains("7")) {
                System.out.print(i + "  ");
                a++;
            }
        }
        System.out.println();
        System.out.println();

    }

    private static void task2() {
        long a = 0;
        long b = 0;
        int n = 0;

        while (true) {
            n++;
            b = b * 10 + 1;
            if (a + b >= 98760987) {
                n--;
                break;
            }
            a += b;
        }
        System.out.println("最大n为" + n);
        System.out.println();
    }

    private static void task3() {
        Random r = new Random();
        int[] arr = new int[10];
        for (int i = 0; i < 10; i++) {
            arr[i] = r.nextInt(21); //0-20随机数
        }
        Arrays.sort(arr);
        System.out.println("排序后的数组为：" + Arrays.toString(arr));
        
        int max = 1, count = 1;
        int mode = arr[0];

        for (int i = 1; i < arr.length; i++) {
            if (arr[i] == arr[i - 1]) {
                count++;
            }

            else {
                count = 1;
            }
            if (count > max) {
                max = count;
                mode = arr[i];
            }
        }
        System.out.println("出现最多的是：" + mode);
        System.out.println("出现了 " + max + " 次");
        System.out.println();
    }

    private static void task4() {
        Random r = new Random();
        int[] arr = new int[10];
        for (int i = 0; i<10; i++) {
            arr[i] = r.nextInt(51); //0-50随机数
        }
        System.out.println("原数组为：" + Arrays.toString(arr));

        //数组逆置
        for (int i = 0; i < arr.length / 2; i++) {
            int c = arr[i];
            arr[i] = arr[arr.length - 1 - i];
            arr[arr.length - 1 - i] = c;
        }
        System.out.println("逆置后为：" + Arrays.toString(arr));
        System.out.println();
    }

    private static void task5() {
        int count = 0;
        for (int i = 2; i <= 10000; i++) {
            int sum = 1;
            for (int j = 2; j * j <= i; j++) {
                if (i % j == 0) {
                    sum += j;
                    if (j != i / j) {
                        sum += i / j;
                    }
                }
            }
            if (sum == i) {
                System.out.println(i + "\t");
                count++;
                if (count % 5 == 0) {
                    System.out.println();
                }
            }
        }
        if (count % 5 != 0) {
            System.out.println();
        }
    }
}