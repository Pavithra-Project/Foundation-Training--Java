
package day1.hexaware;

import java.util.*;
import java.io.File;

public class set1_task2 {

    static class Order {
        int orderId;
        int customerId;
        double amount;
        String createdAt;

        Order(int orderId, int customerId, double amount, String createdAt) {
            this.orderId = orderId;
            this.customerId = customerId;
            this.amount = amount;
            this.createdAt = createdAt;
        }
    }

    
    public static void bubbleSort(Order orders[]) {

        int n = orders.length;

        for (int i = 0; i < n - 1; i++) {

            for (int j = 0; j < n - i - 1; j++) {

                if (orders[j].amount < orders[j + 1].amount) {

                    Order temp = orders[j];
                    orders[j] = orders[j + 1];
                    orders[j + 1] = temp;
                }
            }
        }
    }

    
    public static void mergeSort(Order orders[], int low, int high) {

        if (low >= high)
            return;

        int mid = (low + high) / 2;

        mergeSort(orders, low, mid);
        mergeSort(orders, mid + 1, high);

        merge(orders, low, mid, high);
    }

    public static void merge(Order orders[], int low, int mid, int high) {

        Order temp[] = new Order[high - low + 1];

        int i = low;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= high) {

            if (orders[i].amount >= orders[j].amount)
                temp[k++] = orders[i++];

            else
                temp[k++] = orders[j++];
        }

        while (i <= mid)
            temp[k++] = orders[i++];

        while (j <= high)
            temp[k++] = orders[j++];

        for (int x = 0; x < temp.length; x++) {
            orders[low + x] = temp[x];
        }
    }

  
    public static void display(Order orders[]) {

        for (Order x : orders) {
            System.out.println(x.orderId + " - " + x.amount);
        }
    }

    public static void main(String[] args) throws Exception {

        File file = new File("src/day1/hexaware/Order.csv");

        Scanner sc = new Scanner(file);

        sc.nextLine(); 

        ArrayList<Order> list = new ArrayList<>();

        while (sc.hasNextLine()) {

            String line = sc.nextLine();

            if (line.trim().isEmpty())
                continue;

            String data[] = line.split(",");

            int orderId = Integer.parseInt(data[0].replace("\"", "").trim());

            int customerId = Integer.parseInt(data[1].replace("\"", "").trim());

            double amount = Double.parseDouble(data[2].replace("\"", "").trim());

            String createdAt = data[3].replace("\"", "").trim();

            list.add(new Order(orderId, customerId, amount, createdAt));
        }

      

        
        Order original[] = list.toArray(new Order[0]);

        
        Order bubbleOrders[] = original.clone();
        Order mergeOrders[] = original.clone();
        Order builtInOrders[] = original.clone();

        
        long start = System.nanoTime();

        bubbleSort(bubbleOrders);

        long end = System.nanoTime();

        long bubbleTime = end - start;

        
        start = System.nanoTime();

        mergeSort(mergeOrders, 0, mergeOrders.length - 1);

        end = System.nanoTime();

        long mergeTime = end - start;

        
        start = System.nanoTime();

        Arrays.sort(builtInOrders,
            (a, b) -> Double.compare(b.amount, a.amount));

        end = System.nanoTime();

        long builtInTime = end - start;

       
        System.out.println("Total Records: " + original.length);

        System.out.println("\nBubble Sort");
        display(bubbleOrders);

        System.out.println("\nMerge Sort");
        display(mergeOrders);

        System.out.println("\nBuilt-in Sort");
        display(builtInOrders);

        
        System.out.println("\nExecution Time Comparison");

        System.out.println("Bubble Sort: " + bubbleTime + " ns");

        System.out.println("Merge Sort: " + mergeTime + " ns");

        System.out.println("Built-in Sort: " + builtInTime + " ns");
    }
}


Output:
Total Records: 10

Bubble Sort
1010 - 4500.0
1001 - 3000.0
1002 - 2500.0
1004 - 2200.0
1009 - 1800.0
1005 - 1500.5
1003 - 1500.5
1007 - 1200.0
1006 - 900.0
1008 - 750.0

Merge Sort
1010 - 4500.0
1001 - 3000.0
1002 - 2500.0
1004 - 2200.0
1009 - 1800.0
1005 - 1500.5
1003 - 1500.5
1007 - 1200.0
1006 - 900.0
1008 - 750.0

Built-in Sort
1010 - 4500.0
1001 - 3000.0
1002 - 2500.0
1004 - 2200.0
1009 - 1800.0
1005 - 1500.5
1003 - 1500.5
1007 - 1200.0
1006 - 900.0
1008 - 750.0

1. Bubble Sort – First Three Passes
Initial Array:

[3000, 4500, 2500, 2200]

Pass 1:
- Compare 3000 and 4500 → Swap.
- Compare 3000 and 2500 → No swap.
- Compare 2500 and 2200 → No swap.
Array after Pass 1:

[4500, 3000, 2500, 2200]

Pass 2:
- Compare 4500 and 3000 → No swap.
- Compare 3000 and 2500 → No swap.
Array after Pass 2:

[4500, 3000, 2500, 2200]

Pass 3:

- Compare 4500 and 3000 → No swap.

Array after Pass 3:

[4500, 3000, 2500, 2200]
2. Merge Sort – First Three Stages
Initial Array:

[3000, 4500, 2500, 2200]

Stage 1 – Divide into two halves:
       [3000, 4500, 2500, 2200]
                 |       |
        [3000, 4500]   [2500, 2200]


Stage 2 – Divide into individual elements:
       [3000] [4500]   [2500] [2200]


Stage 3 – Sort and merge:
       [4500, 3000]   [2500, 2200]
                 |      |
          [4500, 3000, 2500, 2200]


Final Sorted Array:

[4500, 3000, 2500, 2200]

Execution Time Comparison
Bubble Sort: 6000 ns
Merge Sort: 6300 ns
Built-in Sort: 615900 ns
