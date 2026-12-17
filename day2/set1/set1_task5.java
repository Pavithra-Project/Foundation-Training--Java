package day2ass.hexaware;

public class set1_task5 {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		int order[]= {10,20,30,40,50,60,70};
		int tar=80;
		int left=0;
		int right=order.length-1;
		System.out.println("Pairs with sum " + tar + ":");
		while(left<right)
		{
		   int sum=order[left]+order[right];
		   if(sum==tar)
		   {
			   System.out.println(order[left]+" + "+order[right]+" = "+tar);
			   
			   left++;
			   right--;
		   }
		   else if(sum<tar)
		   {
			   left++;
		   }
		   else
		   {
			   right++;
		   }
		}

	}

}

Output:
Pairs with sum 80:
10 + 70 = 80
20 + 60 = 80
30 + 50 = 80

