<%@ page import="java.sql.*" %>

<%--
Name: Sheridan Dela Cruz
Course: CSD430
Module: 9.2 
Date: December 11, 2026
Assignment: CRUD-DELETE & JavaBeans

Description:
This JSP page deletes the selected state record from the sheridanstatesdata table. 
After deletion, all remaining records are displayed in table format.
A dropdown containing all remaining State IDs allows the user to continue deleting 
records if desired.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete State Record Results</title>
</head>

<body>

<!-- Page Title -->

<h1>Delete State Record Results</h1>

<!-- Page Description -->

<p>
The selected record has been deleted. The remaining
records are displayed below.
</p>

<%

    try {

        // Load MySQL JDBC Driver.

        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to the CSD430 database.

        Connection conn =
            DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/CSD430",
                "student1",
                "pass");

        // Retrieve selected State ID.

        String selectedId =
            request.getParameter("stateId");

        // Delete selected record if a value exists.

        if(selectedId != null &&
           !selectedId.trim().equals("")) {

            PreparedStatement deletePS =
                conn.prepareStatement(
                    "DELETE FROM sheridanstatesdata " +
                    "WHERE state_id = ?");

            deletePS.setInt(
                1,
                Integer.parseInt(selectedId));

            deletePS.executeUpdate();

            deletePS.close();
        }

        // Retrieve remaining records.

        Statement stmt =
            conn.createStatement();

        ResultSet rs =
            stmt.executeQuery(
                "SELECT * FROM sheridanstatesdata");

%>

<!-- Display Remaining Records -->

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

        // Display remaining records.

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

<!-- Delete Another Record Form -->

<form action="deleteResult.jsp" method="post">

    <label for="stateId">
        Select Another State ID to Delete:
    </label>

    <select name="stateId" id="stateId">

<%

        // Reload State IDs still remaining.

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

%>

    </select>

    <br><br>

    <input type="submit"
           value="Delete Record">

</form>

<%

        // Close database resources.

        rs.close();
        stmt.close();
        conn.close();

    } catch(Exception e) {

%>

<!-- Display Error Message -->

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