<%@page import="java.sql.*"%>
<html>
<head>
    <title>Election Result</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #283e51, #485563);
            color: #fff;
        }

        .container {
            width: 80%;
            margin: 40px auto;
            text-align: center;
        }

        h1 {
            color: #ffdf00;
            text-shadow: 2px 2px 10px rgba(0,0,0,0.6);
            margin-bottom: 20px;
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

        tr:nth-child(even) { background: #f2f6fc; }
        tr:hover { background: #e6f0ff; transform: scale(1.01); transition: 0.2s; }
        td { color: #2c3e50; font-weight: 500; }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-15px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            String winnerName = "";
            String winnerParty = "";
            int winnerVotes = 0;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(
                    "jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root");
                Statement st = con.createStatement();

                // Check if admin declared result
                ResultSet rs1 = st.executeQuery("SELECT result FROM adminlogin WHERE result=1");
                if(!rs1.next()) {
                    out.println("<h2 style='color:red;'>Result is not declared by admin</h2>");
                    return;
                }

                // Get winner with votes > 0
                ResultSet rs2 = st.executeQuery("SELECT NAME, PARTYNAME, votes " +"FROM candidateregis " +"WHERE STATUS='APPROVED' AND votes > 0 "+"ORDER BY VOTES DESC LIMIT 1");

                if(rs2.next()) {
                    winnerName = rs2.getString("NAME");
                    winnerParty = rs2.getString("PARTYNAME");
                    winnerVotes = rs2.getInt("VOTES");

                    out.println("<h1>The Winner is " + winnerName + " (" + winnerParty + ") with " + winnerVotes + " votes </h1>");
                } else {
                    out.println("<h1 style='color:orange;'>No winner yet, no votes have been cast</h1>");
                }
        %>

        <h2>All Candidates Voting Status</h2>
        <table>
            <tr>
                <th>Candidate Name</th>
                <th>Party</th>
                <th>Total Votes</th>
            </tr>
            <%
                ResultSet rs3 = st.executeQuery("SELECT NAME, PARTYNAME, votes FROM candidateregis WHERE STATUS='APPROVED' ORDER BY votes DESC");
                while (rs3.next()) {
            %>
            <tr>
                <td><%=rs3.getString("NAME")%></td>
                <td><%=rs3.getString("PARTYNAME")%></td>
                <td><%=rs3.getInt("votes")%></td>
            </tr>
            <%
                }
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='3'>Error: " + e + "</td></tr>");
            }
            %>
        </table>
    </div>
</body>
</html>
