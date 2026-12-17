package day2.hexaware;
import java.time.LocalDateTime;
class Transaction{
	int id;
	LocalDateTime postingDate;
	double amount;
	Transaction(int id,String date,double amount)
	{
		this.id=id;
		this.postingDate=LocalDateTime.parse(date.replace(" ", "T"));
		this.amount=amount;
	}
}

public class set2_task2 {
	public static void insertionSort(Transaction arr[])
	{
		for(int i=1;i<arr.length;i++)
		{
		   Transaction key=arr[i];
		   int j=i-1;
		   while(j>=0&&arr[j].postingDate.isAfter(key.postingDate))
		   {
			   arr[j+1]=arr[j];
			   j--;
		   }
		   arr[j+1]=key;
		}
	}
	public static void mergeSort(Transaction arr[],int low,int high)
	{
		if(low>=high)
			return;
		int mid=(low+high)/2;
		mergeSort(arr,low,mid);
		mergeSort(arr,mid+1,high);
		merge(arr,low,mid,high);
	}
	public static void merge(Transaction arr[],int low,int mid,int high)
	{
		Transaction temp[]=new Transaction[high-low+1];
		int i=low;
		int j=mid+1;
		int k=0;
		while(i<=mid&&j<=high)
		{
			if(!arr[i].postingDate.isAfter(arr[j].postingDate))
			{
				temp[k++]=arr[i++];
			}
			else
			{
				temp[k++]=arr[j++];
			}
			while (i <= mid)
	            temp[k++] = arr[i++];

	        while (j <= high)
	            temp[k++] = arr[j++];

	        for (int x = 0; x < temp.length; x++) {
	            arr[low + x] = temp[x];
	        }
		}
	}
	 public static void display(Transaction arr[]) {

	        for (Transaction t : arr) {
	            System.out.println(
	                t.id + " | " + t.postingDate + " | " + t.amount
	            );
	        }
	    }
	public static void main(String[] args) {
		

		        Transaction arr[] = {
		            new Transaction(101, "2026-12-10 10:30", 500),
		            new Transaction(102, "2026-12-09 09:15", 200),
		            new Transaction(103, "2026-12-10 10:30", 800),
		            new Transaction(104, "2026-12-08 11:00", 300),
		            new Transaction(105, "2026-12-09 09:15", 600)
		        };

		        Transaction insertionArr[] = arr.clone();
		        Transaction mergeArr[] = arr.clone();

		        System.out.println("Insertion Sort:");
		        insertionSort(insertionArr);
		        display(insertionArr);

		        System.out.println("\nMerge Sort:");
		        mergeSort(mergeArr, 0, mergeArr.length - 1);
		        display(mergeArr);
		    }

	
}


Insertion Sort:
104 | 2026-12-08T11:00 | 300.0
102 | 2026-12-09T09:15 | 200.0
105 | 2026-12-09T09:15 | 600.0
101 | 2026-12-10T10:30 | 500.0
103 | 2026-12-10T10:30 | 800.0

Merge Sort:
104 | 2026-12-08T11:00 | 300.0
102 | 2026-12-09T09:15 | 200.0
101 | 2026-12-10T10:30 | 500.0
103 | 2026-12-10T10:30 | 800.0
105 | 2026-12-09T09:15 | 600.0

Complexity		Insertion Sort		Merge Sort
Best case		O(n)				O(n log n)
Average case	O(n²)				O(n log n)
Worst case		O(n²)				O(n log n)
Space			O(1)				O(n)
Stability		Stable				Stable

Stability:

A stable sorting algorithm maintains the original order of elements having equal sorting values.

For example, transactions 102 and 105 have the same posting timestamp. After sorting, transaction 102 still appears before transaction 105.

Justification:
- Insertion Sort is suitable for small or nearly sorted transaction lists.
- Merge Sort is suitable for large transaction lists because it provides O(n log n) time complexity.
- Both algorithms are stable, which helps maintain transaction order when timestamps are equal.
