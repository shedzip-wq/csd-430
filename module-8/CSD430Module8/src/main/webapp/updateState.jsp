<%@ page import="java.sql.*" %>

<%--
Name: Sheridan Dela Cruz
Course: CSD430
Module: 8.2
Assignment: CRUD-UPDATE & JavaBeans

Description: This JSP page retrieves the selected state record
from the sheridanstatesdata table and displays the record fields. 
The primary key is shown in a non-editable format while the 
remaining fields may be modified by the user.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update State Record</title>
</head>

<body>

<!-- Page Title -->

<h1>Update State Record</h1>

<!-- Page Description -->

<p>
The selected record is displayed below. The State ID
cannot be changed. Update the remaining fields and
submit the form to save your changes.
</p>

<%

    // Retrieve selected state ID from updateSelect.jsp

    String stateId =
        request.getParameter("stateId");

    try {

        // Load MySQL JDBC Driver

        Class.forName("com.mysql.cj.jdbc.Driver");

        // Connect to the database

        Connection conn =
            DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/CSD430",
                "student1",
                "pass");

        // Retrieve selected record

        PreparedStatement ps =
            conn.prepareStatement(
                "SELECT * FROM sheridanstatesdata " +
                "WHERE state_id = ?");

        ps.setInt(
            1,
            Integer.parseInt(stateId));

        ResultSet rs =
            ps.executeQuery();

        if(rs.next()) {

%>

<!-- Update Form -->

<form action="updateResult.jsp" method="post">

    <!-- Display Key Field -->

    <p>
        <b>State ID:</b>
        <%= rs.getInt("state_id") %>
    </p>

    <!-- Hidden value used in UPDATE statement -->

    <input type="hidden"
           name="stateId"
           value="<%= rs.getInt("state_id") %>">

    State Name:

    <input type="text"
           name="stateName"
           value="<%= rs.getString("state_name") %>"
           required>

    <br><br>

    Capital:

    <input type="text"
           name="capital"
           value="<%= rs.getString("capital") %>"
           required>

    <br><br>

    Abbreviation:

    <input type="text"
           name="abbreviation"
           value="<%= rs.getString("abbreviation") %>"
           required>

    <br><br>

    Population:

    <input type="number"
           name="population"
           value="<%= rs.getLong("population") %>"
           required>

    <br><br>

    Region:

    <input type="text"
           name="region"
           value="<%= rs.getString("region") %>"
           required>

    <br><br>

    <input type="submit"
           value="Update Record">

</form>

<%

        }

        // Close database resources

        rs.close();
        ps.close();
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

</body>
</html>