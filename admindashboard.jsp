<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background-color: rgba(212,167,98,1);
            font-family: Arial, sans-serif;
        }

        /* HEADER */
        .header {
            width: 100%;
            height: 100px;
            background: white;
            color: black;
            padding: 10px 20px;
            position: fixed;
            top: 0px;
            left: 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
            z-index: 1000;
        }

        .header .welcome {
            font-size: 25px;
            font-weight: bold;
        }

        .username {
            color: rgba(212, 167, 98, 1);
            font-weight: bold;
        }

        .logout-btn {
            background: black;
            color: white;
            padding: 8px 20px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            font-size: 16px;
        }

        /* SIDEBAR */
        .sidebar {
            border-radius: 15px;
            width: 320px;
            background: white;
            height: 610px;
            position: fixed;
            top: 130px;
            left: 20px;
            padding-top: 30px;
            box-shadow: 2px 0 5px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        .menu {
            list-style: none;
            padding: 0;
        }

        .menu li {
            margin: 10px;
        }

        .menu a {
            text-decoration: none;
            color: white;
            padding: 12px;
            display: block;
            font-size: 16px;
            text-align: center;
            background-color: rgba(212, 167, 98, 1);
            border-radius: 5px;
            transition: 0.3s;
            font-weight: bold;
        }

        .menu a:hover {
            background: white;
            color: black;
        }

        /* MAIN CONTENT */
        .content {
            margin-left: 360px; /* Adjusted to align with sidebar */
            padding: 20px;
            margin-top: 120px;
            text-align: center;
        }

        /* CAROUSEL */
        .carousel-container {
            width: 100%;
            margin: auto;
        }

        .carousel img {
            height: 600px;
            object-fit: cover;
            border-radius: 10px;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }

            .content {
                margin-left: 0;
                margin-top: 20px;
            }
        }

        /* QUOTE SECTION */
        .quote-container {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            margin-top: 10px;
            background: rgba(255, 255, 255, 0.9);
            padding: 10px 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
        }

        .quote-section {
            font-size: 18px;
            font-weight: bold;
            color: black;
            text-align: center;
            max-width: 400px;
        }

        /* FIXED QUOTE BUTTON */
        .quote-btn {
            background: black;
            color: white;
            padding: 8px 20px;
            border: none;
            border-radius: 5px;
            text-decoration: none;
            font-size: 16px;
            cursor: pointer;
            flex-shrink: 0;
        }

        .quote-btn:hover {
            background: white;
            color: black;
        }

    </style>
</head>
<body>

<% 
    HttpSession session2 = request.getSession();
    String username = (String) session2.getAttribute("username");
    if (username == null) username = "Guest";
%>

<!-- HEADER -->
<div class="header">
    <span class="welcome">Welcome, <span class="username"><%= username %></span></span>
    <div class="quote-container">
        <div class="quote-section">
            <p id="quote-text">"The best way to predict the future is to create it." – Peter Drucker</p>
        </div>
        <button class="quote-btn" onclick="updateQuote()">Update Quote</button>
    </div>
    <a href="home.html" class="logout-btn">Logout</a>
</div>

<!-- SIDEBAR -->
<div class="sidebar">
    <h2>Admin Dashboard</h2>
    <ul class="menu">
        <li><a href="viewusers.jsp">View Users</a></li>
        <li><a href="createevent.html">Create Event</a></li>
        <li><a href="Manageevent.jsp">Manage Event</a></li>
        <li><a href="viewcustomerbookings.jsp">View Bookings</a></li>
        <li><a href="sendnotification.jsp">Send Notifications</a></li>
        <li><a href="email_form.html">Send Mail to Users</a></li>
        <li><a href="#">Transactions</a></li>
        <li><a href="viewquery.jsp">View Queries</a></li>
        <li><a href="viewfeedback.jsp">View Feedback</a></li>
    </ul>
</div>

<!-- MAIN CONTENT -->
<div class="content">
    <div class="carousel-container">
        <div id="eventCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="3000">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <img src="img/h3.jpg" class="d-block w-100" alt="Slide 1">
                </div>
                <div class="carousel-item">
                    <img src="img/h4.jpg" class="d-block w-100" alt="Slide 2">
                </div>
                <div class="carousel-item">
                    <img src="img/h5.jpg" class="d-block w-100" alt="Slide 3">
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Quotes Array
    const quotes = [
        "\"Events are about connections, emotions, and memories that last a lifetime.\" ",
        "\"Making your dream event a reality..\"",
        "\"Your event, our passion.\"",
        "\"Bringing people together, one perfect event at a time!\" ",
        "\"Good events inform, great events inspire.\"",
        "\"The magic of an event isn’t in the decorations, but in the moments created.\"",
        "\"Events may be temporary, but memories last a lifetime.\" ",
        "\"Great events are not just planned; they are designed for unforgettable experiences.\""
    ];

    function updateQuote() {
        const randomIndex = Math.floor(Math.random() * quotes.length);
        document.getElementById("quote-text").innerText = quotes[randomIndex];

        // Store the updated quote in local storage to show on the home page
        localStorage.setItem("homeQuote", quotes[randomIndex]);
    }
</script>
</body>
</html>
