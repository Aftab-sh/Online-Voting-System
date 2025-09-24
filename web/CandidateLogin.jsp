<!DOCTYPE html>
<html>
<head>
    <title>Candidate Login - Voting System</title>
    <link rel="stylesheet" href="votercandidatelogin.css">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            margin: 0;
            padding: 0;
        }

        #mymenu {
            background: #2c3e50;
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 22px;
            letter-spacing: 1px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
        }

        .login-box {
            margin: 40px auto;
            width: 420px;
            background-color: white;
            padding: 35px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.25);
            border-radius: 12px;
            text-align: center;
            animation: fadeIn 0.9s ease-in-out;
        }

        h2 {
            margin-bottom: 20px;
            color: #2c3e50;
        }

        table {
            width: 100%;
            margin-bottom: 20px;
        }

        td {
            padding: 10px;
            text-align: left;
            font-weight: 500;
            color: #333;
        }

        input[type="text"], input[type="password"] {
            width: 95%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
            transition: 0.3s;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #2980b9;
            box-shadow: 0 0 8px rgba(41, 128, 185, 0.4);
            outline: none;
        }

        .B {
            background: #2980b9;
            color: white;
            padding: 12px 25px;
            border: none;
            font-size: 15px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .B:hover {
            background: #1c5980;
            transform: scale(1.05);
        }

        /* Candidate detail link styled as button */
        .detail-link {
            display: inline-block;
            margin-top: 10px;
            text-decoration: none;
            background: #27ae60;
            color: white;
            padding: 12px 25px;
            border-radius: 8px;
            font-size: 15px;
            transition: 0.3s;
        }

        .detail-link:hover {
            background: #1e8449;
            transform: scale(1.05);
        }

        font {
            font-size: 12px;
            color: red;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-15px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>

<body>
    
    <%
        String s11=request.getParameter("s1");
       if(s11!=null){ %>
            <div style="color:red; font-weight:bold; margin-top:60px;"><%=s11%></div>
    <% } %>
  

    <!-- Top Menu -->
    <div id="mymenu">
        Candidate Login
    </div>

    <!-- Login Form -->
    <form action="CandidateLogin" name="form1" class="login-box" method="post">
        <h2>Login</h2>
        <table>
            <tr>
                <td>Enter Candidate Name</td>
                <td>
                    <input type="text" name="u1" id="t1" placeholder="Enter Name" onblur="candidatename()">
                    <br><font id="s1"></font>
                </td>
            </tr>
            <tr>
                <td>Enter ID</td>
                <td>
                    <input type="text" name="u2" id="t2" placeholder="Enter ID" onblur="partyname()">
                    <br><font id="s2"></font>
                </td>
            </tr>
            <tr>
                <th colspan="2" style="text-align:center">
                    <input type="button" class="B" value="Login" onclick="demo()">
                </th>
            </tr>
        </table>

        <!-- Stylish candidate detail button -->
        <a href="CandidateDetail.jsp" class="detail-link">View Candidate Details</a>
    </form>

    <script>
        function candidatename() {
            var x = document.getElementById('t1').value.trim();
            if (x != "") {
                document.getElementById('s1').innerHTML = "";
                return true;
            } else {
                document.getElementById('s1').innerHTML = "Field cannot be empty";
                document.getElementById('s1').style.color = "red";
                return false;
            }
        }

        function partyname() {
            var x = document.getElementById('t2').value.trim();
            if (x != "") {
                document.getElementById('s2').innerHTML = "";
                return true;
            } else {
                document.getElementById('s2').innerHTML = "Field cannot be empty";
                document.getElementById('s2').style.color = "red";
                return false;
            }
        }

        function demo() {
            if (candidatename() && partyname()) {
                document.forms["form1"].submit();
            }
        }
    </script>
</body>
</html>
