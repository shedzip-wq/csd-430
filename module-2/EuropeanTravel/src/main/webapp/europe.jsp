<%--
Sheridan Dela Cruz
October 31, 2026
CSD 430, Module 2.2
Description: This project displays data about European destinations I have enjoyed visiting. 
Data is read from an external text file and displayed in an HTML table.
--%>
 
<%@ page import="java.io.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>European Destinations I Have Enjoyed Visiting</title>

    <!-- External CSS file -->
    <link rel="stylesheet" href="style.css">
</head>

<body>

    <h1>European Destinations I Have Enjoyed Visiting</h1>

    <h2>Overall Data Description</h2>

    <p>
        This dataset contains information about European destinations that
        I have personally enjoyed visiting. The data includes the destination
        name, the country where the destination is located, and a famous
        landmark associated with each location.
    </p>

    <h2>Field Descriptions</h2>

<ul>
    <li>Destination - Name of the city visited</li>
    <li>Country - Country where the destination is located</li>
    <li>Landmark - Famous attraction in the city</li>
</ul>

<h2>Travel Destination Data</h2>

<table>

    <tr>
        <th>Destination</th>
        <th>Country</th>
        <th>Landmark</th>
    </tr>

<%
    // Locate the travel data file
	String filePath = application.getRealPath("europe.txt");

   // Open the file for reading
	BufferedReader br =
        new BufferedReader(
            new FileReader(filePath));

    String line;

    // read each record from the file
	while ((line = br.readLine()) != null)
    {
        String[] data = line.split(",");
%>

    <tr>
        <td><%= data[0] %></td>
        <td><%= data[1] %></td>
        <td><%= data[2] %></td>
    </tr>

<%
    }

    br.close();
%>

</table>

</body>
</html>