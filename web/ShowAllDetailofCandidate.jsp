<%@page import="java.sql.*"%>
<html>
<head>
    <title>Candidate Detail</title>
    <style>
        body {
            margin: 0;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding: 30px;
        }

        .card {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
            padding: 25px;
            max-width: 500px;
            width: 100%;
            animation: fadeIn 0.8s ease-in-out;
        }

        .card h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .info {
            margin-bottom: 12px;
            padding: 10px;
            border-bottom: 1px solid #eee;
        }

        .info:last-child {
            border-bottom: none;
        }

        .label {
            font-weight: bold;
            color: #2a5298;
            display: block;
            margin-bottom: 3px;
        }

        .value {
            color: #333;
            font-size: 15px;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-15px);}
            to {opacity: 1; transform: translateY(0);}
        }

        /* Responsive */
        @media (max-width: 600px) {
            .card {
                padding: 20px;
                max-width: 95%;
            }
        }
    </style>
</head>
<body>
    

    <%
        HttpSession session1 = request.getSession(false);
        String s1 = (String)session1.getAttribute("u1");
        String s2 = (String)session1.getAttribute("u2");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root","root" );
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("select * from candidateregis where NAME='" + s1 + "' AND PASSWORD ='" + s2 + "'");

            if(rs.next()) {
    %>
    <div class="card">
        <h2>Candidate Details</h2>
        <div class="info"><span class="label">Name:</span> <span class="value"><%=rs.getString(1)%></span></div>
        <div class="info"><span class="label">Party Name:</span> <span class="value"><%=rs.getString(2)%></span></div>
        <div class="info"><span class="label">Age:</span> <span class="value"><%=rs.getString(3)%></span></div>
        <div class="info"><span class="label">Phone:</span> <span class="value"><%=rs.getString(4)%></span></div>
        <div class="info"><span class="label">Email:</span> <span class="value"><%=rs.getString(5)%></span></div>
        <div class="info"><span class="label">Gender:</span> <span class="value"><%=rs.getString(6)%></span></div>
        <div class="info"><span class="label">Status:</span> <span class="value"><%=rs.getString(7)%></span></div>
        <div class="info"><span class="label">Candidate ID:</span> <span class="value"><%=rs.getString(8)%></span></div>
    </div>
    <%
            }

            con.close();
        } catch(Exception e) {
            out.println(e);
        }
    %>
</body>
</html>
