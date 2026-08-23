import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/Createevent")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class Createevent extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Retrieve form parameters
           
            String eventname = request.getParameter("name");
            String eventlocation = request.getParameter("location");
            String organizername = request.getParameter("oname");
            long mobile = Long.parseLong(request.getParameter("contact"));
            int capacity = Integer.parseInt(request.getParameter("capacity"));
            int applicationfee = Integer.parseInt(request.getParameter("fee"));

            // Handle file upload
            Part filePart = request.getPart("image"); // **This requires @MultipartConfig**
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("") + File.separator + "img";

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir(); // Create "img" folder if not exists

            String filePath = uploadPath + File.separator + fileName;
            filePart.write(filePath); // Save file

            // Database connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/event", "root", "root");

            // Insert event into database
            String sql = "INSERT INTO createevent (eventname, eventlocation, organizername, mobile, capacity, applicationfee, image) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = conn.prepareStatement(sql);

            pst.setString(1, eventname);
            pst.setString(2, eventlocation);
            pst.setString(3, organizername);
            pst.setLong(4, mobile);
            pst.setInt(5, capacity);
            pst.setInt(6, applicationfee);
            pst.setString(7, "img/" + fileName); // Save relative path
 // Save relative path

            int i = pst.executeUpdate();
            conn.close();

            // Redirect with success message
            if (i == 1) {
                response.sendRedirect("Manageevent.jsp?success=Event Created Successfully");
            } else {
                response.sendRedirect("createevent.html?error=Event Creation Failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("createevent.html?error=Database Error");
        }
    }
}
