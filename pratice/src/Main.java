//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
import java.util.ArrayList;
import java.util.Scanner;
public class Main {
    private int findMax(ArrayList<Integer> arr,int n){
        int max=arr.getFirst();
        for(int i=1;i<n;i++){
            if(arr.get(i)>max){
                max=arr.get(i);

            }
        }
        return max;
    }
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        ArrayList<Integer> a = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            a.add(sc.nextInt());
        }
        System.out.println("The elements in the array are:");
        for (int ele : a) {
            System.out.print(ele+" ");
        }
        System.out.println('\n');
        //calling the find max throught the Main class instance
        Main m=new Main();
       int maximum= m.findMax(a,n);
       System.out.println("The maximum number is "+maximum);

    }
}