<%--
Name: Sheridan Dela Cruz
Course: CSD430
Module: 8.2
Assignment: CRUD-UPDATE & JavaBeans

Description: This JSP page serves as the main navigation page
for the CSD430 CRUD Project. Users may select one of the available 
CRUD operations to manage records stored in the sheridanstatesdata 
table within the CSD430 database.
--%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>CSD430 CRUD Project</title>

</head>

<body>

<!-- Page Title -->

<h1>CSD430 CRUD Project</h1>

<!-- Application Description -->

<p>
This application demonstrates the CRUD
(Create, Read, Update, Delete) operations
using JSP, JDBC, JavaBeans, and MySQL.
Select one of the available options below
to work with the state records stored in
the sheridanstatesdata table.
</p>

<!-- CRUD Navigation Links -->

<ul>

    <li>

        <a href="displayState.jsp">

            READ State Records

        </a>

    </li>

    <li>

        <a href="createState.jsp">

            CREATE State Records

        </a>

    </li>

    <li>

        <a href="updateSelect.jsp">

            UPDATE State Records

        </a>

    </li>

</ul>

</body>
</html>