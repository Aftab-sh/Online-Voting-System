<%@page import="java.sql.*"%>
<html>
<head>
    <title>Candidate Details</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #55efc4, #00cec9);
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
        white-space: nowrap;
    }

    th {
        background: #00b894;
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
        background: #00b894;
        color: white;
        padding: 10px 18px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 15px;
        margin-top: 12px;
    }

    .btn:hover {
        background: #00997a;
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
    .form-section {
    margin-top: 20px;
    padding: 20px;
    border-radius: 12px;
    background: #f1f2f6;
    text-align: center;   /* center align */
}

.form-section h3 {
    margin-bottom: 15px;
    color: #2d3436;
}

.radio-group {
    display: flex;
    justify-content: center;
    gap: 25px;
    margin: 15px 0;
}

/* Modern Radio Button */
.radio-container {
    position: relative;
    padding-left: 30px;
    cursor: pointer;
    font-size: 16px;
    user-select: none;
    color: #2d3436;
    font-weight: bold;
}

.radio-container input {
    position: absolute;
    opacity: 0;
    cursor: pointer;
}

.checkmark {
    position: absolute;
    left: 0;
    top: 2px;
    height: 18px;
    width: 18px;
    background-color: #ddd;
    border-radius: 50%;
    transition: 0.3s;
}

.radio-container input:checked ~ .checkmark {
    background-color: #0984e3;
}

.checkmark:after {
    content: "";
    position: absolute;
    display: none;
}

.radio-container input:checked ~ .checkmark:after {
    display: block;
}

.radio-container .checkmark:after {
    top: 5px;
    left: 5px;
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: white;
}

/* Button */
.btn {
    background: #0984e3;
    color: white;
    padding: 10px 22px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 16px;
    margin-top: 15px;
    transition: 0.3s;
}

.btn:hover {
    background: #0652dd;
}

</style>
</head>
<body>

    <div class="container">
        <h2>Candidate Details</h2>

        <%
            String s1=request.getParameter("NAME");
            String s2=request.getParameter("PARTYNAME");
             String s3=request.getParameter("PASSWORD");

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con=DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false","root","root");
                Statement st=con.createStatement();
                ResultSet rs=st.executeQuery("select * from candidateregis where NAME='"+s1+"' AND PARTYNAME='"+s2+"' AND PASSWORD='"+s3+"'");
                while(rs.next()) {
        %>

        <div class="card">
            <form action="UpdateCandidateApprovedorNot" name="form1" method="post">
                   

                <table>
                    <tr>
                        <th>Name</th>
                        <th>Party Name</th>
                        <th>Age</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Gender</th>
                        <th>Status</th>
                        <th>Candidate ID</th>
                         <th>Aadhar</th>

                    </tr>
                    <tr>
                        <td data-label="Name"><%=rs.getString(1)%></td>
                        <td data-label="Party Name"><%=rs.getString(2)%></td>
                        <td data-label="Age"><%=rs.getString(3)%></td>
                        <td data-label="Phone"><%=rs.getString(4)%></td>
                        <td data-label="Email"><%=rs.getString(5)%></td>
                        <td data-label="Gender"><%=rs.getString(6)%></td>
                        <td data-label="Status"><%=rs.getString(7)%></td>
                        <td data-label="ID"><%=rs.getString(8)%></td>
                         <td data-label="Aadhar"><%=rs.getString(11)%></td>
                    </tr>
                </table>

            <div class="form-section">
    <h3>Approval Status</h3>
    <input type="hidden" name="AADHAR" value="<%=rs.getString(11)%>">

    <label for="t1">Enter ID:</label>
    <input type="text" name="ID" id="t1" placeholder="Enter ID" onblur="ID()">
    <br><span id="s1"></span>

    <div class="radio-group">
        <label class="radio-container">
            <input type="radio" value="APPROVED" name="UPDATE">
            <span class="checkmark"></span>Approve
        </label>

        <label class="radio-container">
            <input type="radio" value="NOTAPPROVED" name="UPDATE">
            <span class="checkmark"></span>Not Approve 
        </label>
    </div>
    <span id="s2"></span>

    <br>
    <button type="button" class="btn" onclick="demo()">Submit</button>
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
            var y = /^CAN\d{6}$/; // Candidate ID format: CAN + 6 digits
            if (y.test(x)) {
                document.getElementById('s1').innerHTML = "";
                return true;
            } else {
                document.getElementById('s1').innerHTML = "Invalid ID format (Ex: CAN123456)";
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
