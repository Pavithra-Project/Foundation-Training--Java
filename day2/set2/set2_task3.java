
package day2ass.hexaware;

import java.util.*;

public class set2_task3 {

   
    public static void bfs(List<List<Integer>> adj,
                           String stages[], int start, int end) {

        int v = stages.length;

        boolean visited[] = new boolean[v];
        int parent[] = new int[v];

        Arrays.fill(parent, -1);

        Queue<Integer> q = new LinkedList<>();

        q.add(start);
        visited[start] = true;

        while (!q.isEmpty()) {

            int cur = q.poll();

            if (cur == end)
                break;

            for (int next : adj.get(cur)) {

                if (!visited[next]) {

                    visited[next] = true;
                    parent[next] = cur;
                    q.add(next);
                }
            }
        }

        if (!visited[end]) {
            System.out.println("No path found");
            return;
        }

        ArrayList<Integer> path = new ArrayList<>();

        int current = end;

        while (current != -1) {
            path.add(current);
            current = parent[current];
        }

        Collections.reverse(path);

        System.out.println("Shortest path:");

        for (int node : path) {
            System.out.print(stages[node] + " ");
        }

        System.out.println();
        System.out.println("Number of transitions: " + (path.size() - 1));
    }

    
    public static boolean dfs(int node,
                              List<List<Integer>> adj,
                              boolean visited[],
                              boolean path[]) {

        visited[node] = true;
        path[node] = true;

        for (int next : adj.get(node)) {

            if (!visited[next]) {

                if (dfs(next, adj, visited, path))
                    return true;

            } else if (path[next]) {

                return true;
            }
        }

        path[node] = false;

        return false;
    }

    public static void main(String[] args) {

        String stages[] = {
            "Registration",
            "Assessment",
            "Surveyor",
            "Settlement"
        };

        int v = stages.length;

        List<List<Integer>> adj = new ArrayList<>();

        for (int i = 0; i < v; i++) {
            adj.add(new ArrayList<>());
        }

        
        adj.get(0).add(1); // Registration -> Assessment
        adj.get(1).add(2); // Assessment -> Surveyor
        adj.get(2).add(3); // Surveyor -> Settlement
        adj.get(1).add(3); // Assessment -> Settlement
        adj.get(2).add(1); // Surveyor -> Assessment (loop)

        
        bfs(adj, stages, 0, 3);

        
        boolean visited[] = new boolean[v];
        boolean path[] = new boolean[v];

        boolean cycle = false;

        for (int i = 0; i < v; i++) {

            if (!visited[i]) {

                if (dfs(i, adj, visited, path)) {
                    cycle = true;
                    break;
                }
            }
        }

        if (cycle)
            System.out.println("Cycle detected");
        else
            System.out.println("No cycle detected");
    }
}
Output:
Shortest path:
Registration Assessment Settlement 
Number of transitions: 2
Cycle detected


Operation	         Time Complexity	Space Complexity
Graph creation     O(V + E)	          O(V + E)
BFS	               O(V + E)	          O(V)
DFS cycle detection	O(V + E)	        O(V)
  
1. Represent approval stages – Directed Graph: Represents one-way transitions between Registration, Assessment, Surveyor and Settlement.

2. Store connections – Adjacency List: Stores the connections between different approval stages efficiently.

3. Find shortest path – BFS + Queue: Finds the minimum number of transitions between two stages in an unweighted graph.

4. Reconstruct shortest path – Parent Array: Stores the previous node to rebuild the shortest path.

5. Detect loops – DFS + Recursion Stack: Identifies cycles by checking whether a node is already present in the current recursion path.
