
package day2ass.hexaware;

import java.util.*;

public class set3_task2 {

    public static void main(String[] args) {

        HashMap<String, HashSet<String>> parcels =
                new HashMap<>();

        String[] tracking = {
            "P101", "P102", "P101", "P103", "P101"
        };

        String[] hubs = {
            "Coimbatore", "Madurai",
            "Coimbatore", "Chennai", "Madurai"
        };

        for (int i = 0; i < tracking.length; i++) {

            String id = tracking[i];
            String hub = hubs[i];

            
            parcels.putIfAbsent(id, new HashSet<>());

            HashSet<String> scannedHubs = parcels.get(id);

            
            if (scannedHubs.contains(hub)) {

                System.out.println(
                    "Duplicate scan: " + id +
                    " at " + hub
                );

            }
            else {

                scannedHubs.add(hub);

                System.out.println(
                    id + " scanned at " + hub
                );
            }
        }

        System.out.println("\nParcel Tracking Details:");

        System.out.println(parcels);
    }
}
Output:
P103 scanned at Chennai
P101 scanned at Madurai

Parcel Tracking Details:
{P103=[Chennai], P102=[Madurai], P101=[Coimbatore, Madurai]}


Dry Run – First 4 Passes
Pass 1: P101 scanned at Coimbatore. New parcel, so add Coimbatore to its HashSet.

Pass 2: P102 scanned at Madurai. New parcel, so add Madurai to its HashSet.

Pass 3: P101 scanned at Coimbatore. Coimbatore already exists, so duplicate scan is detected.

Pass 4: P103 scanned at Chennai. New parcel, so add Chennai to its HashSet.
