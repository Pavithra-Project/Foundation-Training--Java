
package day2ass.hexaware;

import java.util.*;

public class set3_task3 {

    
    public static void bfs(List<List<Integer>> adj, String hubs[], int start, int dest, int v) {

        boolean vis[] = new boolean[v];
        int parent[] = new int[v];

        Arrays.fill(parent, -1);

        Queue<Integer> q = new LinkedList<>();

        q.add(start);
        vis[start] = true;

        while (!q.isEmpty()) {

            int cur = q.poll();

            if (cur == dest) {
                break;
            }

            for (int node : adj.get(cur)) {

                if (!vis[node]) {

                    vis[node] = true;
                    parent[node] = cur;
                    q.add(node);
                }
            }
        }

        if (!vis[dest]) {
            System.out.println("No route found");
            return;
        }

        
        ArrayList<Integer> path = new ArrayList<>();

        int current = dest;

        while (current != -1) {
            path.add(current);
            current = parent[current];
        }

        Collections.reverse(path);

        System.out.println("Shortest route:");

        for (int node : path) {
            System.out.print(hubs[node] + " ");
        }

        System.out.println("\nMinimum hops: " + (path.size() - 1));
    }

   
    public static void dfs(int node, List<List<Integer>> adj,String hubs[],boolean vis[]) {

        vis[node] = true;

        System.out.print(hubs[node] + " ");

        for (int next : adj.get(node)) {

            if (!vis[next]) {
                dfs(next, adj, hubs, vis);
            }
        }
    }

    
    static void addEdge(List<List<Integer>> adj,
                        int u, int v) {

        adj.get(u).add(v);
        adj.get(v).add(u);
    }

    public static void main(String[] args) {

        int V = 10;

        String hubs[] = {
            "Coimbatore", "Chennai", "Madurai",
            "Salem", "Trichy", "Bangalore",
            "Kochi", "Hyderabad", "Erode",
            "Tirunelveli"
        };

        List<List<Integer>> adj = new ArrayList<>();

        
        for (int i = 0; i < V; i++) {
            adj.add(new ArrayList<>());
        }

      
        addEdge(adj, 0, 1);
        addEdge(adj, 0, 3);
        addEdge(adj, 0, 5);
        addEdge(adj, 1, 7);
        addEdge(adj, 1, 4);
        addEdge(adj, 3, 8);
        addEdge(adj, 3, 5);
        addEdge(adj, 4, 2);
        addEdge(adj, 2, 9);
        addEdge(adj, 5, 6);
        addEdge(adj, 7, 6);

        
        System.out.println("Hub Adjacency List:");

        for (int i = 0; i < V; i++) {

            System.out.print(hubs[i] + " -> ");

            for (int node : adj.get(i)) {
                System.out.print(hubs[node] + " ");
            }

            System.out.println();
        }

        
        System.out.println("\nBFS - Shortest Route:");

        bfs(adj, hubs, 1, 9, V);

        
        System.out.println("\nDFS - Reachable Hubs:");

        boolean vis[] = new boolean[V];

        dfs(0, adj, hubs, vis);

        System.out.println();
    }
}
Output:
BFS - Shortest Route:
Chennai Trichy Madurai Tirunelveli
Minimum hops: 3

DFS - Reachable Hubs:
Coimbatore Chennai Hyderabad Kochi Bangalore Salem Erode Trichy Madurai Tirunelveli
