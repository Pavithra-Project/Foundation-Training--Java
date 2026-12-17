package day2ass.hexaware;

public class set1_task4 {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

		int request[]= {
				100, 120, 150, 200, 180, 170,
	            160, 190, 210, 220, 230, 180,
	            170, 160, 150, 140, 130, 120,
	            110, 100, 90, 80, 70, 60
		};
		int k=3;
		int sum=0;
		for(int i=0;i<k;i++)
		{
			sum+=request[i];
		}
		int start=0;
		int maxSum=sum;
		for(int i=k;i<request.length;i++)
		{
			sum-=request[i-k];
			sum+=request[i];
			if(sum>maxSum)
			{
				maxSum=sum;
				start=i-k+1;
			}
		}
		
		System.out.println("Busiest 3-hour window:");
        System.out.println("From hour " + start +" to hour " + (start + k));

        System.out.println("Maximum requests: " + maxSum);
	}

}

Output:
Busiest 3-hour window:
From hour 8 to hour 11
Maximum requests: 660


Short explanation of algorithm choices
1. Sliding Window: Finds the maximum sum of consecutive 3-hour periods.
2. Initial Window: Calculates the sum of the first 3 elements.
3. Remove Element: Subtracts the element leaving the window.
4. Add Element: Adds the next element entering the window.
5. Maximum Sum: Stores the highest request count.
6. Start Variable: Tracks the starting position of the busiest window.
