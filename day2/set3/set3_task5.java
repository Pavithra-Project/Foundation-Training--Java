package day2ass.hexaware;

public class set3_task5 {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

		String s="A-B-C-b-a".toLowerCase();
		int left=0;
		int right=s.length()-1;
		boolean flag=true;
		while(left<right)
		{
			if(!Character.isLetterOrDigit(s.charAt(left)))
				left++;
			else if(!Character.isLetterOrDigit(s.charAt(right)))
				right--;
			else
			{
				if(s.charAt(left)!=s.charAt(right))
				{
					flag=false;
					break;
				}
				left++;
				right--;
			}
		}
		if(flag)
		{
			System.out.println("Palindrome");
		}
		else
			System.out.println("Not Palindrome");
	}

}

Output:
Palindrome

1. Two Pointers: Compares characters from the beginning and end of the string.
2. Lowercase Conversion: Ignores uppercase and lowercase differences.
3. Character.isLetterOrDigit(): Skips separators such as hyphens and spaces.
4. Flag Variable: Tracks whether the route is a palindrome.
5. Character Comparison: If two characters differ, the route is not a palindrome.
