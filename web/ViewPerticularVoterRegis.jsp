<%@page import="java.sql.*"%>
<html>
<head>
    <title>Voter Details</title>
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
        max-width: 1100px;
        margin: auto;
        padding: 15px;
    }

    .card {
        background: #fff;
        border-radius: 12px;
        padding: 20px;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.2);
        overflow-x: auto;
    }

    /* Table */
    table {
        border-collapse: collapse;
        width: 100%;
    }

    th, td {
        border: 1px solid #ddd;
        padding: 10px 14px;
        text-align: center;
        white-space: nowrap;  /* columns wrap na ho */
    }

    th {
        background: #0984e3;
        color: #fff;
    }

    tr:nth-child(even) {
        background: #f8f9fa;
    }

    /* Form */
    .form-section {
        margin-top: 20px;
        padding: 15px;
        border-radius: 8px;
        background: #f1f2f6;
    }

    .form-section label {
        display: block;
        margin-bottom: 6px;
        font-weight: bold;
    }

    input[type="text"] {
        padding: 10px;
        width: 100%;
        max-width: 350px;
        border: 1px solid #ccc;
        border-radius: 6px;
        margin-bottom: 10px;
    }

    input[type="radio"] {
        margin: 0 6px;
    }

    .btn {
        background: #0984e3;
        color: white;
        padding: 10px 18px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 15px;
        margin-top: 12px;
    }

    .btn:hover {
        background: #0652dd;
    }

    span {
        font-size: 13px;
        color: red;
    }

    /* Responsive design */
    @media (max-width: 992px) {
        .card {
            padding: 15px;
        }
        th, td {
            font-size: 14px;
            padding: 8px;
        }
    }

    @media (max-width: 768px) {
        table, thead, tbody, th, td, tr {
            display: block;
            width: 100%;
        }

        table tr {
            margin-bottom: 15px;
            border-bottom: 2px solid #ddd;
            padding: 10px;
        }

        table td, table th {
            text-align: left;
            display: flex;
            justify-content: space-between;
            padding: 8px;
            border: none;
        }

        table th {
            background: none;
            color: #333;
            font-weight: bold;
        }

        table td::before {
            content: attr(data-label);
            font-weight: bold;
            flex: 1;
        }

        table td span {
            flex: 2;
        }
    }
</style>

</head>
<body>
  

    <div class="container">
        <h2>Voter Details</h2>

        <%
            String s1=request.getParameter("NAME");
            String s2=request.getParameter("AADHARNO");
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false","root","root");
                Statement st=con.createStatement();
                ResultSet rs=st.executeQuery("select * from voterregis where NAME='"+s1+"' AND AADHARNO='"+s2+"'");
                while(rs.next()) {
        %>

        <div class="card">
            <form action="UpdateVoterApprovedorNot" name="form1" method="post">
                <table>
                    <tr>
                        <th>Name</th>
                        <th>Father Name</th>
                        <th>Mother Name</th>
                        <th> Date of Birth</th>
                       <th>Gender</th>
                        
                        <th>Address</th>
                        <th>State</th>
                        <th>District</th>
                        <th>Pincode</th>
                        <th>Mobile No.</th>
                        <th>Email ID</th>
                        <th>Aadhar No.</th>
                        <th>Age</th>
                        <th>Status</th>
                        <th>Voter ID</th>
                    </tr>
                    <tr>
                        <td><%=rs.getString(1)%></td>
                        <td><%=rs.getString(2)%></td>
                        <td><%=rs.getString(3)%></td>
                        <td><%=rs.getString(4)%></td>
                        <td><%=rs.getString(5)%></td>
                        <td><%=rs.getString(6)%></td>
                        <td><%=rs.getString(7)%></td>
                        <td><%=rs.getString(8)%></td>
                        <td><%=rs.getString(9)%></td>
                        <td><%=rs.getString(10)%></td>
                        <td><%=rs.getString(11)%></td>
                        <td><%=rs.getString(12)%></td>
                        <td><%=rs.getString(13)%></td>
                        <td><%=rs.getString(14)%></td>
                        <td><%=rs.getString(15)%></td>
                    </tr>
                </table>

                <div class="form-section">
                    <input type="hidden" name="AADHARNO" value="<%=rs.getString(12)%>">

                    <label>Voter ID:</label>
                    <input type="text" name="ID" id="t1" placeholder="Enter Voter ID" onblur="ID()">
                    <br><span id="s1"></span>
                    <br><br>

                    <label>Status:</label>
                    <input type="radio" value="APPROVED" name="UPDATE"> Approved
                    <input type="radio" value="NOTAPPROVED" name="UPDATE"> Not Approved
                    <br><span id="s2"></span>
                    <br>

                    <input type="button" class="btn" onclick="demo()" value="Insert">
                </div>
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

    <script>
        function APPROVEL() {
            var x = document.getElementsByName('UPDATE');
            for (var i = 0; i < x.length; i++) {
                if (x[i].checked) {
                    document.getElementById('s2').innerHTML = "";
                    return true;
                }
            }
            document.getElementById('s2').innerHTML = "Please select";
            return false;
        }

        function ID() {
            var x = document.getElementById('t1').value.trim();
            var y = /^VOT\d{10}$/;
            if (y.test(x)) {
                document.getElementById('s1').innerHTML = "";
                return true;
            } else {
                document.getElementById('s1').innerHTML = "Invalid ID format (Ex: VOT1234567890)";
                return false;
            }
        }

        function demo() {
            document.getElementById('s1').innerHTML = "";
            document.getElementById('s2').innerHTML = "";
            if (APPROVEL() && ID()) {
                document.forms["form1"].submit();
            }
        }
    </script>
</body>
</html>
