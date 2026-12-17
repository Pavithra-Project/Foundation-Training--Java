package day2ass.hexaware;

class Node{
	String data;Node left,right;
	Node(String data)
	{
		this.data=data;
		this.left=null;
		this.right=null;
		
	}
}
public class set1_task1 {
	static Node root=null;
	public static Node insert(Node root,String cat)
	{
		if(root==null)
			return new Node(cat);
		if(cat.compareToIgnoreCase(root.data)<0)
		{
			root.left=insert(root.left,cat);
		}
		else if(cat.compareToIgnoreCase(root.data)>0)
		{
			root.right=insert(root.right,cat);
		}
		return root;
		
	}
	public static boolean search(Node root,String key)
	{
		if(root==null)
			return false;
		if(root.data.equalsIgnoreCase(key))
			return true;
		if(key.compareToIgnoreCase(root.data)<0)
			return search(root.left,key);
		else
			return search(root.right,key);
	
	}
	public static void inorder(Node root)
	{
		if(root==null)
			return;
		inorder(root.left);
		System.out.print(root.data+" ");
		inorder(root.right);
	}
	public static void preorder(Node root)
	{
		if(root==null)
			return;
		System.out.print(root.data+" ");
		preorder(root.left);
		preorder(root.right);
	}
	public static void postorder(Node root)
	{
		if(root==null)
			return;
		
		postorder(root.left);
		postorder(root.right);
		System.out.print(root.data+" ");
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		String categories[]= {"Electronics", "Clothing", "Books",
	            "Furniture", "Groceries", "Mobiles",
	            "Accessories", "Laptops", "Shoes",
	            "Watches", "Beauty", "Sports",
	            "Toys", "Kitchen", "Gaming"};
		for(String cat:categories)
		{
			root=insert(root,cat);
		}
		String key="Mobiles";
		if(search(root,key))
			System.out.println(key + " category found.");
		else
			System.out.println(key + " category not found.");
		System.out.println("\nInorder Traversal:");
        inorder(root);

        System.out.println("\n\nPreorder Traversal:");
        preorder(root);

        System.out.println("\n\nPostorder Traversal:");
        postorder(root);

	}

}

Output:
Mobiles category found.

Inorder Traversal:
Accessories Beauty Books Clothing Electronics Furniture Gaming Groceries Kitchen Laptops Mobiles Shoes Sports Toys Watches 

Preorder Traversal:
Electronics Clothing Books Accessories Beauty Furniture Groceries Gaming Mobiles Laptops Kitchen Shoes Watches Sports Toys 

Postorder Traversal:
Beauty Accessories Books Clothing Gaming Kitchen Laptops Toys Sports Watches Shoes Mobiles Groceries Furniture Electronics 

Tree Traversal Orders:
1. Inorder (LNR): Left → Node → Right
2. Preorder (NLR): Node → Left → Right
3. Postorder (LRN): Left → Right → Node
