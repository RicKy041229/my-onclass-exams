package exercise_java;
public class test2_1 {
    public static void main(String[] args) {
        int startPosition = 0, endPosition = 0;
        char cStart = '啊', cEnd = '哦';
        startPosition = (int)cStart;
        endPosition = (int)cEnd;
        System.out.println("汉字\'啊\'在unicode表中的位置：" + startPosition);
        System.out.println("啊到哦");
        for(int i = startPosition; i <= endPosition; i++) {
            char c = '\0';
            c = (char)i;
            System.out.println("  " + c);
            if((i-startPosition+1)%10 == 0)
                System.out.println("");
        }
    }
}
