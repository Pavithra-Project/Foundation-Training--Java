package day1.hexaware;
import java.util.*;
import java.io.File;

class Order{
	int orderId;
	int customerId;
	double amount;
	String createdAt;
	Order(int orderId,int customerId,double amount,String createdAt)
	{
		this.orderId=orderId;
		this.customerId=customerId;
		this.amount=amount;
		this.createdAt=createdAt;
	}
}

public class set1_task1 {
	public static Order LinearSearch(Order[] orders,int key)
	{
		int n=orders.length;
		int count=0;
		for(int i=0;i<n;i++)
		{
			count++;
			if(orders[i].orderId==key)
			{
				System.out.println("Linear Comparisons: " + count);
				return orders[i];
			}
		}
		System.out.println("Linear Comparisons: " + count);
		return null;
		
	}

	public static Order BinarySearch(Order[]orders,int key)
	{
		
		Arrays.sort(orders,Comparator.comparingInt(o->o.orderId));
		int low=0,high=orders.length-1;
		 int count = 0;
		while(low<=high)
		{
			int mid=(low+high)/2;
			count++;
			if(orders[mid].orderId==key)
			{
			    System.out.println("Binary Comparisons: " + count);	
				return orders[mid];
			}
			else if(orders[mid].orderId<key)
			{
				low=mid+1;
			}
			else
			{
				high=mid-1;
			}
		}
	    System.out.println("Binary Comparisons: " + count);
		return null;
	}
	public static void main(String[] args) throws Exception{
		// TODO Auto-generated method stub


		File file = new File("src/day1/hexaware/Order.csv");

		Scanner sc=new Scanner(file);
		sc.nextLine();
		int i=0;
		Order orders[]=new Order[10];
		while(sc.hasNextLine())
		{
			String line=sc.nextLine();
			String data[]=line.split(",");
			 int orderId = Integer.parseInt(data[0].replace("\"", "").trim());

			 int customerId = Integer.parseInt(data[1].replace("\"", "").trim());

			    double amount = Double.parseDouble(data[2].replace("\"", "").trim());

			    String createdAt = data[3].replace("\"", "").trim();
			orders[i]=new Order(orderId,customerId,amount,createdAt);
			i++;
			
		}
		Scanner s=new Scanner(System.in);
		System.out.println("Enter Order ID:");
        int key = s.nextInt();
        
       
        long start1=System.nanoTime();
		Order res=LinearSearch(orders,key);
		long end1=System.nanoTime();
		System.out.println("Linear Search");
		if(res!=null)
		{
			System.out.println("Order Found!");
			System.out.println(res.orderId);
			System.out.println(res.customerId);
			System.out.println(res.amount);
			System.out.println(res.createdAt);
		}
		
		else {
		    System.out.println("Order Not Found");
		}
		System.out.println("Linear Search Time: " + (end1 - start1) + " ns");
		long start2=System.nanoTime();
		Order resbinary=BinarySearch(orders,key);
		long end2=System.nanoTime();
		
		System.out.println("Binary Search");
		if(resbinary!=null)
		{
			System.out.println(resbinary.orderId);
			System.out.println(resbinary.customerId);
			System.out.println(resbinary.amount);
			System.out.println(resbinary.createdAt);
		}
		else {
		    System.out.println("Order Not Found");
		}
		System.out.println("Binary Search Time: " + (end2 - start2) + " ns");
	}

}

CSV
orderId,customerId,amount,createdAt
1005,201,1500.50,2026-12-10
1002,202,2500.00,2026-12-11
1008,203,750.00,2026-12-12
1001,204,3000.00,2026-12-10
1007,205,1200.00,2026-12-13
1003,201,1500.50,2026-12-10
1010,206,4500.00,2026-12-14
1006,207,900.00,2026-12-11
1009,208,1800.00,2026-12-15
1004,209,2200.00,2026-12-12


Output
Enter Order ID:
1007
Linear Comparisons: 5
Linear Search
Order Found!
1007
205
1200.0
2026-12-13
Linear Search Time: 8686500 ns
Binary Comparisons: 4
Binary Search
1007
205
1200.0
2026-12-13
Binary Search Time: 2232000 ns

Number of Comparisons
For the search key 1007:
- Linear Search: 5 comparisons.
- Binary Search: 4 comparisons.
Linear search checked five elements sequentially, whereas binary search found the order using four comparisons.

Explanation
Based on the comparison results, binary search performed better than linear search. Linear search required 5 comparisons, while binary search required only 4 comparisons to find Order ID 1007.

Binary search is faster for large, sorted datasets because it eliminates half of the remaining elements in each iteration, whereas linear search checks elements one by one.
