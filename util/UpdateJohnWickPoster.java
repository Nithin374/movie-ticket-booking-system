package com.cinema.util;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;

public class UpdateJohnWickPoster {
    public static void main(String[] args) {
        MongoDatabase database = MongoDBConnection.getDatabase();
        MongoCollection<Document> movieCollection = database.getCollection("movies");

        System.out.println("Updating John Wick poster...");

        // Update John Wick movie poster
        Document query = new Document("title", "John Wick: Chapter 4");
        Document update = new Document("$set",
                new Document("posterUrl", "https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500&q=80"));

        movieCollection.updateOne(query, update);

        System.out.println("John Wick poster updated successfully!");

        // Verify the update
        Document johnWick = movieCollection.find(query).first();
        if (johnWick != null) {
            System.out.println("New poster URL: " + johnWick.getString("posterUrl"));
        }

        MongoDBConnection.close();
    }
}
