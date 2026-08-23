<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>User Profile</title>
<style>
.profile {
  width: 50%;
  margin: 50px auto;
  border: 2px solid #ccc;
  padding: 20px;
  text-align: center;
}
h1{
text-align:center;
}

</style>
</head>
<body>
<center>
<h1>profile</h1>

<%
   
    String username = (String) session.getAttribute("username");

 

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");
        PreparedStatement pst = conn.prepareStatement("SELECT * FROM admin WHERE email = ?");
        pst.setString(1, username);
        ResultSet rs = pst.executeQuery();

        if (rs.next()) {
            String profile = rs.getString("profile"); // Get image filename
%>

                                    
                                        <img src="<%= "img/" + rs.getString("profile") %>" alt="Profile Picture" width="100px" height="100px" >
                                   
                                
<%
        } else {
            out.println("User not found.");
        }
        rs.close();
        pst.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<a href="admindashboard.jsp">back</a>
</center>
</body>
</html>