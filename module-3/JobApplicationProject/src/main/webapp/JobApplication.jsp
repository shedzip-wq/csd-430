<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!--
    Sheridan Dela Cruz
    November 7, 2026
	Module 3.2
    Purpose: This JSP page collects applicant information for a job application. The form gathers personal and 
    employment-related information and submits it to JobApplicationResults.jsp for processing and display.
-->

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Job Application Form</title>
</head>

<body>

<h1>Job Application Form</h1>

<!-- Form Description -->
<p>
Please complete the application below. The information entered
will be reviewed for employment consideration and displayed on
the submission results page.
</p>

<form action="JobApplicationResults.jsp" method="post">

    <!-- Field 1: Applicant Full Name -->
    <label>Full Name:</label>
    <input type="text" name="fullname" required>
    <br><br>

    <!-- Field 2: Applicant Age -->
    <label>Age:</label>
    <input type="number" name="age" required>
    <br><br>

    <!-- Field 3: Applicant Email Address -->
    <label>Email Address:</label>
    <input type="email" name="email" required>
    <br><br>

    <!-- Field 4: Preferred Employment Type -->
    <label>Employment Type:</label>

    <input type="radio"
           name="employmentType"
           value="Full-Time"> Full-Time

    <input type="radio"
           name="employmentType"
           value="Part-Time"> Part-Time

    <br><br>

    <!-- Field 5: Years of Work Experience -->
    <label>Years of Experience:</label>

    <select name="experience">
        <option value="0-1">0-1 Years</option>
        <option value="2-5">2-5 Years</option>
        <option value="6-10">6-10 Years</option>
        <option value="10+">10+ Years</option>
    </select>

    <br><br>

    <!-- Field 6: Skills and Qualifications -->
    <label>Skills and Qualifications:</label><br>

    <textarea name="skills"
              rows="5"
              cols="40"></textarea>

    <br><br>

    <!-- Submit Button -->
    <input type="submit" value="Submit Application">

</form>

</body>
</html>