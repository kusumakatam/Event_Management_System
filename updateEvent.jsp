<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Event - Disco Style</title>

    <style>
        /* Google Fonts */
        @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&display=swap');

        /* Global Styles */
        body {
            font-family: 'Orbitron', sans-serif;
            background: linear-gradient(135deg, rgba(212, 167, 98, 1), white);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
            overflow: hidden;
            animation: discoBackground 5s infinite alternate;
        }

        /* Disco Background Animation */
        @keyframes discoBackground {
            0% { background: radial-gradient(circle, rgba(212, 167, 98, 1), white); }
            100% { background: radial-gradient(circle, white, rgba(212, 167, 98, 1)); }
        }

        /* Glowing Card Container */
        .container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(212, 167, 98, 0.8);
            padding: 30px;
            width: 400px;
            text-align: center;
            animation: glowPulse 2s infinite alternate;
            border: 2px solid rgba(212, 167, 98, 0.5);
        }

        /* Glow Effect Animation */
        @keyframes glowPulse {
            0% { box-shadow: 0 0 15px rgba(212, 167, 98, 0.5); }
            100% { box-shadow: 0 0 30px rgba(212, 167, 98, 1); }
        }

        h2 {
            color: white;
            font-size: 26px;
            margin-bottom: 20px;
            font-weight: 700;
            text-transform: uppercase;
            text-shadow: 0 0 10px rgba(212, 167, 98, 1);
        }

        /* Form Styles */
        .form-group {
            position: relative;
            margin-bottom: 20px;
            text-align: left;
        }

        .form-group label {
            font-size: 14px;
            color: white;
            font-weight: 600;
            margin-bottom: 5px;
            display: block;
            text-shadow: 0 0 5px rgba(212, 167, 98, 1);
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 2px solid rgba(212, 167, 98, 1);
            border-radius: 8px;
            font-size: 16px;
            color: black;
            background: rgba(255, 255, 255, 0.6);
            outline: none;
            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: white;
            background: rgba(212, 167, 98, 0.2);
        }

        /* Animated Submit Button */
        .submit-btn {
            width: 100%;
            padding: 12px;
            background: rgba(212, 167, 98, 1);
            color: black;
            border: none;
            border-radius: 8px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            text-shadow: 0 0 10px white;
            box-shadow: 0 0 10px rgba(212, 167, 98, 0.9);
        }

        .submit-btn:hover {
            background: white;
            color: rgba(212, 167, 98, 1);
            box-shadow: 0 0 15px white;
        }

        /* Floating Back Button */
        .back-btn {
            position: absolute;
            top: 20px;
            left: 20px;
            font-size: 16px;
            text-decoration: none;
            color: rgba(212, 167, 98, 1);
            font-weight: bold;
            padding: 10px 15px;
            border-radius: 5px;
            background: black;
            transition: 0.3s;
            text-shadow: 0 0 10px white;
        }

        .back-btn:hover {
            background: rgba(212, 167, 98, 1);
            color: white;
        }
    </style>
</head>
<body>

<a href="Manageevent.jsp" class="back-btn">⬅ Back</a>

<div class="container">
    <h2>Update Event</h2>

    <% 
        String eventIdParam = request.getParameter("eventid");
        int eventid = (eventIdParam != null && !eventIdParam.isEmpty()) ? Integer.parseInt(eventIdParam) : 0;

        Connection conn = null;
        PreparedStatement pst = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");

            if ("GET".equalsIgnoreCase(request.getMethod())) {
                pst = conn.prepareStatement("SELECT * FROM createevent WHERE eventid = ?");
                pst.setInt(1, eventid);
                rs = pst.executeQuery();

                if (rs.next()) {
                    String eventname = rs.getString("eventname");
                  
                    String eventlocation = rs.getString("eventlocation");
                    String organizername = rs.getString("organizername");
                    long mobile = rs.getLong("mobile");
                    int applicationfee = rs.getInt("applicationfee");
    %>

    <form action="updateEvent.jsp?eventid=<%= eventid %>" method="post">
        <div class="form-group">
            <label>Event Name</label>
            <input type="text" name="eventname" value="<%= eventname %>" required>
        </div>

      
        <div class="form-group">
            <label>Event Location</label>
            <input type="text" name="eventlocation" value="<%= eventlocation %>" required>
        </div>

        <div class="form-group">
            <label>Organizer Name</label>
            <input type="text" name="organizername" value="<%= organizername %>" required>
        </div>

        <div class="form-group">
            <label>Mobile</label>
            <input type="tel" name="mobile" value="<%= mobile %>" required>
        </div>

        <div class="form-group">
            <label>Application Fee</label>
            <input type="number" name="applicationfee" value="<%= applicationfee %>" required>
        </div>

        <input type="submit" class="submit-btn" value="Update Event">
    </form>

    <% 
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    %>
</div>

</body>
</html>
