<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookings</title>
    <style>
        .event-image {
            width: 100%;
            max-height: 200px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 10px;
        }
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, rgba(212,167,98,0.8), rgba(255,255,255,0.8));
            margin: 0;
            padding: 0;
        }
        .header {
            background: rgba(212,167,98,1);
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            position: relative;
        }
        .back-button {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            text-decoration: none;
            color: white;
            font-weight: bold;
            font-size: 16px;
            transition: transform 0.3s ease-in-out;
        }
        .back-button:hover {
            transform: translateY(-50%) translateX(-5px);
        }
        .booking-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            padding: 20px;
        }
        .booking-box {
            background: white;
            border: 2px solid rgba(212,167,98,1);
            border-radius: 10px;
            padding: 20px;
            width: 300px;
            height: 450px;
            text-align: center;
            box-shadow: 2px 2px 10px rgba(0, 0, 0, 0.1);
        }
        .booking-detail {
            font-size: 16px;
            margin: 10px 0;
            font-weight: bold;
            color: rgba(212,167,98,1);
        }
        .status-link {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }
        .status-link:hover {
            text-decoration: underline;
        }
        button {
            background: rgba(212,167,98,1);
            border: none;
            padding: 10px;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="header">
        <a href='admindashboard.jsp' class="back-button">&larr; Back</a>
        Bookings
    </div>
    <div class="booking-container">
        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");
            PreparedStatement pst = conn.prepareStatement("SELECT * FROM bookevent");
            ResultSet rs = pst.executeQuery();
            
            while (rs.next()) {
                int bookingid = rs.getInt("bookingid");
                int eventid = rs.getInt("eventid");
                String eventdate = rs.getString("eventdate");
                String eventlocation = rs.getString("eventlocation");
                int NumberOfAttendees = rs.getInt("NumberOfAttendees");
                String email = rs.getString("email");
                String image = rs.getString("image");
                String status = rs.getString("status");
        %>
        <div class="booking-box">
            <div class="booking-detail">Booking ID: <%= bookingid %></div>
            <img src="<%= image %>" class="event-image" alt="Event Image">
            <div class="booking-detail">Event ID: <%= eventid %></div>
            <div class="booking-detail">Event Date: <%= eventdate %></div>
            <div class="booking-detail">Location: <%= eventlocation %></div>
            <div class="booking-detail">Attendees: <%= NumberOfAttendees %></div>
            <div class="booking-detail">Email: <%= email %></div>
            <div class="booking-detail">Status: <button><a href="action.jsp" class="status-link"><%= status %></a></button></div>
        </div>
        <%
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<p style='color: red; text-align: center;'>Database Error!</p>");
        }
        %>
    </div>
</body>
</html>
