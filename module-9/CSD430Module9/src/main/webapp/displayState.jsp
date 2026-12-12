<%@ page import="java.sql.*" %>

<%--
    Author: Sheridan Dela Cruz
    Course: CSD430
    Module: 7.2
    Date: November 27, 2026

    Description: This JSP page receives the selected state ID from index.jsp, connects to the CSD430 database,
    retrieves the matching record from the sheridanstatesdata table, and displays the
    results in an HTML table.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>State Information</title>
</head>
<body>

<h1>Selected State Information</h1>

<%

    // Get selected state ID from the form
    String stateId = request.getParameter("stateId");

    try {

        // Load MySQL JDBC Driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to database
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/CSD430",
            "student1",
            "pass"
        );

        // Create SQL query
        String sql =
            "SELECT * FROM sheridanstatesdata WHERE state_id = ?";

        PreparedStatement ps =
            conn.prepareStatement(sql);

        ps.setInt(1, Integer.parseInt(stateId));

        ResultSet rs = ps.executeQuery();

%>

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

    rs.close();
    ps.close();
    conn.close();

    } catch(Exception e) {

%>

<p>Error:
<%= e.getMessage() %></p>

<%

    }

%>

    </tbody>

</table>

<br>

<a href="index.jsp">Return to State Selection</a>

</body>
</html>