<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    int eventid = Integer.parseInt(request.getParameter("eventid"));

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");

        // Restore the event by setting is_deleted back to 0
        PreparedStatement pst = conn.prepareStatement("UPDATE createevent SET is_deleted = ? WHERE eventid = ?");
        pst.setInt(1, eventid);
        pst.executeUpdate();

        conn.close();
        response.sendRedirect("deleteEvent.jsp"); // Redirect back to deleted events page
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
