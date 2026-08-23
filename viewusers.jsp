<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Users</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: white;
            margin: 0;
            padding: 0;
        }

        .header {
            width: 100%;
            height: 80px;
            background: rgba(212, 167, 98, 1);
            color: white;
            padding: 10px 20px;
            position: fixed;
            top: 0;
            left: 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
            z-index: 1000;
        }

        .header h2 {
            margin: 0;
            position: absolute;
            left: 50%;
            transform: translateX(-50%);
            font-size: 24px;
            font-weight: bold;
        }

        .back-link {
            background: black;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .back-link:hover {
            background-color: rgba(212, 167, 98, 1);
            color: white;
            text-decoration: none;
        }

        .container {
            width: 90%;
            margin: 0 auto;
            padding-top: 100px;
        }

        table {
            width: 100%;
            margin: 30px auto;
            border-collapse: separate;
            border-spacing: 0;
            border: 3px solid rgba(212, 167, 98, 1);
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            background: white;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid rgba(212, 167, 98, 1);
        }

        th {
            background: rgba(212, 167, 98, 1);
            color: white;
            font-weight: bold;
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:nth-child(even) {
            background: #f9f9f9;
        }

        tr:nth-child(odd) {
            background: #ffffff;
        }

        tr:hover {
            background: #f0f8ff;
        }

        img {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            object-fit: cover;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

        img:hover {
            transform: scale(1.1);
        }

        .status-link {
            display: inline-block;
            padding: 8px 15px;
            background: rgba(212, 167, 98, 1);
            color: white;
            border-radius: 5px;
            text-decoration: none;
        }

        .status-link:hover {
            background: #d49a57;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="header">
    <a href='admindashboard.jsp' class="back-link">Back</a>
    <h2>View Users</h2>
</div>

<div class="container">
    <table>
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>DOB</th>
            <th>Mobile</th>
            <th>Gender</th>
            <th>Location</th>
            <th>Pincode</th>
            <th>Profile</th>
            <th>Status</th>
        </tr>
        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");
            PreparedStatement pst = conn.prepareStatement("SELECT * FROM register");
            ResultSet rs = pst.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt("id");
                String firstname = rs.getString("firstname");
                String lastname = rs.getString("lastname");
                String email = rs.getString("email");
                String DOB = rs.getString("DOB");
                Long mobile = rs.getLong("mobile");
                String gender = rs.getString("gender");
                String Loc = rs.getString("Loc");
                String Pincode = rs.getString("Pincode");
                String profile = rs.getString("profile");
                String status = rs.getString("status");
        %>
        <tr>
            <td><%= id %></td>
            <td><%= firstname %></td>
            <td><%= lastname %></td>
            <td><%= email %></td>
            <td><%= DOB %></td>
            <td><%= mobile %></td>
            <td><%= gender %></td>
            <td><%= Loc %></td>
            <td><%= Pincode %></td>
            <td><img src="img/<%= profile %>" alt="Profile Picture"></td>
            <td><a href="status.html" class="status-link"><%= status %></a></td>
        </tr>
        <%
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<tr><td colspan='12' style='color: red;'>Database Error!</td></tr>");
        }
        %>
    </table>
</div>

</body>
</html>
