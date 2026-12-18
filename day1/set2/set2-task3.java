
package day2.hexaware;

import java.time.LocalDateTime;
import java.time.Duration;
import java.util.HashMap;


public class set2_task3 {

	static class Transaction {
		
		String account;
		double amount;
		String merchant;
		LocalDateTime time;
		
		Transaction(String account, double amount,
				String merchant, LocalDateTime time) {
			
			this.account = account;
			this.amount = amount;
			this.merchant = merchant;
			this.time = time;
		}
	}
    public static void main(String[] args) {

        Transaction[] transactions = {

            new Transaction("ACC101", 500, "Amazon",
                LocalDateTime.parse("2026-12-16T10:00:00")),

            new Transaction("ACC102", 700, "Flipkart",
                LocalDateTime.parse("2026-12-16T10:02:00")),

            new Transaction("ACC101", 500, "Amazon",
                LocalDateTime.parse("2026-12-16T10:00:45")),

            new Transaction("ACC103", 900, "Amazon",
                LocalDateTime.parse("2026-12-16T10:05:00")),

            new Transaction("ACC102", 700, "Flipkart",
                LocalDateTime.parse("2026-12-16T10:04:00"))
        };

        HashMap<String, LocalDateTime> map = new HashMap<>();

        System.out.println("DUPLICATE TRANSACTIONS");

        for (int i = 0; i < transactions.length; i++) {

            Transaction t = transactions[i];

            String key = t.account + "-" + t.amount + "-" + t.merchant;

            if (map.containsKey(key)) {

                LocalDateTime previousTime = map.get(key);

                long seconds = Math.abs(
                    Duration.between(previousTime, t.time).getSeconds()
                );

                if (seconds <= 60) {

                    System.out.println(
                        "Duplicate: " + t.account + ", " +
                        t.amount + ", " + t.merchant
                    );
                }

                if (t.time.isAfter(previousTime)) {
                    map.put(key, t.time);
                }

            } else {

                map.put(key, t.time);
            }
        }
    }
}

Output:
DUPLICATE TRANSACTIONS
Duplicate: ACC101, 500.0, Amazon

Why HashMap?

HashMap provides O(1) average-time complexity for searching and inserting elements. It avoids comparing every transaction with every other transaction.

Time Complexity: O(n) average.

Space Complexity: O(n).
