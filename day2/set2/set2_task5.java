package day2ass.hexaware;

import java.util.Arrays;

public class set2_task5 {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		int off1[] = {10, 30, 50, 70};
        int off2[] = {20, 40, 60, 80};
        int n=off1.length;
        int m=off2.length;
        int res[]=new int[n+m];
        int i=0,j=0,k=0;
        while(i<n&&j<m)
        {
        	if(off1[i]<off2[j])
        	{
        		res[k]=off1[i];
        		i++;
        	}
        	else
        	{
        		res[k]=off2[j];
        		j++;
        	}
        	k++;
        	
        }
        while(i<n)
        {
        	res[k]=off1[i];
        	i++;
        	k++;
        }
        while(j<m)
        {
        	res[k]=off2[j];
        	j++;
        	k++;
        }

        System.out.println("Merged Claims: "+Arrays.toString(res));

	}

}
Output:
Merged Claims: [10, 20, 30, 40, 50, 60, 70, 80]

Passes:
off1 = [10, 30, 50, 70]
off2 = [20, 40, 60, 80]

Pass 1: Compare 10 and 20. 10 is smaller, so insert 10 into res. res = [10]

Pass 2: Compare 30 and 20. 20 is smaller, so insert 20 into res. res = [10, 20]

Pass 3: Compare 30 and 40. 30 is smaller, so insert 30 into res. res = [10, 20, 30]

Pass 4: Compare 50 and 40. 40 is smaller, so insert 40 into res. res = [10, 20, 30, 40]

Pass 5: Compare 50 and 60. 50 is smaller, so insert 50 into res. res = [10, 20, 30, 40, 50]

Pass 6: Compare 70 and 60. 60 is smaller, so insert 60 into res. res = [10, 20, 30, 40, 50, 60]

Pass 7: Compare 70 and 80. 70 is smaller, so insert 70 into res. res = [10, 20, 30, 40, 50, 60, 70]

Pass 8: First array is exhausted. Insert remaining 80 from the second array.
