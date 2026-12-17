
package day2ass.hexaware;

import java.time.LocalDateTime;
import java.util.HashSet;

class Order {
    int customerId;
    double amount;
    LocalDateTime time;

    Order(int customerId, double amount, String time) {
        this.customerId = customerId;
        this.amount = amount;
        this.time = LocalDateTime.parse(time);
    }
}

public class set1_task5 {

    public static void main(String[] args) {

        Order orders[] = {
            new Order(101, 500, "2026-12-17T10:15:10"),
            new Order(102, 700, "2026-12-17T10:16:20"),
            new Order(101, 500, "2026-12-17T10:15:45"),
            new Order(103, 300, "2026-12-17T10:17:10"),
            new Order(102, 700, "2026-12-17T10:16:50")
        };

        HashSet<String> set = new HashSet<>();

        for (Order o : orders) {

            String key = o.customerId + "|" +
                         o.amount + "|" +
                         o.time.withSecond(0).withNano(0);

            if (set.contains(key)) {
                System.out.println("Duplicate order: " + key);
            } else {
                set.add(key);
                System.out.println("New order: " + key);
            }
        }
    }
}
Output:
New order: 101|500.0|2026-12-17T10:15
New order: 102|700.0|2026-12-17T10:16
Duplicate order: 101|500.0|2026-12-17T10:15
New order: 103|300.0|2026-12-17T10:17
Duplicate order: 102|700.0|2026-12-17T10:16

