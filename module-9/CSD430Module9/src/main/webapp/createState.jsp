<%@ page import="java.sql.*" %>

<%--
Name: Sheridan Dela Cruz
Course: CSD430
Module: 8.2
Assignment: CRUD-CREATE & JavaBeans
Date: December 4, 2026

Description:
This JSP page allows users to add a new state recordto the sheridanstatesdata table in the CSD430 database.
The user enters state information into the form and submits the data. The page then inserts the record
into the database and displays all records currently stored in the table.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>State Database Maintenance</title>
</head>

<body>

<!-- Page Title -->

<h1>State Database Maintenance</h1>

<!-- Overall Application Description -->

<p>
This application allows users to add a new state record,
including the state name, capital city, abbreviation,
population, and region. All records stored in the
sheridanstatesdata table are displayed below.
</p>

<%

    // Retrieve state name entered by the user.
    // If a value exists, a new state record will be added.

    String stateName = request.getParameter("stateName");

    if(stateName != null && !stateName.trim().equals("")) {

        try {

            // Load MySQL JDBC Driver

            Class.forName("com.mysql.cj.jdbc.Driver");

            // Create connection to CSD430 database

            Connection conn =
                DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/CSD430",
                    "student1",
                    "pass");

            // SQL statement used to insert a new record

            String sql =
                "INSERT INTO sheridanstatesdata " +
                "(state_name, capital, abbreviation, population, region) " +
                "VALUES (?, ?, ?, ?, ?)";

            // Create PreparedStatement

            PreparedStatement ps =
                conn.prepareStatement(sql);

            // Assign user entered values to SQL parameters

            ps.setString(1,
                request.getParameter("stateName"));

            ps.setString(2,
                request.getParameter("capital"));

            ps.setString(3,
                request.getParameter("abbreviation"));

            ps.setLong(4,
                Long.parseLong(
                    request.getParameter("population")));

            ps.setString(5,
                request.getParameter("region"));

            // Execute INSERT statement

            ps.executeUpdate();

            // Close database resources

            ps.close();
            conn.close();

%>

<!-- Success Message -->

<p>
<b>New state record added successfully.</b>
</p>

<%

        } catch(Exception e) {

%>

<!-- Display Insert Error -->

<p>
Error: <%= e.getMessage() %>
</p>

<%

        }
    }
%>

<!-- Form for entering a new state record -->

<h2>Add New State</h2>

<form method="post">

    State Name:
    <input type="text"
           name="stateName"
           required>

    <br><br>

    Capital:
    <input type="text"
           name="capital"
           required>

    <br><br>

    Abbreviation:
    <input type="text"
           name="abbreviation"
           required>

    <br><br>

    Population:
    <input type="number"
           name="population"
           required>

    <br><br>

    Region:
    <input type="text"
           name="region"
           required>

    <br><br>

    <input type="submit"
           value="Add State">

</form>

<hr>

<!-- Section Heading -->

<h2>All State Records</h2>

<%

    // Retrieve all records currently stored
    // in the sheridanstatesdata table.

    try {

        // Load MySQL JDBC Driver

        Class.forName("com.mysql.cj.jdbc.Driver");

        // Create database connection

        Connection conn =
            DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/CSD430",
                "student1",
                "pass");

        // Create Statement object

        Statement stmt =
            conn.createStatement();

        // Execute query to retrieve all records

        ResultSet rs =
            stmt.executeQuery(
                "SELECT * FROM sheridanstatesdata");

%>

<!-- Display all records in table format -->

<table border="1">

    <!-- Table Headers -->

    <thead>

        <tr>

            <th>State ID</th>
            <th>State Name</th>
            <th>Capital</th>
            <th>Abbreviation</th>
            <th>Population</th>
            <th>Region</th>

        </tr>

    </thead>

    <tbody>

<%

        // Loop through each record
        // returned by the query.

        while(rs.next()) {

%>

        <tr>

            <td>
                <%= rs.getInt("state_id") %>
            </td>

            <td>
                <%= rs.getString("state_name") %>
            </td>

            <td>
                <%= rs.getString("capital") %>
            </td>

            <td>
                <%= rs.getString("abbreviation") %>
            </td>

            <td>
                <%= rs.getLong("population") %>
            </td>

            <td>
                <%= rs.getString("region") %>
            </td>

        </tr>

<%

        }

        // Close ResultSet, Statement,
        // and Connection objects.

        rs.close();
        stmt.close();
        conn.close();

    } catch(Exception e) {

%>

<!-- Display Query Error -->

<p>
Error: <%= e.getMessage() %>
</p>

<%

    }
%>

    </tbody>

</table>

</body>
</html>