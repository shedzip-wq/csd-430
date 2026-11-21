import java.sql.Connection;
import java.sql.DriverManager;

/*
 * Author: Sheridan Dela Cruz
 * Course: CSD430
 * Module: 5.3 & 6.3
 * Date: November 20, 2026
 * 
 * Description:This class establishes a connection between the Java application and the MySQL database.
 */

public class DatabaseConnection {

    public static void main(String[] args) {

        try {

            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Create connection to CSD430 database
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/CSD430",
                "username",
                "your password"
            );

            // Display successful connection message
            System.out.println("Connected Successfully!");

            // Close database connection
            con.close();

        } catch (Exception e) {

            // Display any errors encountered
            e.printStackTrace();

        }

    }
}