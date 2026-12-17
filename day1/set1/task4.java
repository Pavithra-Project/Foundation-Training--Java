
package day1.hexaware;

class MyStack {

    String arr[] = new String[10];
    int top = -1;

    
    void push(String edit) {

        if (top == arr.length - 1) {
            System.out.println("Stack is full");
            return;
        }

        arr[++top] = edit;
    }

    
    String pop() {

        if (top == -1) {
            System.out.println("Stack is empty");
            return null;
        }

        return arr[top--];
    }

    boolean isEmpty() {
        return top == -1;
    }
}

class MyQueue {

    int arr[] = new int[10];
    int front = 0;
    int rear = -1;
    int size = 0;

   
    void enqueue(int orderId) {

        if (size == arr.length) {
            System.out.println("Queue is full");
            return;
        }

        rear = (rear + 1) % arr.length;
        arr[rear] = orderId;
        size++;
    }

    
    int dequeue() {

        if (size == 0) {
            System.out.println("Queue is empty");
            return -1;
        }

        int order = arr[front];

        front = (front + 1) % arr.length;
        size--;

        return order;
    }

    boolean isEmpty() {
        return size == 0;
    }
}

public class set1_task4 {

    public static void main(String[] args) {

        
        System.out.println("Own Stack - Undo Order Edit");

        MyStack stack = new MyStack();

        stack.push("Order 1001: Amount changed from 500 to 700");
        stack.push("Order 1002: Amount changed from 800 to 900");
        stack.push("Order 1003: Amount changed from 1000 to 1200");

        System.out.println("Undo: " + stack.pop());
        System.out.println("Undo: " + stack.pop());

       
        System.out.println("\nOwn Queue - Dispatch Line");

        MyQueue queue = new MyQueue();

        queue.enqueue(1001);
        queue.enqueue(1002);
        queue.enqueue(1003);

        System.out.println("Dispatch: " + queue.dequeue());
        System.out.println("Dispatch: " + queue.dequeue());


        
        System.out.println("\nBuilt-in Stack");

        java.util.Stack<String> s = new java.util.Stack<>();

        s.push("Order 1001 edited");
        s.push("Order 1002 edited");
        s.push("Order 1003 edited");

        System.out.println("Undo: " + s.pop());
        System.out.println("Undo: " + s.pop());


        
        System.out.println("\nBuilt-in Queue");

        java.util.Queue<Integer> q =
            new java.util.LinkedList<>();

        q.offer(1001);
        q.offer(1002);
        q.offer(1003);

        System.out.println("Dispatch: " + q.poll());
        System.out.println("Dispatch: " + q.poll());
    }
}


Output:
Own Stack - Undo Order Edit
Undo: Order 1003: Amount changed from 1000 to 1200
Undo: Order 1002: Amount changed from 800 to 900

Own Queue - Dispatch Line
Dispatch: 1001
Dispatch: 1002

Built-in Stack
Undo: Order 1003 edited
Undo: Order 1002 edited

Built-in Queue
Dispatch: 1001
Dispatch: 1002

    Custom vs Built-in Comparison
- Custom Stack: Requires manual array management and overflow/underflow checks.
- Built-in Stack: Provides ready-made stack operations.
- Custom Queue: Uses a circular array to reuse available space.
- Built-in Queue: Uses Java's collection framework and reduces manual implementation.
