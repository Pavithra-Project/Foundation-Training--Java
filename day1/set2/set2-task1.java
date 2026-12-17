
package day2.hexaware;

public class set2_task1 {

    public static int binarySearch(int arr[], int tar) {

        int low = 0;
        int high = arr.length - 1;
        int cnt = 0;

        while (low <= high) {

            int mid = (low + high) / 2;
            cnt++;

            if (arr[mid] == tar) {
                System.out.println("Binary Search Comparisons: " + cnt);
                return mid;
            }
            else if (arr[mid] < tar) {
                low = mid + 1;
            }
            else {
                high = mid - 1;
            }
        }

        System.out.println("Binary Search Comparisons: " + cnt);
        return -1;
    }

    public static int linearSearch(int arr[], int tar) {

        int cnt = 0;

        for (int i = 0; i < arr.length; i++) {

            cnt++;

            if (arr[i] == tar) {
                System.out.println("Linear Search Comparisons: " + cnt);
                return i;
            }
        }

        System.out.println("Linear Search Comparisons: " + cnt);
        return -1;
    }

    public static void main(String[] args) {

        int arr[] = new int[100000];

        for (int i = 0; i < arr.length; i++) {
            arr[i] = i + 1;
        }

        int tar = 100;

        System.out.println("Binary Search");
        int b = binarySearch(arr, tar);
        System.out.println("Position: " + (b + 1));

        System.out.println("\nLinear Search");
        int l = linearSearch(arr, tar);
        System.out.println("Position: " + (l + 1));
    }
}

Output:
Binary Search
Binary Search Comparisons: 15
Position: 100

Linear Search
Linear Search Comparisons: 100
Position: 100

Binary Search
Best Case Comparisons: 1
Average Case Comparisons: 16
Worst Case Comparisons: 17

Linear Search
Best Case Comparisons: 1
Average Case Comparisons: 50001
Worst Case Comparisons: 100000
