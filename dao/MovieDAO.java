package com.cinema.dao;

import com.cinema.model.Movie;
import com.cinema.util.MongoDBConnection;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.bson.types.ObjectId;

import java.util.ArrayList;
import java.util.List;

public class MovieDAO {
    private MongoCollection<Document> collection;

    public MovieDAO() {
        MongoDatabase database = MongoDBConnection.getDatabase();
        collection = database.getCollection("movies");
    }

    public boolean addMovie(Movie movie) {
        try {
            collection.insertOne(movie.toDocument());
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Movie> getAllMovies() {
        List<Movie> movies = new ArrayList<>();
        try {
            for (Document doc : collection.find()) {
                movies.add(Movie.fromDocument(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return movies;
    }

    public Movie getMovieById(String id) {
        try {
            Document doc = collection.find(new Document("_id", new ObjectId(id))).first();
            return doc != null ? Movie.fromDocument(doc) : null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public Movie getMovieByTitle(String title) {
        try {
            Document doc = collection.find(new Document("title", title)).first();
            return doc != null ? Movie.fromDocument(doc) : null;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<Movie> getMoviesByCity(String city) {
        List<Movie> movies = new ArrayList<>();
        try {
            Document query = new Document("city", city);
            for (Document doc : collection.find(query)) {
                movies.add(Movie.fromDocument(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return movies;
    }

    public List<Movie> getMoviesByTitleAndCity(String title, String city) {
        List<Movie> movies = new ArrayList<>();
        try {
            Document query = new Document("title", title).append("city", city);
            for (Document doc : collection.find(query)) {
                movies.add(Movie.fromDocument(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return movies;
    }

    public long getMovieCount() {
        return collection.countDocuments();
    }
}
