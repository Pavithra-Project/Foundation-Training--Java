package day2ass.hexaware;
import java.util.*;
import java.util.Set;

class Claim{
	String policyNum;
	String incidentDate;
	Claim(String policyNum,String incidentDate)
	{
		this.policyNum=policyNum;
		this.incidentDate=incidentDate;
	}
}
public class set2_task2 {

	
	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Claim claim[] ={
		new Claim("POL123", "2026-12-10"),
        new Claim("pol123", "2026-12-10"),
        new Claim("POL 123", "2026-12-10"),
        new Claim("POL456", "2026-12-11"),
        new Claim("POL456", "2026-12-11")};
		Set<String>set=new HashSet<>();
		for(Claim c:claim)
		{
			String policy=c.policyNum.replaceAll("\\s+", "").toUpperCase();
			String key=policy+"|"+c.incidentDate;
			if(set.contains(key))
			{
				System.out.println("Duplicate claim: " + key);
			}
			else
			{
				set.add(key);
				System.out.println("New claim: " + key);
			}
		}

	}

}
Output:
New claim: POL123|2026-12-10
Duplicate claim: POL123|2026-12-10
Duplicate claim: POL123|2026-12-10
New claim: POL456|2026-12-11
Duplicate claim: POL456|2026-12-11


A hash collision occurs when two different keys produce the same hash code.

Java's HashSet internally uses a HashMap to store elements.
- HashSet calculates the hash code of the key.
- If two keys have the same hash code, Java checks their equality using equals().
- If the keys are equal, the duplicate is not inserted.
- If they are different, both keys can be stored.
