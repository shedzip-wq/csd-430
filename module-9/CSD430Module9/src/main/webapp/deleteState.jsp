<%@ page import="java.sql.*" %>

<%--
Name: Sheridan Dela Cruz
Course: CSD430
Module: 9.2
Date: December 11, 2026
Assignment: CRUD-DELETE & JavaBeans

Description:
This JSP page displays all records currently stored in the sheridanstatesdata table. 
It also provides a dropdown list containing all State IDs that may be selected for deletion.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete State Record</title>
</head>

<body>

<!-- Page Title -->

<h1>Delete State Record</h1>

<!-- Page Description -->

<p>
Select a State ID from the dropdown list below.
The selected record will be deleted from the
database when submitted.
</p>

<%

    // Load database records for display.

    try {

        // Load MySQL JDBC Driver.

        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to the CSD430 database.

        Connection conn =
            DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/CSD430",
                "student1",
                "pass");

        // Retrieve all records.

        Statement stmt =
            conn.createStatement();

        ResultSet rs =
            stmt.executeQuery(
                "SELECT * FROM sheridanstatesdata");

%>

<!-- Display All Records -->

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

%>

    </tbody>

</table>

<br>

<!-- Record Selection Form -->

<form action="deleteResult.jsp" method="post">

    <label for="stateId">
        Select State ID to Delete:
    </label>

    <select name="stateId" id="stateId">

<%

        // Retrieve all available State IDs.

        rs.close();

        rs = stmt.executeQuery(
            "SELECT state_id FROM sheridanstatesdata");

        while(rs.next()) {

%>

        <option value="<%= rs.getInt("state_id") %>">

            <%= rs.getInt("state_id") %>

        </option>

<%

        }

        // Close database resources.

        rs.close();
        stmt.close();
        conn.close();

%>

    </select>

    <br><br>

    <input type="submit"
           value="Delete Record">

</form>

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

</body>
</html>