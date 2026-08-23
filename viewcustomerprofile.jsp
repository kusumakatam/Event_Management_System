<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>User Profile</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    
    .profile-container {
        background: white;
        padding: 20px;
        width: 350px;
        box-shadow: 0px 0px 10px rgba(212,167,98,1);
        border-radius: 10px;
        text-align: center;
    }
    
    .title {
        font-size: 24px;
        font-weight: bold;
        margin-bottom: 15px;
    }

    .profile-pic {
        display: flex;
        justify-content: center;
        align-items: center;
        margin-bottom: 15px;
    }

    .profile-pic img {
        width: 100px;
        height: 100px;
        border-radius: 50%;
        border: 2px solid #ccc;
    }

    .details-table {
        width: 100%;
        border-collapse: collapse;
        text-align: left;
    }

    .details-table th, .details-table td {
        padding: 10px;
        border-bottom: 1px solid #ddd;
    }

    .details-table th {
        font-weight: bold;
        text-align: left;
    }

    .back-btn {
        display: inline-block;
        margin-top: 15px;
        padding: 10px 15px;
        background:rgba(212,167,98,1);
        color: white;
        text-decoration: none;
        border-radius: 5px;
    }

    .back-btn:hover {
        background: silver;
    }
</style>
</head>
<body>

<%
    // Get username from session
    String username = (String) session.getAttribute("username");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");
        PreparedStatement pst = conn.prepareStatement("SELECT * FROM register WHERE email = ?");
        pst.setString(1, username);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
%>
<div class="profile-container">
    <h2 class="title">Profile</h2>

    <div class="profile-pic">
        <img src="<%= "img/" + rs.getString("profile") %>" alt="Profile Picture">
    </div>

    <table class="details-table">
        <tr><th>First Name:</th><td><%= rs.getString("firstname") %></td></tr>
        <tr><th>Last Name:</th><td><%= rs.getString("lastname") %></td></tr>
        <tr><th>Email:</th><td><%= rs.getString("email") %></td></tr>
        <tr><th>Password:</th><td><%= rs.getString("password") %></td></tr>
        <tr><th>DOB:</th><td><%= rs.getString("dob") %></td></tr>
        <tr><th>Mobile:</th><td><%= rs.getString("mobile") %></td></tr>
        <tr><th>Location:</th><td><%= rs.getString("loc") %></td></tr>
        <tr><th>Pincode:</th><td><%= rs.getString("pincode") %></td></tr>
    </table>
  <a href="profileupdate.jsp" class="back-btn">Edit</a>

    <a href="customerdashboard.jsp" class="back-btn">Back</a>
</div>
<%
        } else {
            out.println("<div class='profile-container'><h2 class='title'>User Not Found</h2><a href='customerdashboard.jsp' class='back-btn'>Back</a></div>");
        }
        rs.close();
        pst.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

</body>
</html>
