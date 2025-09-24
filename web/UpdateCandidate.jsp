<%@page import="java.sql.*"%>

<%
    if (session == null || session.getAttribute("u1") == null || session.getAttribute("u2") == null) {
        response.sendRedirect("Sessionexpire.jsp");
        return;
    }

    String S1 = (String) session.getAttribute("u1");
    String S2 = (String) session.getAttribute("u2");
%>

<html>
<head>
    <script type="text/javascript">
        function cname() {
            var x = document.getElementById('t1').value.trim();
            var y = /^[A-Za-z ]{4,}$/;
            if (y.test(x)) {
                document.getElementById('s1').innerHTML = "";
                return true;
            } else {
                document.getElementById('s1').innerHTML = "Name must contain only letters (min 4 characters)";
                return false;
            }
        }

        function pname() {
            var x = document.getElementById('t2').value.trim();
            var y = /^[A-Za-z ]{4,}$/;
            if (y.test(x)) {
                document.getElementById('s2').innerHTML = "";
                return true;
            } else {
                document.getElementById('s2').innerHTML = "Party name must contain only letters (min 4 characters)";
                return false;
            }
        }

        function age() {
            var x = document.getElementById('t3').value.trim();
            if (!isNaN(x) && parseInt(x) >= 18) {
                document.getElementById('s3').innerHTML = "";
                return true;
            } else {
                document.getElementById('s3').innerHTML = "Age must be a number (18 or above)";
                return false;
            }
        }

        function phone() {
            var x = document.getElementById('t4').value.trim();
            var regex = /^[0-9]{10}$/;
            if (regex.test(x)) {
                document.getElementById('s5').innerHTML = "";
                return true;
            } else {
                document.getElementById('s5').innerHTML = "Phone must be 10 digits";
                return false;
            }
        }

        function email() {
            var x = document.getElementById('t5').value.trim();
            var y = /^\w{3,30}@gmail\.(\w{3}|\w{2}\.\w{2})$/;
            if (y.test(x)) {
                document.getElementById('s6').innerHTML = "";
                return true;
            } else {
                document.getElementById('s6').innerHTML = "Invalid Email format (must be Gmail)";
                return false;
            }
        }

        function password() {
            var x = document.getElementById('t6').value.trim();
            if (x.length >= 6) {
                document.getElementById('s7').innerHTML = "";
                return true;
            } else {
                document.getElementById('s7').innerHTML = "Password must be at least 6 characters";
                return false;
            }
        }

        function Aadhar() {
            var x = document.getElementById('t7').value.trim();
            var regex = /^[0-9]{12}$/;
            if (regex.test(x)) {
                document.getElementById('s8').innerHTML = "";
                return true;
            } else {
                document.getElementById('s8').innerHTML = "Aadhar must be 12 digits";
                return false;
            }
        }

        function demo() {
            for (var i = 1; i <= 14; i++) {
                var span = document.getElementById("s" + i);
                if (span) span.innerHTML = "";
            }

            if (cname() && pname() && age() && phone() && email() && password() && Aadhar()) {
                return true;
            }
            return false;
        }
    </script>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            margin: 0;
            padding: 0;
        }

        #mydata {
            margin: 40px auto;
            width: 60%;
            background-color: white;
            padding: 40px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            border-radius: 12px;
            animation: fadeIn 1s ease-in-out;
        }

        h2 { color: #2c3e50; }

        table { width: 100%; border-collapse: collapse; }

        td { padding: 12px; font-weight: bold; color: #333; }

        input[type="text"], input[type="number"], input[type="password"] {
            width: 95%; padding: 12px; border-radius: 6px;
            border: 1px solid #ccc; font-size: 14px; transition: 0.3s;
        }

        input[type="text"]:focus, input[type="number"]:focus, input[type="password"]:focus {
            border-color: #2980b9;
            box-shadow: 0 0 8px rgba(41, 128, 185, 0.5);
            outline: none;
        }

        .B {
            background: #2980b9; color: white;
            padding: 12px 30px; border: none;
            font-size: 16px; border-radius: 8px;
            cursor: pointer; transition: 0.3s;
        }

        .B:hover { background: #1c5980; transform: scale(1.05); }

        font[id^="s"] { color: red; font-size: 12px; font-weight: normal; }

        @media screen and (max-width: 768px) {
            #mydata { width: 90%; padding: 20px; }
            table, td { display: block; width: 100%; }
            td { margin-bottom: 15px; }
            input[type="text"], input[type="number"], input[type="password"] { width: 100%; }
            .B { width: 100%; }
        }
    </style>
</head>

<body>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root");
        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery("SELECT * FROM candidateregis WHERE ID='"+S2+"' AND NAME='"+S1+"'");

        if(rs.next()) {
%>

<div id="mydata">
    <center>
        <h2>Update Candidate Details</h2>
        <form action="UpdateCandidate" name="form1" method="post" onsubmit="return demo()">
            <table cellpadding="10">
                <tr>
                    <td>Candidate Name</td>
                    <td>
                        <input type="text" name="u1" id="t1" value="<%=rs.getString("NAME")%>" placeholder="Enter Candidate Name" onblur="cname()" required>
                        <br><span id="s1"></span>
                    </td>
                </tr>

                <tr>
                    <td>Party Name</td>
                    <td>
                        <input type="text" name="u2" id="t2" value="<%=rs.getString("PARTYNAME")%>" placeholder="Enter Party Name" onblur="pname()" required>
                        <br><span id="s2"></span>
                    </td>
                </tr>

                <tr>
                    <td>Age</td>
                    <td>
                        <input type="number" name="u3" id="t3" value="<%=rs.getString("AGE")%>" placeholder="Enter Age" onblur="age()" required>
                        <br><span id="s3"></span>
                    </td>
                </tr>

                <tr>
                    <td>Phone Number</td>
                    <td>
                        <input type="text" name="u4" id="t4" value="<%=rs.getString("PHONE")%>" placeholder="Enter Phone Number" onblur="phone()" required>
                        <br><span id="s5"></span>
                    </td>
                </tr>

                <tr>
                    <td>Email Address</td>
                    <td>
                        <input type="text" name="u5" id="t5" value="<%=rs.getString("EMAIL")%>" placeholder="Enter Email Address" onblur="email()" required>
                        <br><span id="s6"></span>
                    </td>
                </tr>

                <tr>
                    <td>Password</td>
                    <td>
                        <input type="password" name="u6" id="t6" value="<%=rs.getString("PASSWORD")%>" placeholder="Enter Password" onblur="password()" required>
                        <br><span id="s7"></span>
                    </td>
                </tr>

                <tr>
                    <td>Aadhar No.</td>
                    <td>
                        <input type="text" name="u7" id="t7" value="<%=rs.getString("AADHAR")%>" placeholder="Enter Aadhar" onblur="Aadhar()" required>
                        <br><span id="s8"></span>
                    </td>
                </tr>

                <input type="hidden" name="CandidateId" value="<%=rs.getString("ID")%>">

                <tr>
                    <th colspan="2"><input type="submit" class="B" value="Update"></th>
                </tr>
            </table>
        </form>
    </center>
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
