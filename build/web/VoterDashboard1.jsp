

<%
       if (session == null || session.getAttribute("u1") == null || session.getAttribute("u2") == null)
        {
              response.sendRedirect("Sessionexpire.jsp");
            return;
        }
       


%>


<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Voter Dashboard</title>
    <style>
        /* General body styling */
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7fa;
        }

        /* Header */
        header {
            background-color: #2c3e50;
            color: white;
            padding: 25px 20px;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.2);
        }
        header h1 {
            margin: 0;
            font-size: 28px;
            letter-spacing: 1px;
        }

        /* Navigation bar */
        nav {
            background-color: #34495e;
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }

        nav a {
            color: white;
            text-align: center;
            padding: 14px 20px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease-in-out;
            border-radius: 5px;
            margin: 5px;
        }

        nav a:hover {
            background-color: #1abc9c;
            color: white;
            transform: scale(1.05);
        }

        nav a.logout {
            background-color: #e74c3c;
            margin-left: 10px;
        }

        nav a.logout:hover {
            background-color: #c0392b;
            color: white;
        }

        /* Responsive nav for small screens */
        @media (max-width: 768px) {
            nav {
                flex-direction: column;
            }
            nav a {
                width: 90%;
                margin: 5px auto;
            }
        }

        /* Optional: main content area styling */
        main {
            padding: 30px;
            max-width: 1200px;
            margin: auto;
        }

    </style>
</head>
<body>
<%
   String voterName = (String) session.getAttribute("u1");  
%>

<center>
   <h2>Welcome <%= voterName %></h2>
</center>

  
    <header>
 
    </header>

    <nav>
        <a href="VoterGiveVot.jsp">Give Vote</a>
        <a href="UploadResult.jsp">View Result</a>
        <a href="UpdateVoter.jsp">edit your profile</a>
           <a href="VoterLogout" class="logout">Logout</a>
    </nav>

  
</body>
</html>
