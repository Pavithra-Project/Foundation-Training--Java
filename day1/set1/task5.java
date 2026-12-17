package day1.hexaware;

public class set1_task5 {

    
    public static int greedy(int[] coins, int amount) {

        int count = 0;

        for (int i = 0; i < coins.length; i++) {

            count += amount / coins[i];

            amount = amount % coins[i];
        }

        if (amount != 0) {
            return -1;
        }

        return count;
    }

    
    public static int dp(int[] coins, int amount) {

        int[] minCoins = new int[amount + 1];

        for (int i = 1; i <= amount; i++) {
            minCoins[i] = amount + 1;
        }

        minCoins[0] = 0;

        for (int i = 1; i <= amount; i++) {

            for (int j = 0; j < coins.length; j++) {

                if (coins[j] <= i) {

                    minCoins[i] = Math.min(
                        minCoins[i],
                        1 + minCoins[i - coins[j]]
                    );
                }
            }
        }

        if (minCoins[amount] > amount) {
            return -1;
        }

        return minCoins[amount];
    }

    public static void main(String[] args) {

       
        int[] coins = {4, 3, 1};

        int amount = 6;

        int greedyResult = greedy(coins, amount);

        int dpResult = dp(coins, amount);

        System.out.println("Refund Amount: " + amount);

        System.out.println("\nGREEDY APPROACH");
        System.out.println("Minimum Coins: " + greedyResult);

        System.out.println("\nDYNAMIC PROGRAMMING");
        System.out.println("Minimum Coins: " + dpResult);

        System.out.println("\nCOMPARISON");

        if (greedyResult == dpResult) {
            System.out.println("Both approaches give the same result.");
        } else {
            System.out.println("Greedy does not give the optimal result.");
            System.out.println("DP gives the minimum number of coins.");
        }
    }
}

Output:
efund Amount: 6

GREEDY APPROACH
Minimum Coins: 3

DYNAMIC PROGRAMMING
Minimum Coins: 2

COMPARISON
Greedy does not give the optimal result.
DP gives the minimum number of coins.
