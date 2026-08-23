


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Events</title>

    <style>
        .header {
            background-color: rgba(212, 167, 98, 1);
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 30px;
            font-weight: bold;
            position: relative;
        }

        .back-btn {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            background: white;
            color: rgba(212, 167, 98, 1);
            padding: 10px 20px;
            text-decoration: none;
            font-size: 16px;
            border-radius: 5px;
            transition: transform 0.3s, background 0.3s;
        }

        .back-btn:hover {
            transform: scale(1.1);
            background: rgba(212, 167, 98, 1);
            color: white;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            color: rgba(212, 167, 98, 1);
            background: linear-gradient(45deg, rgba(212, 167, 98, 1), white, rgba(212, 167, 98, 1));
            background-size: 400% 400%;
            animation: discoBackground 5s infinite alternate;
        }

        .container {
            width: 90%;
            margin: 30px auto;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }

        .event-box {
            border: 3px solid rgba(212, 167, 98, 1);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 10px 20px rgba(212, 167, 98, 0.7);
            background-color: white;
            text-align: center;
            transition: transform 0.3s ease-in-out;
            animation: pulse 2s infinite;
        }

        .event-box h3 {
            margin: 0;
            color: black;
            font-size: 22px;
        }

        .event-detail {
            font-size: 16px;
            padding: 5px 0;
            color: black;
        }

        .event-image {
            width: 100%;
            max-height: 200px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 10px;
        }

        .action-btn {
            display: inline-block;
            margin-top: 10px;
            padding: 12px;
            text-decoration: none;
            font-size: 16px;
            font-weight: bold;
            border-radius: 10px;
            text-align: center;
            width: 100%;
            background: linear-gradient(45deg, rgba(212, 167, 98, 1), white);
            color: black;
            transition: transform 0.3s, background 0.3s;
        }

        .action-btn:hover {
            transform: scale(1.1);
            background: linear-gradient(45deg, white, rgba(212, 167, 98, 1));
        }
    </style>
</head>
<body>

<div class="header">
    <a href="admindashboard.jsp" class="back-btn">Back</a>
    Manage Events
</div>

<div class="container">
    <%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");
        PreparedStatement pst = conn.prepareStatement("SELECT * FROM createevent WHERE is_deleted = 0");
        ResultSet rs = pst.executeQuery();

        while (rs.next()) {
            int eventid = rs.getInt("eventid");
            String eventname = rs.getString("eventname");
            String eventlocation = rs.getString("eventlocation");
            String organizername = rs.getString("organizername");
            Long mobile = rs.getLong("mobile");
            String applicationfee = rs.getString("applicationfee");
            String image=rs.getString("image");
    %>
    <div class="event-box">
        <%-- Display the event image --%>
        <img src="<%= image %>" class="event-image" alt="Event Image">
        

        <h3><%= eventname %></h3>
        <div class="event-detail"><strong>Location:</strong> <%= eventlocation %></div>
        <div class="event-detail"><strong>Organizer:</strong> <%= organizername %></div>
        <div class="event-detail"><strong>Mobile:</strong> <%= mobile %></div>
        <div class="event-detail"><strong>Fee:</strong> <%= applicationfee %></div>
        <a href="updateEvent.jsp?eventid=<%= eventid %>" class="action-btn">Update</a>
        <a href="deleteEvent.jsp?eventid=<%= eventid %>" class="action-btn" onclick="return confirm('Are you sure you want to delete this event?');">Delete</a>
    </div>
    <%
        }
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<div style='color: red; text-align: center;'>Database Error!</div>");
    }
    %>
</div>

</body>
</html>
