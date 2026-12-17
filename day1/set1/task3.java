
package day1.hexaware;

import java.util.*;
import java.io.File;

public class set1_task3 {

    public static void main(String[] args) throws Exception {

        File file = new File("src/day1/hexaware/Order.csv");
        Scanner sc = new Scanner(file);

        sc.nextLine(); 

        HashSet<String> set = new HashSet<>();

        while (sc.hasNextLine()) {

            String line = sc.nextLine();
            String data[] = line.split(",");

            int orderId = Integer.parseInt(data[0].replace("\"","").trim());
            int customerId = Integer.parseInt(data[1].replace("\"", "").trim());

            double amount = Double.parseDouble(data[2].replace("\"", "").trim());

            String createdAt = data[3].replace("\"", "").trim();

            String key = customerId + "|" + amount + "|" + createdAt;

            if (set.contains(key)) {

                System.out.println("Duplicate Order Found: " + orderId);

            }
            else {

                set.add(key);

            }
        }

       
    }
}


Output:
Duplicate Order Found: 1003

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

