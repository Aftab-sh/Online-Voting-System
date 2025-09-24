<%@page import="java.sql.*"%>
<html>
<head>
    <title>All Candidates</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            margin: 0;
            padding: 0;
        }

        #mydata {
            margin-top: 60px;
            background: #fff;
            padding: 30px;
            width: 90%;
            max-width: 1000px;
            margin-left: auto;
            margin-right: auto;
            border-radius: 12px;
            box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.2);
            animation: fadeIn 0.8s ease-in-out;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 14px;
            text-align: center;
            border: 1px solid #ddd;
            font-size: 16px;
        }

        th {
            background: #2193b0;
            color: white;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        tr:nth-child(even) {
            background: #f9f9f9;
        }

        tr:hover {
            background: #e6f7ff;
            transform: scale(1.01);
            transition: 0.3s ease;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-20px);}
            to {opacity: 1; transform: translateY(0);}
        }

        /* Responsive table */
        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr {
                display: block;
                width: 100%;
            }

            th {
                display: none;
            }

            td {
                text-align: left;
                padding-left: 50%;
                position: relative;
                border: none;
                border-bottom: 1px solid #ddd;
            }

            td::before {
                content: attr(data-label);
                position: absolute;
                left: 15px;
                font-weight: bold;
                color: #2193b0;
            }
        }
    </style>
</head>
<body>
    <div id="mydata">
        <h2>All  Candidates</h2>
        <center>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql:///electionmanagement?useSSL=false&allowPublicKeyRetrieval=true", "root", "root");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("select * from candidateregis");
        %>
        <table>
            <tr>
                <th>Name</th>
                <th>Party Name</th>
                <th>Candidate ID</th>
                <th>total Votes</th>
            </tr>
            <%
     
                  
                
                while(rs.next())
                {
            %>
            <tr>
                <td><%= rs.getString(1) %></td>
                <td><%= rs.getString(2) %></td>
                <td><%= rs.getString(8) %></td>
                <td><%= rs.getString(10) %></td>
            </tr>
            <%
                }

                con.close();
            }
catch(Exception e)
    {
                out.println(e);
            }
            %>
        </table>
        </center>
    </div>
</body>
</html>
