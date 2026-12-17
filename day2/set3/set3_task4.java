package day2ass.hexaware;

public class set3_task4 {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		int par[]= {10, 20, 30, 40, 50, 60, 70};
		int k=4;
		int sum=0;
		int start=0;
		for(int i=0;i<par.length;i++)
		{
			sum+=par[i];
		}
		int maxsum=sum;
		for(int i=k;i<par.length;i++)
		{
			sum-=par[i-k];
			sum+=par[k];
			if(sum>maxsum)
			{
				maxsum=sum;
				start=i-k+1;
			}
		}
		double avg=(double)maxsum/k;
		System.out.println("Maximum 4-hour parcel count: "+ maxsum);
		System.out.println("Starting hour: " + (start + 1));

        System.out.println("Ending hour: " + (start + k));

        System.out.println("Maximum average: " + avg);
	}

}

Output:
Maximum 4-hour parcel count: 370
Starting hour: 4
Ending hour: 7
Maximum average: 92.5
