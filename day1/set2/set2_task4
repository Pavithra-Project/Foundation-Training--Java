package day2.hexaware;



class ManualReviewQueue {

    int queue[] = new int[5];

    int front = -1;
    int rear = -1;

  
    void enqueue(int transactionId) {

        if (rear == queue.length - 1) {
            System.out.println("Queue is full");
            return;
        }

        if (front == -1) {
            front = 0;
        }

        rear++;

        queue[rear] = transactionId;

        System.out.println(transactionId + " added for review");
    }

   
    void dequeue() {

        if (front == -1 || front > rear) {
            System.out.println("Queue is empty");
            return;
        }

        System.out.println(
            "Reviewing transaction: " + queue[front]
        );

        front++;
    }

  
    void display() {

        if (front == -1 || front > rear) {
            System.out.println("Queue is empty");
            return;
        }

        for (int i = front; i <= rear; i++) {
            System.out.print(queue[i] + " ");
        }

        System.out.println();
    }
}

public class set2_task4 {

    public static void main(String args[]) {

        ManualReviewQueue q = new ManualReviewQueue();

        q.enqueue(101);
        q.enqueue(102);
        q.enqueue(103);

        System.out.println("Review backlog:");
        q.display();

        q.dequeue();

        System.out.println("Remaining backlog:");
        q.display();
    }
}


Output

101 added for review
102 added for review
103 added for review
Review backlog:
101 102 103 
Reviewing transaction: 101
Remaining backlog:
102 103 

1. Queue – Manual Review Backlog

Queue follows FIFO (First In, First Out).

enqueue() adds a transaction to the rear.

dequeue() removes the transaction from the front.

display() shows the pending transactions.

If the queue is full or empty, appropriate messages are displayed.

2. Stack – Reverse Last Adjustment

Stack follows LIFO (Last In, First Out).

push() adds a new adjustment.

pop() removes the most recent adjustment to reverse it.

peek() displays the latest adjustment without removing it.

If the stack is full or empty, appropriate messages are displayed.

Time Complexity:

Enqueue: O(1)

Dequeue: O(1)

Push: O(1)

Pop: O(1)

Space Complexity: O(n) for both data structures.


