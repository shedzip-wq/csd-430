<%@ page import="java.sql.*" %>

<%--
Name: Sheridan Dela Cruz
Course: CSD430
Module: 8.2
Assignment: CRUD-UPDATE & JavaBeans

Description:This JSP page displays a dropdown list containing all State ID values 
from the sheridanstatesdata table. The user selects a record to update and submits 
the selected key value to the updateState.jsp page.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Select State Record to Update</title>
</head>

<body>

<!-- Page Title -->

<h1>Select State Record to Update</h1>

<!-- Page Description -->

<p>
Select the State ID of the record you would like to update.
After selecting a record, click the Update Record button
to view and modify the record data.
</p>

<%

    // Declare database objects.

    Connection conn = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {

        // Load MySQL JDBC Driver.

        Class.forName("com.mysql.cj.jdbc.Driver");

        // Create connection to the CSD430 database.

        conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/CSD430",
                "student1",
                "pass");

        // Create Statement object.

        stmt = conn.createStatement();

        // Retrieve all State ID values from the table.

        rs = stmt.executeQuery(
                "SELECT state_id FROM sheridanstatesdata");

%>

<!-- State Selection Form -->

<form action="updateState.jsp" method="post">

    <label for="stateId">
        State ID:
    </label>

    <select name="stateId" id="stateId">

<%

        // Loop through each State ID and add
        // it as an option in the dropdown list.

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
           value="Update Record">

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

</body>
</html>