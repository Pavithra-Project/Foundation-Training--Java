package day2ass.hexaware;

public class set2_task4 {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		 int claims[] = {80, 120, 130, 150, 90, 110, 125, 140, 70};
		 int cnt=0;
		 int maxcnt=0;
		 for(int i=0;i<claims.length;i++)
		 {
			 if(claims[i]>100)
			 {
				 cnt++;
				 if(cnt>maxcnt)
				 {
					 maxcnt=cnt;
				 }
			 }
			 else
			 {
				 cnt=0;
			 }
		 }

		 System.out.println("Longest consecutive days: "+maxcnt);
	}

}

Output:
Longest consecutive days: 3

Passes:
Pass 1: claims[0] = 80. Condition is false. So, cnt = 0, maxcnt = 0.

Pass 2: claims[1] = 120. Condition is true. So, cnt = 1, maxcnt = 1.

Pass 3: claims[2] = 130. Condition is true. So, cnt = 2, maxcnt = 2.

Pass 4: claims[3] = 150. Condition is true. So, cnt = 3, maxcnt = 3.
