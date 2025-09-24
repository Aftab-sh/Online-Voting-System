<%@page import="javax.servlet.*,java.sql.*"%>

<%
    if (session == null || session.getAttribute("u1") == null || session.getAttribute("u2") == null) {
        response.sendRedirect("Sessionexpire.jsp");
        return;
    }
%>

<html>
<head>
    <title>Candidate Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard {
            background: #ffffff;
            padding: 40px 50px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            text-align: center;
            width: 450px;
            animation: fadeIn 1s ease-in-out;
        }

        .dashboard h2 {
            margin: 15px 0;
            font-size: 26px;
            color: #2c3e50;
        }

        .votes-box {
            margin-top: 25px;
            background: linear-gradient(135deg, #16a085, #1abc9c);
            padding: 20px;
            border-radius: 15px;
            color: white;
            font-size: 22px;
            font-weight: bold;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
        }

        .btn-group {
            margin-top: 30px;
            display: flex;
            justify-content: center;
            gap: 20px;
        }

        .btn {
            display: inline-block;
            padding: 12px 25px;
            font-weight: bold;
            text-decoration: none;
            border-radius: 10px;
            transition: 0.3s;
            font-size: 15px;
        }

        .edit-btn {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
        }

        .edit-btn:hover {
            background: linear-gradient(135deg, #2980b9, #1f6391);
            transform: scale(1.05);
            box-shadow: 0 6px 20px rgba(52, 152, 219, 0.4);
        }

        .logout-btn {
            background: linear-gradient(135deg, #e74c3c, #c0392b);
            color: white;
        }

        .logout-btn:hover {
            background: linear-gradient(135deg, #c0392b, #a93226);
            transform: scale(1.05);
            box-shadow: 0 6px 20px rgba(231, 76, 60, 0.4);
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-20px);}
            to {opacity: 1; transform: translateY(0);}
        }

        @media screen and (max-width: 600px) {
            .dashboard {
                width: 90%;
                padding: 30px 20px;
            }

            .votes-box {
                font-size: 18px;
            }

            .btn-group {
                flex-direction: column;
                gap: 15px;
            }

            .btn {
                width: 100%;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <%
        String Name = (String) session.getAttribute("u1");  
        String Id = (String) session.getAttribute("u2");    
        int totalVotes = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root","root");
            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("SELECT VOTES FROM CandidateRegis WHERE ID='" + Id + "'");
            if (rs.next()) {
                totalVotes = rs.getInt("VOTES");
            }
            con.close();
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e + "</h3>");
        }
    %>

    <div class="dashboard">
        <h2>Welcome <%= Name %></h2>
        
        <div class="votes-box">
            Total Votes Received: <%= totalVotes %>
        </div>

        <div class="btn-group">
            <a href="UpdateCandidate.jsp" class="btn edit-btn">Edit Details</a>
            <a href="CandidateLogout" class="btn logout-btn">Logout</a>
        </div>
    </div>
</body>
</html>
