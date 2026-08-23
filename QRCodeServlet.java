import java.awt.image.BufferedImage;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.imageio.ImageIO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.WriterException;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.QRCodeWriter;

@WebServlet("/generateQR")
public class QRCodeServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
        	HttpSession httpSession=	request.getSession();
            
            String upiID = "9247413126@ybl"; 
            String name = "Event";
            String amount = "5000.00"; 
            String transactionNote = "Payment for Service";
             HttpSession https=  request.getSession();
             String email=(String)   https.getAttribute("email");
             httpSession.setAttribute("upiID",upiID); 
             httpSession.setAttribute("amount",amount);    	


            String upiURL = "upi://pay?pa=" + upiID + "&pn=" + name + "&am=" + amount + "&cu=INR&tn=" + transactionNote;

            qrCodeWriter qrCodeWriter = new QRCodeWriter();
            BitMatrix bitMatrix = qrCodeWriter.encode(upiURL, BarcodeFormat.QR_CODE, 300, 300);
            BufferedImage qrImage = MatrixToImageWriter.toBufferedImage(bitMatrix);

            response.setContentType("image/png");
            ImageIO.write(qrImage, "PNG", response.getOutputStream());
            
            
           
        } catch (WriterException e) {
            e.printStackTrace();
    
		}
    }
}
