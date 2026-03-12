package com.cinema.util;

import com.cinema.dao.MovieDAO;
import com.cinema.model.Movie;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;

public class ResetMovies {

    public static void main(String[] args) {
        System.out.println("Clearing existing movies...");

        // Clear all movies
        MongoDatabase database = MongoDBConnection.getDatabase();
        MongoCollection<Document> collection = database.getCollection("movies");
        collection.deleteMany(new Document());

        System.out.println("All movies cleared. Adding 8 movies for each city...");

        MovieDAO movieDAO = new MovieDAO();

        // Define 8 popular movies
        String[][] movieData = {
                { "Avatar: The Way of Water", "Sci-Fi/Adventure", "3h 12min", "PG-13", "350.0",
                        "https://images.unsplash.com/photo-1626814026160-2237a95fc5a0?w=500",
                        "https://www.youtube.com/watch?v=d9MyW72ELq0",
                        "Jake Sully and Ney'tiri have formed a family and are doing everything to stay together." },
                { "Spider-Man: Across the Spider-Verse", "Animation/Action", "2h 20min", "PG", "300.0",
                        "https://images.unsplash.com/photo-1635805737707-575885ab0820?w=500",
                        "https://www.youtube.com/watch?v=cqGjhVJWtEg",
                        "Miles Morales catapults across the Multiverse, where he encounters a team of Spider-People." },
                { "Oppenheimer", "Biography/Drama", "3h 0min", "R", "400.0",
                        "https://images.unsplash.com/photo-1594908900066-3f47337549d8?w=500",
                        "https://www.youtube.com/watch?v=uYPbbksJxIg",
                        "The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb." },
                { "John Wick: Chapter 4", "Action/Thriller", "2h 49min", "R", "380.0",
                        "https://images.unsplash.com/photo-1509347528160-9a9e33742cdb?w=500",
                        "https://www.youtube.com/watch?v=qEVUtrk8_B4",
                        "John Wick uncovers a path to defeating The High Table." },
                { "Guardians of the Galaxy Vol. 3", "Action/Adventure", "2h 30min", "PG-13", "320.0",
                        "https://images.unsplash.com/photo-1598899134739-24c46f58b8c0?w=500",
                        "https://www.youtube.com/watch?v=u3V5KDHRQvk",
                        "Still reeling from the loss of Gamora, Peter Quill rallies his team to defend the universe." },
                { "Inception", "Sci-Fi/Thriller", "2h 28min", "PG-13", "320.0",
                        "https://images.unsplash.com/photo-1571847140471-1d7766e825ea?w=500",
                        "https://www.youtube.com/watch?v=YoHD9XEInc0",
                        "A thief who steals corporate secrets through dream-sharing technology." },
                { "The Dark Knight", "Action/Crime", "2h 32min", "PG-13", "360.0",
                        "https://images.unsplash.com/photo-1531259683007-016a7b628fc3?w=500",
                        "https://www.youtube.com/watch?v=EXeTwQWrcwY",
                        "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham." },
                { "Interstellar", "Sci-Fi/Drama", "2h 49min", "PG-13", "380.0",
                        "https://images.unsplash.com/photo-1419242902214-272b3f66ee7a?w=500",
                        "https://www.youtube.com/watch?v=zSWdZVtXT7E",
                        "A team of explorers travel through a wormhole in space." }
        };

        // Define theaters for each city
        String[][][] cityTheaters = {
                { { "Chennai", "PVR Cinemas", "Forum Mall, Vadapalani" },
                        { "Chennai", "INOX", "Express Avenue Mall" },
                        { "Chennai", "AGS Cinemas", "Villivakkam" },
                        { "Chennai", "Rohini Silver Screens", "Koyambedu" } },

                { { "Bangalore", "PVR Cinemas", "Orion Mall, Rajaji Nagar" },
                        { "Bangalore", "INOX", "Mantri Square Mall" },
                        { "Bangalore", "Cinepolis", "Royal Meenakshi Mall" },
                        { "Bangalore", "PVR", "Phoenix Marketcity" } },

                { { "Mumbai", "PVR", "Phoenix Palladium, Lower Parel" },
                        { "Mumbai", "INOX", "Nariman Point" },
                        { "Mumbai", "Carnival Cinemas", "Malad" },
                        { "Mumbai", "PVR ICON", "Andheri" } },

                { { "Delhi", "PVR Director's Cut", "Ambience Mall, Vasant Kunj" },
                        { "Delhi", "INOX Insignia", "Select City Walk, Saket" },
                        { "Delhi", "Cinepolis", "DLF Place, Saket" },
                        { "Delhi", "PVR", "Priya Complex" } },

                { { "Hyderabad", "PVR", "Inorbit Mall, Madhapur" },
                        { "Hyderabad", "AMB Cinemas", "Gachibowli" },
                        { "Hyderabad", "INOX", "GVK One Mall" },
                        { "Hyderabad", "Cinepolis", "Mantra Mall" } },

                { { "Pune", "Cinepolis", "Seasons Mall, Magarpatta" },
                        { "Pune", "INOX", "Bund Garden Road" },
                        { "Pune", "PVR", "Phoenix Marketcity, Viman Nagar" },
                        { "Pune", "Carnival Cinemas", "Amanora Mall" } }
        };

        int movieCount = 0;

        // Add each movie to ALL theaters in each city
        for (String[][] cityTheaterList : cityTheaters) {
            for (String[] movie : movieData) {
                // Add this movie to ALL theaters in this city
                for (String[] theater : cityTheaterList) {
                    Movie newMovie = new Movie(
                            movie[0], // title
                            movie[1], // genre
                            movie[2], // duration
                            movie[3], // rating
                            Double.parseDouble(movie[4]), // price
                            movie[5], // posterUrl
                            movie[6], // trailerUrl
                            movie[7], // description
                            theater[2], // location (address)
                            theater[0], // city
                            theater[1] // theaterName
                    );

                    movieDAO.addMovie(newMovie);
                    movieCount++;
                    System.out.println("Added: " + movie[0] + " in " + theater[0] + " at " + theater[1]);
                }
            }
        }

        System.out.println("\nDatabase reset complete! " + movieCount
                + " movies added (8 movies × 6 cities × 4 theaters = 192 records).");
        MongoDBConnection.close();
    }
}
