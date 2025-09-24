<%@page import="java.sql.*"%>
<%
  if (session == null || session.getAttribute("u2") == null) {
                response.sendRedirect("Sessionexpire.jsp");
                return;
            }

%>


<html>
<head>
    <title>Voter Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f0f4f8, #d9e2ec);
            margin: 0;
            padding: 0;
        }

        #mydata {
            max-width: 800px;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #2a5298;
        }

        h3 {
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        table, th, td {
            border: 1px solid #ccc;
        }

        th, td {
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #2a5298;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        input[type="submit"] {
            display: block;
            width: 200px;
            margin: 20px auto 0;
            padding: 12px;
            background-color: #2a5298;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #1e3c72;
            transform: scale(1.03);
        }

        input[type="radio"] {
            transform: scale(1.2);
            cursor: pointer;
        }

        @media (max-width: 600px) {
            #mydata { padding: 20px; }
            table, th, td { font-size: 14px; }
            input[type="submit"] { width: 100%; }
        }
    </style>
</head>

<body>
<div id="mydata">
    <center>
        <h2>Cast Your Vote</h2>

        <%
          

            String voterId = (String)session.getAttribute("u2");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
       Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root");
                Statement st = con.createStatement();

                // Check if voter already voted
                ResultSet rst = st.executeQuery("SELECT VOTE FROM voterregis WHERE VOTERID='" + voterId + "'");
                int voterVote = 0;
                if (rst.next()) 
                {
                    voterVote = rst.getInt("VOTE");
                }

                // Check election status
                ResultSet rst1 = st.executeQuery("SELECT StartOrNot FROM adminlogin LIMIT 1");
                int electionStatus = 0;
                if (rst1.next()) {
                    electionStatus = rst1.getInt("StartOrNot");
                }

                if (voterVote == 1) {
                    out.println("<h3 style='color:blue;'>You have already voted! Thank you for participating.</h3>");
                    return;
                } else if (electionStatus == 0) {
                    out.println("<h3 style='color:red;'>Voting is closed by admin. Please wait for results.</h3>");
                    return;
                } else {
        %>
                    <form action="VoterGiveVote" name="form1" method="post">
                        <table>
                            <tr>
                                <th>Select</th>
                                <th>Candidate Name</th>
                                <th>Party</th>
                            </tr>
                            <%
                                ResultSet rs = st.executeQuery("SELECT * FROM candidateregis WHERE STATUS='APPROVED'");
                                while(rs.next()) {
                            %>
                            <tr>
                                <td><input type="radio" name="candidate_id" value="<%=rs.getString("ID")%>" required></td>
                                <td><%=rs.getString("NAME")%></td>
                                <td><%=rs.getString("PARTYNAME")%></td>
                            </tr>
                            <%
                                }
                            %>
                        </table>
                        <input type="submit" value="Submit Vote" onclick="demo()">
                    </form>
        <%
                }
                con.close();
            } catch(Exception e) {
                out.println("<h3 style='color:red;'>" + e + "</h3>");
            }
        %>
    </center>
</div>

<script>
    function GiveVote() {
        var options = document.getElementsByName('candidate_id');
        for (var i = 0; i < options.length; i++) {
            if (options[i].checked) {
                return true;
            }
        }
        alert("Please select a candidate");
        return false;
    }

    function demo() {
        if (GiveVote()) {
            document.forms["form1"].submit();
        }
    }
</script>
</body>
</html>
