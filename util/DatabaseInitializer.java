package com.cinema.util;

import com.cinema.dao.MovieDAO;
import com.cinema.dao.UserDAO;
import com.cinema.model.Movie;
import com.cinema.model.User;

public class DatabaseInitializer {

    public static void initializeDatabase() {
        System.out.println("Initializing database with sample data...");

        // Create admin user
        createAdminUser();

        // Create sample movies
        createSampleMovies();

        System.out.println("Database initialization completed!");
    }

    private static void createAdminUser() {
        UserDAO userDAO = new UserDAO();

        // Check if admin already exists
        if (userDAO.getUserByUsername("admin") == null) {
            User admin = new User("admin", "admin@cinema.com", "admin123", "admin");
            userDAO.registerUser(admin);
            System.out.println("Admin user created: username=admin, password=admin123");
        }

        // Create sample regular users
        String[][] sampleUsers = {
                { "nithin", "nithin@cinema.com", "nithin123" },
                { "student", "student@cinema.com", "student123" },
                { "john", "john@cinema.com", "john123" },
                { "sarah", "sarah@cinema.com", "sarah123" },
                { "mike", "mike@cinema.com", "mike123" },
                { "emma", "emma@cinema.com", "emma123" }
        };

        for (String[] userData : sampleUsers) {
            if (userDAO.getUserByUsername(userData[0]) == null) {
                User user = new User(userData[0], userData[1], userData[2], "user");
                userDAO.registerUser(user);
                System.out.println("Sample user created: username=" + userData[0] + ", password=" + userData[2]);
            }
        }
    }

    private static void createSampleMovies() {
        MovieDAO movieDAO = new MovieDAO();

        // Check if movies already exist
        if (movieDAO.getMovieCount() > 0) {
            System.out.println("Movies already exist in database.");
            return;
        }

        Movie[] movies = {
                new Movie(
                        "Avatar: The Way of Water",
                        "Sci-Fi/Adventure",
                        "3h 12min",
                        "PG-13",
                        350.0,
                        "https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500",
                        "https://www.youtube.com/watch?v=d9MyW72ELq0",
                        "Jake Sully and Ney'tiri have formed a family and are doing everything to stay together.",
                        "Forum Mall, 2nd Floor",
                        "Chennai",
                        "PVR Cinemas"),
                new Movie(
                        "Spider-Man: Across the Spider-Verse",
                        "Animation/Action",
                        "2h 20min",
                        "PG",
                        300.0,
                        "https://images.unsplash.com/photo-1635805737707-575885ab0820?w=500",
                        "https://www.youtube.com/watch?v=cqGjhVJWtEg",
                        "Miles Morales catapults across the Multiverse, where he encounters a team of Spider-People.",
                        "MG Road, City Center",
                        "Bangalore",
                        "INOX Megaplex"),
                new Movie(
                        "The Super Mario Bros. Movie",
                        "Animation/Comedy",
                        "1h 32min",
                        "PG",
                        250.0,
                        "https://images.unsplash.com/photo-1585504198199-20277593b94f?w=500",
                        "https://www.youtube.com/watch?v=TnGl01FkMMo",
                        "A plumber named Mario travels through an underground labyrinth with his brother, Luigi.",
                        "Phoenix Mall, Whitefield",
                        "Bangalore",
                        "Cinepolis"),
                new Movie(
                        "Oppenheimer",
                        "Biography/Drama",
                        "3h 0min",
                        "R",
                        400.0,
                        "https://images.unsplash.com/photo-1594908900066-3f47337549d8?w=500",
                        "https://www.youtube.com/watch?v=uYPbbksJxIg",
                        "The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb.",
                        "Saket, Ambience Mall",
                        "Delhi",
                        "PVR Director's Cut"),
                new Movie(
                        "The Little Mermaid",
                        "Fantasy/Musical",
                        "2h 15min",
                        "PG",
                        280.0,
                        "https://images.unsplash.com/photo-1518676590629-3dcbd9c5a5c9?w=500",
                        "https://www.youtube.com/watch?v=kpGo2_d3oYE",
                        "A young mermaid makes a deal with a sea witch to trade her beautiful voice for human legs.",
                        "Marina Mall, Bandra West",
                        "Mumbai",
                        "Carnival Cinemas"),
                new Movie(
                        "John Wick: Chapter 4",
                        "Action/Thriller",
                        "2h 49min",
                        "R",
                        380.0,
                        "https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500&q=80",
                        "https://www.youtube.com/watch?v=qEVUtrk8_B4",
                        "John Wick uncovers a path to defeating The High Table.",
                        "Saket Select City Walk",
                        "Delhi",
                        "INOX Insignia"),
                new Movie(
                        "Fast X",
                        "Action/Crime",
                        "2h 21min",
                        "PG-13",
                        350.0,
                        "https://images.unsplash.com/photo-1568605117036-5fe5e7bab0b7?w=500",
                        "https://www.youtube.com/watch?v=32RAq6JzY-w",
                        "Dom Toretto and his family are targeted by the vengeful son of drug kingpin Hernan Reyes.",
                        "Orion Mall, Rajaji Nagar",
                        "Bangalore",
                        "PVR Cinemas"),
                new Movie(
                        "Guardians of the Galaxy Vol. 3",
                        "Action/Adventure",
                        "2h 30min",
                        "PG-13",
                        320.0,
                        "https://images.unsplash.com/photo-1598899134739-24c46f58b8c0?w=500",
                        "https://www.youtube.com/watch?v=u3V5KDHRQvk",
                        "Still reeling from the loss of Gamora, Peter Quill rallies his team to defend the universe.",
                        "Seasons Mall, Magarpatta",
                        "Pune",
                        "Cinepolis VIP"),
                // Additional movies for Chennai
                new Movie(
                        "Inception",
                        "Sci-Fi/Thriller",
                        "2h 28min",
                        "PG-13",
                        320.0,
                        "https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500",
                        "https://www.youtube.com/watch?v=YoHD9XEInc0",
                        "A thief who steals corporate secrets through dream-sharing technology.",
                        "Express Avenue Mall",
                        "Chennai",
                        "INOX"),
                // Additional movies for Mumbai
                new Movie(
                        "Dunkirk",
                        "War/Drama",
                        "1h 46min",
                        "PG-13",
                        360.0,
                        "https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500",
                        "https://www.youtube.com/watch?v=F-eMt3SrfFU",
                        "Allied soldiers from Belgium, the British Empire, and France are surrounded by the German Army.",
                        "Phoenix Palladium, Lower Parel",
                        "Mumbai",
                        "PVR"),
                // Additional movies for Hyderabad
                new Movie(
                        "Interstellar",
                        "Sci-Fi/Drama",
                        "2h 49min",
                        "PG-13",
                        380.0,
                        "https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500",
                        "https://www.youtube.com/watch?v=zSWdZVtXT7E",
                        "A team of explorers travel through a wormhole in space.",
                        "Inorbit Mall, Madhapur",
                        "Hyderabad",
                        "AMB Cinemas")
        };

        for (Movie movie : movies) {
            movieDAO.addMovie(movie);
            System.out.println("Added movie: " + movie.getTitle());
        }
    }

    public static void main(String[] args) {
        initializeDatabase();
        MongoDBConnection.close();
    }
}
