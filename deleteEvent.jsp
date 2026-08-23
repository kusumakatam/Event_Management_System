<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deleted Events</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: rgba(212, 167, 98, 1);
            margin: 0;
            padding: 0;
        }
        .container {
            width: 50%;
            margin: 50px auto;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.2);
            text-align: center;
        }
        h2 {
            color: rgba(212, 167, 98, 1);
        }
        p {
            font-size: 16px;
            color: rgba(212, 167, 98, 1);
        }
        a {
            color: rgba(212, 167, 98, 1);
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Deleted Events</h2>

    <table border="1" width="100%" cellspacing="0" cellpadding="10">
        <tr>
            <th>Event ID</th>
            <th>Event Name</th>
        </tr>
        <%
            String eventid = request.getParameter("eventid");
            try {
                // Establish DB connection
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");

                // Soft delete event by updating status instead of deleting
                PreparedStatement pstDelete = conn.prepareStatement("UPDATE createevent SET is_deleted = 1 WHERE eventid = ?");
                pstDelete.setInt(1, Integer.parseInt(eventid));
                int rowsAffected = pstDelete.executeUpdate();
                
                if (rowsAffected > 0) {
                    out.println("<p style='color: green;'>Event deleted successfully!</p>");
                  
                    	out.println("<script>");
            			out.println("alert('event deleted Successfully');");
            			
            			out.println("</script>");
                    
                }
                
                // Retrieve all deleted events
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM createevent WHERE is_deleted = 1");
                while (rs.next()) {
                    out.println("<tr>");
                    out.println("<td>" + rs.getInt("eventid") + "</td>");
                    out.println("<td>" + rs.getString("eventname") + "</td>");
                    out.println("</tr>");
                }
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<p style='color: red;'>Database error!</p>");
            }
        %>
    </table>
    <br>
    <a href='Manageevent.jsp'>Go back to event list</a>
</div>

</body>
</html>
