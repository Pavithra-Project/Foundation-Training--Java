package day2ass.hexaware;
class iNode{
	int data;
	iNode left;
	iNode right;
	iNode(int data)
	{
		this.data=data;
		this.left=null;
		this.right=null;
	}
}
public class set2_task1 {

	static iNode root=null;
	public static iNode insert(iNode root,int id)
	{
		if(root==null)
			return new iNode(id);
		if(id<root.data)
			root.left=insert(root.left,id);
		else if(id>root.data)
			root.right=insert(root.right,id);
		return root;
			
	}
	public static boolean search(iNode root,int id)
	{
		if(root==null)return false;
		if(root.data==id)
			return true;
		if(id<root.data)
		{
			return search(root.left,id);
		}
		else
			return search(root.right,id);
	}
	public static void inorder(iNode root)
	{
		if(root==null)
			return;
		inorder(root.left);
		System.out.print(root.data+" ");
		inorder(root.right);
	}
	public static void preorder(iNode root)
	{
		if(root==null)
			return;
		System.out.print(root.data+" ");
		preorder(root.left);
		preorder(root.right);
	}
	public static void postorder(iNode root)
	{
		if(root==null)
			return;
		
		postorder(root.left);
		postorder(root.right);
		System.out.print(root.data+" ");
	}
	public static void main(String[] args) {
		// TODO Auto-generated method stub
		int claim[]= {50, 30, 70, 20, 40, 60, 80};
		for(int id:claim)
		{
			root=insert(root,id);
		}
		int key = 40;

        if (search(root, key)) {
            System.out.println("Claim " + key + " found");
        }
        else {
            System.out.println("Claim " + key + " not found");
        }

       
        System.out.print("Inorder: ");
        inorder(root);

        System.out.print("\nPreorder: ");
        preorder(root);

        System.out.print("\nPostorder: ");
        postorder(root);

	}

}
Output:
Claim 40 found
Inorder: 20 30 40 50 60 70 80 
Preorder: 50 30 20 40 70 60 80 
Postorder: 20 40 30 60 80 70 50 

Which traversal gives sorted claim IDs?
Answer: Inorder Traversal (LNR).

Because:
- Left subtree contains smaller IDs.
- Root contains the current ID.
- Right subtree contains greater IDs.
Output:
Inorder: 20 30 40 50 60 70 80
