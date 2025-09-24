<%
   if (session == null || session.getAttribute("u1") == null || session.getAttribute("u2") == null) {
       response.sendRedirect("Sessionexpire.jsp");
       return;
   }
%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Election Management</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7fa;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Header */
        header {
            background: #2c3e50;
            color: white;
            padding: 15px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.2);
        }
        header h1 {
            margin: 0;
            font-size: 22px;
            letter-spacing: 1px;
        }
        header a.logout {
            background: #e74c3c;
            padding: 10px 18px;
            border-radius: 5px;
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s;
        }
        header a.logout:hover {
            background: #c0392b;
        }

        /* Layout wrapper */
        .wrapper {
            display: flex;
            flex: 1;
        }

        /* Sidebar */
        .sidebar {
            width: 250px;
            background: #34495e;
            color: white;
            display: flex;
            flex-direction: column;
            padding: 20px 10px;
        }
        .sidebar h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 20px;
            border-bottom: 1px solid rgba(255,255,255,0.2);
            padding-bottom: 10px;
        }
        .menu-group {
            margin-bottom: 25px;
        }
        .menu-group h3 {
            font-size: 15px;
            margin: 10px 0;
            padding-left: 10px;
            color: #1abc9c;
            text-transform: uppercase;
        }
        .sidebar a {
            display: block;
            padding: 12px 15px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s;
            margin: 4px 0;
        }
        .sidebar a:hover {
            background: #1abc9c;
        }

  
        .card {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        
        .welcome-banner {
    width: 100%;
    padding: 18px 0;
    background: linear-gradient(135deg, #2980b9, #6dd5ed);
    color: white;
    text-align: center;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    box-shadow: 0 4px 6px rgba(0,0,0,0.2);
    animation: fadeInDown 1s ease-in-out;
}

.welcome-banner h2 {
    margin: 0;
    font-size: 26px;
    font-weight: 600;
    letter-spacing: 1px;
}

.welcome-banner span {
    color: #f1c40f;   /* golden yellow highlight */
    font-weight: bold;
}

       

    </style>
</head>
<body>
<%
   String Name = (String) session.getAttribute("u1");  
%>

<div class="welcome-banner">
   <h2> Welcome <span><%=Name %></span></h2>
</div>


    <!-- Header -->
    <header>
        <h1>Online Voting System</h1>
        <a href="Logout" class="logout">Logout</a>
    </header>

    <!-- Wrapper for sidebar + main -->
    <div class="wrapper">

        <!-- Sidebar -->
        <div class="sidebar">
            <h2>Admin Panel</h2>

            <div class="menu-group">
                <h3>Dashboard</h3>
         
                <a href="LiveVote.jsp">Voting Status</a>
                <a href="StartOrEnd.jsp">Manage Election</a>
            </div>

            <div class="menu-group">
                <h3>Voters</h3>
                <a href="ALLVoterRequest.jsp">Requests</a>
                <a href="ApprovedVoter.jsp">Approved Voters</a>
                <a href="NotApprovedVoters.jsp">Not Approved Voters</a>
                 <a href="VotersVoted.jsp">Voters have Voted</a>
                <a href="VotersNotVoted.jsp">Voters have Not Voted</a>
               
                <a href="ShowAllVoters.jsp">View All Voters</a>
                <a href="DeleteVoter.jsp">Delete</a>
            </div>

            <div class="menu-group">
                <h3>Candidates</h3>
                <a href="ALLCandidateRequest.jsp">Requests</a>
                <a href="ApprovedCandidate.jsp">Approved Candidates</a>
           <a href="NotApprovedCandidates.jsp">Not Approved Candidates</a>

                <a href="ShowAllCandidates.jsp">View All Candidates</a>
                <a href="DeleteCandidate.jsp">Delete</a>
            </div>
        </div>

   

    </div>

</body>
</html>
