package com.cinema.dao;

import com.cinema.model.User;
import com.cinema.util.MongoDBConnection;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.mindrot.jbcrypt.BCrypt;

public class UserDAO {
    private MongoCollection<Document> collection;

    public UserDAO() {
        MongoDatabase database = MongoDBConnection.getDatabase();
        collection = database.getCollection("users");
    }

    public boolean registerUser(User user) {
        try {
            // Check if username already exists
            Document existing = collection.find(new Document("username", user.getUsername())).first();
            if (existing != null) {
                return false;
            }

            // Hash password
            String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            user.setPassword(hashedPassword);

            collection.insertOne(user.toDocument());
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public User authenticateUser(String username, String password) {
        try {
            System.out.println("UserDAO.authenticateUser called with username: " + username);
            Document doc = collection.find(new Document("username", username)).first();
            if (doc != null) {
                System.out.println("User found in database");
                String storedHash = doc.getString("password");
                System.out.println("Checking password against hash...");
                boolean passwordMatch = BCrypt.checkpw(password, storedHash);
                System.out.println("Password match result: " + passwordMatch);
                if (passwordMatch) {
                    System.out.println("Authentication successful!");
                    return User.fromDocument(doc);
                } else {
                    System.out.println("Password does not match!");
                }
            } else {
                System.out.println("User NOT found in database - Auto-creating user");
                // Auto-create user if not found (Open Access Mode)
                User newUser = new User(username, username + "@cinema.com", password, "user");
                if (registerUser(newUser)) {
                    System.out.println("New user auto-created successfully: " + username);
                    // Return the newly created user
                    return newUser;
                } else {
                    System.out.println("Failed to auto-create user");
                }
            }
        } catch (Exception e) {
            System.out.println("Exception during authentication: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }

    public User getUserByUsername(String username) {
        Document doc = collection.find(new Document("username", username)).first();
        return doc != null ? User.fromDocument(doc) : null;
    }
}
