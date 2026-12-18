public class example3_4 {
    public static void main(String[] args) {
        long sum=0,item=8;
        int i=1;
        while(i<=10){
            sum=sum+item;
            item=item*10+8;
            i++;
        }
        System.out.println(sum);
    }
}
