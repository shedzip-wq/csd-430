<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    /*
     * Sheridan Dela Cruz
     * November 7, 2026
	 * Module 3.2
     * Purpose: Retrieve data submitted from JobApplication.jsp.
     * Each variable stores a value entered by the user.
     */

    String fullname = request.getParameter("fullname");
    String age = request.getParameter("age");
    String email = request.getParameter("email");
    String employmentType = request.getParameter("employmentType");
    String experience = request.getParameter("experience");
    String skills = request.getParameter("skills");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Job Application Results</title>

<style>

    /* Table Formatting */

    table{
        width:70%;
        border-collapse:collapse;
    }

    th, td{
        border:1px solid black;
        padding:10px;
    }

    th{
        background-color:#d3d3d3;
    }

</style>

</head>

<body>

<h1>Job Application Submission Results</h1>

<!-- Overall Data Description -->

<p>
This report displays the information entered by the applicant.
The data was submitted from the Job Application Form and is
presented in a structured table format for review purposes.
</p>

<h2>Applicant Information Record</h2>

<table>

<tr>
    <th>Field Description</th>
    <th>Applicant Data</th>
</tr>

<tr>
    <td>Applicant Full Name</td>
    <td><%= fullname %></td>
</tr>

<tr>
    <td>Applicant Age</td>
    <td><%= age %></td>
</tr>

<tr>
    <td>Email Address</td>
    <td><%= email %></td>
</tr>

<tr>
    <td>Employment Preference</td>
    <td><%= employmentType %></td>
</tr>

<tr>
    <td>Years of Experience</td>
    <td><%= experience %></td>
</tr>

<tr>
    <td>Skills and Qualifications</td>
    <td><%= skills %></td>
</tr>

</table>

<br>

<!-- Record Description -->

<h3>Record Description</h3>

<p>
This record contains applicant information collected during
the employment application process. The information includes
identification details, contact information, work preferences,
experience level, and relevant skills provided by the applicant.
</p>

<!-- Field Descriptions -->

<h3>Field Descriptions</h3>

<ul>
    <li><strong>Full Name:</strong> Applicant's legal name.</li>

    <li><strong>Age:</strong> Applicant's current age.</li>

    <li><strong>Email Address:</strong> Primary contact email.</li>

    <li><strong>Employment Type:</strong> Full-time or part-time employment preference.</li>

    <li><strong>Years of Experience:</strong> Amount of prior work experience.</li>

    <li><strong>Skills and Qualifications:</strong> Relevant knowledge, skills, certifications, and abilities.</li>
</ul>

</body>
</html>