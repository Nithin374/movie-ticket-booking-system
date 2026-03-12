package com.cinema.util;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.mindrot.jbcrypt.BCrypt;

public class CheckUsers {
    public static void main(String[] args) {
        MongoDatabase database = MongoDBConnection.getDatabase();
        MongoCollection<Document> userCollection = database.getCollection("users");

        System.out.println("=== Checking Users in Database ===\n");

        // Check all users
        for (Document doc : userCollection.find()) {
            System.out.println("Username: " + doc.getString("username"));
            System.out.println("Email: " + doc.getString("email"));
            System.out.println("Role: " + doc.getString("role"));
            System.out.println("Password Hash: " + doc.getString("password"));
            System.out.println("---");
        }

        System.out.println("\n=== Testing Password Verification ===\n");

        // Test nithin password
        Document nithinDoc = userCollection.find(new Document("username", "nithin")).first();
        if (nithinDoc != null) {
            String storedHash = nithinDoc.getString("password");
            String testPassword = "nithin123";

            System.out.println("Testing 'nithin' with password 'nithin123':");
            System.out.println("Stored hash: " + storedHash);

            boolean matches = BCrypt.checkpw(testPassword, storedHash);
            System.out.println("Password matches: " + matches);

            if (!matches) {
                System.out.println("\nPassword verification FAILED!");
                System.out.println("The stored hash doesn't match 'nithin123'");
            }
        } else {
            System.out.println("User 'nithin' NOT FOUND in database!");
        }

        System.out.println("\n=== Testing Admin Login ===\n");

        // Test admin password
        Document adminDoc = userCollection.find(new Document("username", "admin")).first();
        if (adminDoc != null) {
            String storedHash = adminDoc.getString("password");
            String testPassword = "admin123";

            System.out.println("Testing 'admin' with password 'admin123':");
            System.out.println("Stored hash: " + storedHash);

            boolean matches = BCrypt.checkpw(testPassword, storedHash);
            System.out.println("Password matches: " + matches);
        } else {
            System.out.println("Admin user NOT FOUND in database!");
        }

        MongoDBConnection.close();
    }
}
