
package day1.hexaware;

public class set2_task5 {

   
    public static void bruteForce(int[] a) {

        int min = a[0];
        int max = a[0];

        for (int i = 1; i < a.length; i++) {

            if (a[i] < min) {
                min = a[i];
            }

            if (a[i] > max) {
                max = a[i];
            }
        }

        System.out.println("BRUTE FORCE");
        System.out.println("Minimum Amount: " + min);
        System.out.println("Maximum Amount: " + max);
    }

  
    public static int[] divideConquer(int[] a, int low, int high) {

       
        if (low == high) {
            return new int[]{a[low], a[low]};
        }

        
        if (high == low + 1) {

            int min = Math.min(a[low], a[high]);
            int max = Math.max(a[low], a[high]);

            return new int[]{min, max};
        }

        
        int mid = (low + high) / 2;

        
        int[] left = divideConquer(a, low, mid);

      
        int[] right = divideConquer(a, mid + 1, high);

       
        int min = Math.min(left[0], right[0]);
        int max = Math.max(left[1], right[1]);

        return new int[]{min, max};
    }

    public static void main(String[] args) {

        int[] amounts = {
            4500, 1200, 7800, 2500, 9000,
            3200, 1500, 6700, 1100, 8500
        };

        long start1 = System.nanoTime();

        bruteForce(amounts);

        long end1 = System.nanoTime();

        long start2 = System.nanoTime();

        int[] result = divideConquer(amounts, 0, amounts.length - 1);

        long end2 = System.nanoTime();

        System.out.println("\nDIVIDE AND CONQUER");
        System.out.println("Minimum Amount: " + result[0]);
        System.out.println("Maximum Amount: " + result[1]);

        double bruteTime = (end1 - start1) / 1_000_000.0;
        double dcTime = (end2 - start2) / 1_000_000.0;

        System.out.println("\nTIME COMPARISON");
        System.out.println("Brute Force Time: " + bruteTime + " ms");
        System.out.println("Divide and Conquer Time: " + dcTime + " ms");
    }
}

Output:
BRUTE FORCE
Minimum Amount: 1100
Maximum Amount: 9000

DIVIDE AND CONQUER
Minimum Amount: 1100
Maximum Amount: 9000

TIME COMPARISON
Brute Force Time: 13.1043 ms
Divide and Conquer Time: 0.0626 ms
