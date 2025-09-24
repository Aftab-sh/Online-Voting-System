<%@page import="java.sql.*"%>


<%
   if (session == null || session.getAttribute("u1") == null || session.getAttribute("u2") == null) {
       response.sendRedirect("Sessionexpire.jsp");
       return;
   }
%>
<html>
<head>
    <title>Admin Dashboard - Live Voting Status</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #283e51, #485563);
            color: #333;
        }

        .container {
            width: 80%;
            margin: 50px auto;
            text-align: center;
        }

        h2 {
            color: #fff;
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 2px;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.4);
        }

        table {
            border-collapse: collapse;
            width: 100%;
            background: #ffffff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            animation: fadeIn 1s ease-in-out;
        }

        th, td {
            padding: 15px;
            text-align: center;
            font-size: 16px;
        }

        th {
            background: linear-gradient(135deg, #007bff, #0056b3);
            color: white;
            font-size: 18px;
        }

        tr:nth-child(even) {
            background: #f2f6fc;
        }

        tr:hover {
            background: #e6f0ff;
            transform: scale(1.01);
            transition: 0.2s;
        }

        td {
            color: #2c3e50;
            font-weight: 500;
        }

  

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-15px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Live Voting Status</h2>
        <table>
            <tr>
                <th>Candidate Name</th>
                <th>Party</th>
                <th>Total Votes</th>
            </tr>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root");
                    Statement st = con.createStatement();

                    ResultSet rs = st.executeQuery("SELECT NAME, PARTYNAME, VOTES FROM candidateregis WHERE STATUS='APPROVED'");
              
                    while (rs.next())
                    {
                        String name = rs.getString("NAME");
                        String party = rs.getString("PARTYNAME");
                        int votes = rs.getInt("VOTES");
            %>
            <tr>
                <td><%=name%></td>
                <td><%=party%></td>
                <td><%=votes%></td>
            </tr>
            <%
                    }


                    con.close();
                } catch (Exception e) 

             {
                    out.println("<tr><td colspan='3'>Error: " + e + "</td></tr>");
                }
            %>
        </table>

    </div>
</body>
</html>
