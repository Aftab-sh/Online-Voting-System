<%@page import="java.sql.*"%>

<%
    

       if (session == null || session.getAttribute("u1") == null|| session.getAttribute("u2") == null)
        {
           response.sendRedirect("Sessionexpire.jsp");
            return;
        }
              

%>



<html>
<head>
    <title>All Candidate Requests</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #74b9ff, #a29bfe);
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            color: #fff;
            margin: 20px 0;
        }

        .container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
            padding: 20px;
            max-width: 1200px;
            margin: auto;
        }

        .card {
            border-radius: 12px;
            padding: 20px;
            background: #ffffff;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.2);
            transition: transform 0.2s;
        }

        .card:hover {
            transform: scale(1.03);
        }

        .row {
            display: flex;
            justify-content: space-between;
            margin: 8px 0;
            font-size: 16px;
            color: #2c3e50;
            flex-wrap: wrap;
        }

        .label {
            font-weight: bold;
            margin-right: 10px;
        }

        input[type="submit"] {
            margin-top: 12px;
            padding: 10px;
            background: #0984e3;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
            width: 100%;
            font-size: 15px;
        }

        input[type="submit"]:hover {
            background: #0652dd;
        }

        @media (max-width: 600px) {
            .row {
                flex-direction: column;
                align-items: flex-start;
                margin: 6px 0;
            }

            .label {
                margin-bottom: 3px;
            }

            .card {
                padding: 15px;
            }

            input[type="submit"] {
                font-size: 14px;
                padding: 8px;
            }
        }
    </style>
</head>
<body>

    <h2>Not Approved Candidates</h2>
    <div class="container">

        <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///electionmanagement?useSSL=false&allowPublicKeyRetrievel=true", "root", "root");
            Statement st = con.createStatement();
            ResultSet rs=st.executeQuery("select * from candidateregis WHERE STATUS='NOTAPPROVED'");
          
            while(rs.next())
            {
        %>
        
          <div class="card">
            <form action="ViewPerticularCandidateRegis.jsp" method="post">
                 

                <div class="row">
                    <span class="label">Name:</span>
                    <span><%=rs.getString("NAME")%></span>
                </div>
                <div class="row">
                    <span class="label">Party:</span>
                    <span><%=rs.getString("PARTYNAME")%></span>
                </div>

                <!-- Hidden inputs -->
                <input type="hidden" name="NAME" value="<%=rs.getString("NAME")%>">
                <input type="hidden" name="PARTYNAME" value="<%=rs.getString("PARTYNAME")%>">
                 <input type="hidden" name="PASSWORD" value="<%=rs.getString("PASSWORD")%>">

                <input type="submit" value="View">
            </form>
        </div>


        <%
            }


            con.close();
        } catch(Exception e) {
            out.println(e);
        }
        %>

    </div>
</body>
</html>
