<!DOCTYPE html>
<html>
<head>
    <title>Generate UPI QR Code</title>
</head>
<body>
       <h3>Scan QR Code to Pay</h3>
    <img id="qrImage" src="generateQR" alt="QR Code will appear here">

    <script>
        document.querySelector("form").onsubmit = function(event) {
            event.preventDefault();
            const form = event.target;
            const params = new URLSearchParams(new FormData(form)).toString();
            document.getElementById("qrImage").src = "generateQR?" + params;
        };
    </script>
    
    <a href="paydone.jsp">PayMent Done</a>
    
</body>
</html>
