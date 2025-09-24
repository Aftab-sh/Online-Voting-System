<!DOCTYPE html>
<html>
<head>
    <title>Voter Login - Voting System</title>
    <link rel="stylesheet" href="votercandidatelogin.css">
    <style>
        /* View Detail Link ka Style */
        .view-detail-link {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background: linear-gradient(45deg, #3498db, #2ecc71);
            color: white;
            text-decoration: none;
            font-weight: bold;
            border-radius: 8px;
            transition: 0.3s;
            box-shadow: 0px 4px 8px rgba(0,0,0,0.2);
        }

        .view-detail-link:hover {
            background: linear-gradient(45deg, #2ecc71, #3498db);
            transform: scale(1.05);
            box-shadow: 0px 6px 12px rgba(0,0,0,0.3);
        }

        .view-detail-container {
            text-align: center;
            margin-top: 10px;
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
        <ul>
            <li>Voter Login</li>
        </ul>
    </div>

    <!-- Login Form -->
    <form action="VoterLogin" name="form1" class="login-box" method="post">
        <h2>Login</h2>
        <table>
            <tr>
                <td>Enter Name</td>
                <td>
                    <input type="text" name="u1" id="t1" placeholder="Enter Name" onblur="votername()">
                    <br><font id="s1"></font>
                </td>
            </tr>
            <tr>
                <td>Enter Voter ID</td>
                <td>
                    <input type="text" name="u2" id="t2" placeholder="Enter Voter ID" onblur="votervid()">
                    <br><font id="s2"></font>
                </td>
            </tr>
            <tr>
                <th colspan="2">
                    <input type="button" class="B" onclick="demo()" value="Login">
                </th>
            </tr>
        </table>

        <!-- Stylish View Detail Link -->
        <div class="view-detail-container">
            <a href="VoterDetail.jsp" class="view-detail-link"> View Detail</a>
        </div>
    </form>

    <script>
        function votername() {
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

        function votervid() {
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
            if (votername() && votervid()) {
                document.forms["form1"].submit();
            }
        }
    </script>
</body>
</html>
