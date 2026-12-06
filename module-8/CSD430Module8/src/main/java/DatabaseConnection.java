import java.sql.Connection;
import java.sql.DriverManager;

/**
 * Name: Sheridan Dela Cruz
 * Course: CSD430
 * Module: 7.2
 * Date: November 27, 2026
 *
 * Description:This class establishes a connection to the CSD430 MySQL database.
 */
public class DatabaseConnection {

    public static void main(String[] args) {

        try {

            // Load MySQL JDBC Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to the CSD430 database
            Connection con =
                DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/CSD430",
                    "student1",
                    "pass"
                );

            System.out.println("Connected Successfully!");

            // Close connection
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }
    }
}