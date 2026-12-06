<%@ page import="java.sql.*" %>

<%--
Name: Sheridan Dela Cruz
Course: CSD430
Module: 8.2
Assignment: CRUD-UPDATE & JavaBeans

Description: This JSP page updates the selected state record in the 
sheridanstatesdata table. After the update is completed, the updated 
record is displayed in table format with field headers.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Updated State Record</title>
</head>

<body>

<!-- Page Title -->

<h1>Updated State Record</h1>

<!-- Page Description -->

<p>
The selected state record has been updated.
The updated information is displayed below.
</p>

<%

    try {

        // Load JDBC Driver

        Class.forName("com.mysql.cj.jdbc.Driver");

        // Create database connection

        Connection conn =
            DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/CSD430",
                "student1",
                "pass");

        // Retrieve values from updateState.jsp

        int stateId =
            Integer.parseInt(
                request.getParameter("stateId"));

        String stateName =
            request.getParameter("stateName");

        String capital =
            request.getParameter("capital");

        String abbreviation =
            request.getParameter("abbreviation");

        long population =
            Long.parseLong(
                request.getParameter("population"));

        String region =
            request.getParameter("region");

        // SQL UPDATE statement

        String updateSQL =
            "UPDATE sheridanstatesdata " +
            "SET state_name = ?, " +
            "capital = ?, " +
            "abbreviation = ?, " +
            "population = ?, " +
            "region = ? " +
            "WHERE state_id = ?";

        PreparedStatement ps =
            conn.prepareStatement(updateSQL);

        ps.setString(1, stateName);
        ps.setString(2, capital);
        ps.setString(3, abbreviation);
        ps.setLong(4, population);
        ps.setString(5, region);
        ps.setInt(6, stateId);

        // Execute UPDATE

        ps.executeUpdate();

        // Retrieve updated record

        PreparedStatement selectPS =
            conn.prepareStatement(
                "SELECT * FROM sheridanstatesdata " +
                "WHERE state_id = ?");

        selectPS.setInt(1, stateId);

        ResultSet rs =
            selectPS.executeQuery();

%>

<!-- Updated Record Display -->

<table border="1">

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

        while(rs.next()) {

%>

        <tr>

            <td><%= rs.getInt("state_id") %></td>

            <td><%= rs.getString("state_name") %></td>

            <td><%= rs.getString("capital") %></td>

            <td><%= rs.getString("abbreviation") %></td>

            <td><%= rs.getLong("population") %></td>

            <td><%= rs.getString("region") %></td>

        </tr>

<%

        }

        // Close database resources

        rs.close();
        selectPS.close();
        ps.close();
        conn.close();

%>

    </tbody>

</table>

<%

    } catch(Exception e) {

%>

<!-- Error Display -->

<p>
Error:
<%= e.getMessage() %>
</p>

<%

    }

%>

<br><br>

<a href="index.jsp">
Return to Main Menu
</a>

</body>
</html>