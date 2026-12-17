
package day2ass.hexaware;

class Nodes {
    int data;
    Nodes left, right;

    Nodes(int data) {
        this.data = data;
        left = right = null;
    }
}

public class set3_task1 {

    Nodes root;

    
    Nodes insert(Nodes root, int data) {

        if (root == null) {
            return new Nodes(data);
        }

        if (data < root.data) {
            root.left = insert(root.left, data);
        }
        else if (data > root.data) {
            root.right = insert(root.right, data);
        }

        return root;
    }

    
    boolean search(Nodes root, int key) {

        if (root == null) {
            return false;
        }

        if (root.data == key) {
            return true;
        }

        if (key < root.data) {
            return search(root.left, key);
        }
        else {
            return search(root.right, key);
        }
    }

    
    int height(Nodes root) {

        if (root == null) {
            return -1;
        }

        int leftHeight = height(root.left);
        int rightHeight = height(root.right);

        return 1 + Math.max(leftHeight, rightHeight);
    }

    public static void main(String[] args) {

    	set3_task1 tree = new set3_task1();

        int[] hubs = {50, 30, 70, 20, 40, 60, 80};

        for (int code : hubs) {
            tree.root = tree.insert(tree.root, code);
        }

        int key = 60;

        if (tree.search(tree.root, key)) {
            System.out.println(key + " Hub found");
        }
        else {
            System.out.println(key + " Hub not found");
        }

        System.out.println("Tree height: " +
                           tree.height(tree.root));
    }
}
Output:
60 Hub found
Tree height: 2

A Binary Search Tree was implemented to store courier hub codes. 
Insertion and search operations were performed successfully, and the height of the tree was calculated as 2.
Sorted input creates a skewed tree, increasing the height and making searching and insertion slower.
