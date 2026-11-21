<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%--
    Author: Sheridan Dela Cruz
    Course: CSD430
    Module: 5.3 & 6.3
	Date: November 20, 2026
	
    Description: This JSP page allows the user to select a state from a drop-down list. The selected state ID will
    be submitted to another JSP page that retrieves the record from the MySQL database and displays it.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>States Database Lookup</title>
</head>
<body>

    <!-- Page Title -->
    <h1>States Database Lookup</h1>

    <!-- Instructions for User -->
    <p>Select a State ID from the drop-down list:</p>

    <!-- Form sends selected state ID to displayState.jsp -->
    <form action="displayState.jsp" method="post">

        <!-- Drop-down menu of unique key values -->
        <select name="stateId">

            <option value="1">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
            <option value="4">4</option>
            <option value="5">5</option>
            <option value="6">6</option>
            <option value="7">7</option>
            <option value="8">8</option>
            <option value="9">9</option>
            <option value="10">10</option>

        </select>

        <br><br>

        <!-- Submit Button -->
        <input type="submit" value="Display State">

    </form>

</body>
</html>