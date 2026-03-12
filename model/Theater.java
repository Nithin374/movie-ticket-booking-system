package com.cinema.model;

import org.bson.Document;
import org.bson.types.ObjectId;

public class Theater {
    private ObjectId id;
    private String name;
    private String city;
    private String address;
    private int totalScreens;

    public Theater() {
    }

    public Theater(String name, String city, String address, int totalScreens) {
        this.name = name;
        this.city = city;
        this.address = address;
        this.totalScreens = totalScreens;
    }

    public Document toDocument() {
        Document doc = new Document();
        if (id != null) {
            doc.append("_id", id);
        }
        doc.append("name", name)
                .append("city", city)
                .append("address", address)
                .append("totalScreens", totalScreens);
        return doc;
    }

    public static Theater fromDocument(Document doc) {
        Theater theater = new Theater();
        theater.setId(doc.getObjectId("_id"));
        theater.setName(doc.getString("name"));
        theater.setCity(doc.getString("city"));
        theater.setAddress(doc.getString("address"));
        theater.setTotalScreens(doc.getInteger("totalScreens"));
        return theater;
    }

    // Getters and Setters
    public ObjectId getId() {
        return id;
    }

    public void setId(ObjectId id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public int getTotalScreens() {
        return totalScreens;
    }

    public void setTotalScreens(int totalScreens) {
        this.totalScreens = totalScreens;
    }
}
