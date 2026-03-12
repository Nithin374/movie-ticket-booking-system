package com.cinema.dao;

import com.cinema.model.Theater;
import com.cinema.util.MongoDBConnection;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.bson.types.ObjectId;

import java.util.ArrayList;
import java.util.List;

public class TheaterDAO {
    private MongoCollection<Document> collection;

    public TheaterDAO() {
        MongoDatabase database = MongoDBConnection.getDatabase();
        collection = database.getCollection("theaters");
    }

    public boolean addTheater(Theater theater) {
        try {
            collection.insertOne(theater.toDocument());
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Theater> getAllTheaters() {
        List<Theater> theaters = new ArrayList<>();
        try {
            for (Document doc : collection.find()) {
                theaters.add(Theater.fromDocument(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return theaters;
    }

    public List<Theater> getTheatersByCity(String city) {
        List<Theater> theaters = new ArrayList<>();
        try {
            Document query = new Document("city", city);
            for (Document doc : collection.find(query)) {
                theaters.add(Theater.fromDocument(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return theaters;
    }

    public Theater getTheaterById(String id) {
        try {
            Document doc = collection.find(new Document("_id", new ObjectId(id))).first();
            return doc != null ? Theater.fromDocument(doc) : null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public Theater getTheaterByName(String name) {
        try {
            Document doc = collection.find(new Document("name", name)).first();
            return doc != null ? Theater.fromDocument(doc) : null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public long getTheaterCount() {
        return collection.countDocuments();
    }
}
