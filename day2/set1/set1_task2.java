
package day2ass.hexaware;

import java.util.HashMap;

class Hnode {

    String sku;
    String product;
    Hnode next;

    Hnode(String sku, String product) {
        this.sku = sku;
        this.product = product;
        this.next = null;
    }
}

public class set1_task2 {

    static Hnode table[];
    static int size = 5;

    static {
        table = new Hnode[size];
    }

    public static int getIndex(String sku) {
        return Math.floorMod(sku.hashCode(), size);
    }

    public static void insert(String sku, String pro) {

        int index = getIndex(sku);

        Hnode newnode = new Hnode(sku, pro);

        if (table[index] == null) {
            table[index] = newnode;
        } else {
            newnode.next = table[index];
            table[index] = newnode;
        }
    }

    public static String search(String sku) {

        int index = getIndex(sku);

        Hnode temp = table[index];

        while (temp != null) {

            if (temp.sku.equals(sku)) {
                return temp.product;
            }

            temp = temp.next;
        }

        return "Product not found";
    }

    public static void main(String[] args) {

        
        insert("SKU-101", "Laptop");
        insert("SKU-102", "Mobile");
        insert("SKU-103", "Keyboard");

        System.out.println("Custom Hash Table:");

        System.out.println("SKU-101: " + search("SKU-101"));
        System.out.println("SKU-102: " + search("SKU-102"));
        System.out.println("SKU-103: " + search("SKU-103"));
        System.out.println("SKU-106: " + search("SKU-106"));

        
        System.out.println("\nCollision Demonstration:");

        System.out.println("SKU-101 index: " + getIndex("SKU-101"));
        System.out.println("SKU-106 index: " + getIndex("SKU-106"));

        
        HashMap<String, String> map = new HashMap<>();

        map.put("SKU-101", "Laptop");
        map.put("SKU-102", "Mobile");
        map.put("SKU-103", "Keyboard");

        System.out.println("\nBuilt-in HashMap:");

        System.out.println("SKU-101: " + map.get("SKU-101"));
        System.out.println("SKU-102: " + map.get("SKU-102"));
        System.out.println("SKU-103: " + map.get("SKU-103"));

        
        int n = 100000;

        
        size = 200003;
        table = new Hnode[size];

        
        for (int i = 0; i < n; i++) {

            String sku = "SKU-" + i;
            String product = "Product-" + i;

            insert(sku, product);
            map.put(sku, product);
        }

        
        long start1 = System.nanoTime();

        for (int i = 0; i < n; i++) {
            search("SKU-" + i);
        }

        long end1 = System.nanoTime();

        
        long start2 = System.nanoTime();

        for (int i = 0; i < n; i++) {
            map.get("SKU-" + i);
        }

        long end2 = System.nanoTime();

        System.out.println("\nPerformance Comparison:");

        System.out.println("Custom Hash Table: " +
                (end1 - start1) / 1000000.0 + " ms");

        System.out.println("Built-in HashMap: " +
                (end2 - start2) / 1000000.0 + " ms");
    }
}

Output:
Custom Hash Table:
SKU-101: Laptop
SKU-102: Mobile
SKU-103: Keyboard
SKU-106: Product not found

Collision Demonstration:
SKU-101 index: 1
SKU-106 index: 1

Built-in HashMap:
SKU-101: Laptop
SKU-102: Mobile
SKU-103: Keyboard

Performance Comparison:
Custom Hash Table: 23.8049 ms
Built-in HashMap: 14.318 ms

The custom hash table successfully stores and retrieves SKU details using separate chaining to handle collisions. 
Java's built-in HashMap provides the same functionality with less implementation effort.
In this sample run, HashMap lookup was faster, but actual performance depends on the system and test conditions.

