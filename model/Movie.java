package com.cinema.model;

import org.bson.Document;
import org.bson.types.ObjectId;

public class Movie {
    private ObjectId id;
    private String title;
    private String genre;
    private String duration;
    private String rating;
    private double price;
    private String posterUrl;
    private String trailerUrl;
    private String description;
    private String location;
    private String city;
    private String theaterName;

    public Movie() {
    }

    public Movie(String title, String genre, String duration, String rating,
            double price, String posterUrl, String trailerUrl, String description,
            String location, String city, String theaterName) {
        this.title = title;
        this.genre = genre;
        this.duration = duration;
        this.rating = rating;
        this.price = price;
        this.posterUrl = posterUrl;
        this.trailerUrl = trailerUrl;
        this.description = description;
        this.location = location;
        this.city = city;
        this.theaterName = theaterName;
    }

    public Document toDocument() {
        Document doc = new Document();
        if (id != null) {
            doc.append("_id", id);
        }
        doc.append("title", title)
                .append("genre", genre)
                .append("duration", duration)
                .append("rating", rating)
                .append("price", price)
                .append("posterUrl", posterUrl)
                .append("trailerUrl", trailerUrl)
                .append("description", description)
                .append("location", location)
                .append("city", city)
                .append("theaterName", theaterName);
        return doc;
    }

    public static Movie fromDocument(Document doc) {
        Movie movie = new Movie();
        movie.setId(doc.getObjectId("_id"));
        movie.setTitle(doc.getString("title"));
        movie.setGenre(doc.getString("genre"));
        movie.setDuration(doc.getString("duration"));
        movie.setRating(doc.getString("rating"));
        movie.setPrice(doc.getDouble("price"));
        movie.setPosterUrl(doc.getString("posterUrl"));
        movie.setTrailerUrl(doc.getString("trailerUrl"));
        movie.setDescription(doc.getString("description"));
        movie.setLocation(doc.getString("location"));
        movie.setCity(doc.getString("city"));
        movie.setTheaterName(doc.getString("theaterName"));
        return movie;
    }

    // Getters and Setters
    public ObjectId getId() {
        return id;
    }

    public void setId(ObjectId id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public String getRating() {
        return rating;
    }

    public void setRating(String rating) {
        this.rating = rating;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getPosterUrl() {
        return posterUrl;
    }

    public void setPosterUrl(String posterUrl) {
        this.posterUrl = posterUrl;
    }

    public String getTrailerUrl() {
        return trailerUrl;
    }

    public void setTrailerUrl(String trailerUrl) {
        this.trailerUrl = trailerUrl;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getTheaterName() {
        return theaterName;
    }

    public void setTheaterName(String theaterName) {
        this.theaterName = theaterName;
    }
}
