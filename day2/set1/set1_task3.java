package day2ass.hexaware;
import java.util.*;
public class set1_task3 {
	public static void bfs(List<List<Integer>>adj,String ser[],int v)
	{
		int indegree[]=new int[v];
		for(int i=0;i<v;i++)
		{
			for(int node:adj.get(i))
			{
				indegree[node]++;
			}
		}
		Queue<Integer>q=new LinkedList<>();
		for(int i=0;i<v;i++)
		{
			if(indegree[i]==0)
				q.add(i);
				
		}
		int cnt=0;
		while(!q.isEmpty())
		{
			int cur=q.poll();
			System.out.print(ser[cur]+" ");
			cnt++;
			for(int node:adj.get(cur))
			{
				indegree[node]--;
				if(indegree[node]==0)
					q.add(node);
			}
			
		}
		if(cnt!=v)
			System.out.println("\nCannot deploy: circular dependency!");
		else {
            System.out.println();
        }
	}
	public static boolean dfs(int node,List<List<Integer>>adj,int v,boolean vis[],boolean path[])
	{
		vis[node]=true;
		path[node]=true;
		for(int next:adj.get(node))
		{
			if(!vis[next])
			{
				if(dfs(next,adj,v,vis,path))
					return true;
			}
			else if(path[next])
			{
				return true;
			}
		}
		path[node]=false;
		return false;
		
	}
	public static boolean hasCycle(List<List<Integer>>adj,int v,boolean vis[],boolean path[])
	{
		for(int i=0;i<v;i++)
		{
			if(!vis[i])
			{
				if(dfs(i,adj,v,vis,path))
				{
					return true;
				}
			}
		}
		return false;
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		int V=5;
		String services[]= {"Cart","Pricing","Inventory","Payment","Order"};
		List<List<Integer>>adj=new ArrayList<>();
		for(int i=0;i<V;i++)
			adj.add(new ArrayList<>());
		
		addEdge(adj,1,0); // Pricing -> Cart
		addEdge(adj,2,0);// Inventory -> Cart
		addEdge(adj,0,4);// Cart -> Order
		addEdge(adj,2,3);// Inventory -> Payment
		addEdge(adj,2,4);// Inventory -> Order
		
		System.out.println("Dependency Graph:");
		
		for(int i=0;i<V;i++)
		{
			System.out.print(services[i]+"->");
			for(int node:adj.get(i))
			{
				System.out.print(services[node]+" ");
			}
			
		}
		System.out.println("\nDeployment Order using BFS:");
		bfs(adj,services,V);
		boolean visited[] = new boolean[V];
	    boolean path[] = new boolean[V];
	    
	    if (hasCycle(adj, V, visited, path)) {
            System.out.println("Circular dependency detected!");
        } else {
            System.out.println("No circular dependency.");
        }
	    
	    addEdge(adj, 4, 1);
	    boolean visited2[] = new boolean[V];
        boolean path2[] = new boolean[V];
	    System.out.println("\nAfter adding Order -> Pricing:");
	    if (hasCycle(adj, V, visited2, path2)) {
            System.out.println("Circular dependency detected!");
        } else {
            System.out.println("No circular dependency.");
        }
	    
    }

	

	static void addEdge(List<List<Integer>>adj,int u,int v)
	{
		adj.get(u).add(v);
	}
}


Dependency Graph:
Cart->Order Pricing->Cart Inventory->Cart Payment Order Payment->Order->
Deployment Order using BFS:
Pricing Inventory Cart Payment Order 
No circular dependency.

After adding Order -> Pricing:
Circular dependency detected!

Short explanation of algorithm choices
1. Directed Graph: Represents dependencies between microservices.
2. Adjacency List: Stores the outgoing dependencies of each service.
3. BFS (Kahn's Algorithm): Uses indegree to generate a valid deployment order.
4. Queue: Processes services whose indegree is zero.
5. Indegree Array: Tracks how many dependencies each service has.
6. DFS: Traverses the graph to detect circular dependencies.
7. Visited Array: Prevents revisiting already explored services.
8. Recursion Path Array: Detects a back edge, which indicates a cycle.
