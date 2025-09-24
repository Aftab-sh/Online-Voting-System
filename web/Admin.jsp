<html>
<head>
    <title>Admin Login - Interview Management</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
          background: linear-gradient(135deg, #6dd5ed, #2193b0);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
        }

        /* Top Menu */
        #mymenu {
            width: 100%;
            background: linear-gradient(135deg, #2c3e50, #4ca1af);
            padding: 12px 0;
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
            position: absolute;
            top: 0;
            left: 0;
        }

        #mymenu ul {
            list-style: none;
            margin: 0;
            padding: 0;
            text-align: center;
        }

        #mymenu li {
            display: inline-block;
            font-size: 20px;
            font-weight: bold;
            color: #fff;
            letter-spacing: 1px;
        }

        .login-box {
            background: #ffffff;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            text-align: center;
            width: 360px;
            animation: fadeIn 1s ease-in-out;
            margin-top: 80px;
        }

        .login-box h2 {
            margin-bottom: 20px;
            color: #2c3e50;
            font-size: 24px;
        }

        table {
            width: 100%;
        }

        table td {
            padding: 10px;
            text-align: left;
            font-size: 14px;
            color: #2c3e50;
        }

        .login-box input[type="text"],
        .login-box input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            outline: none;
            transition: 0.3s;
        }

        .login-box input[type="text"]:focus,
        .login-box input[type="password"]:focus {
            border: 1px solid #2980b9;
            box-shadow: 0 0 5px #2980b9;
        }

        .B {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #2980b9, #3498db);
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .B:hover {
            background: linear-gradient(135deg, #16a085, #1abc9c);
            transform: scale(1.05);
        }

        font {
            font-size: 12px;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-20px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>
    <% String s11=request.getParameter("s1");
       if(s11!=null){ 
    %>
            <div style="color:red; font-weight:bold; margin-top:60px;"><%=s11%></div>
    <% } %>

    <!-- Top Menu -->
    <div id="mymenu">
        <ul>
            <li>Admin Login</li>
        </ul>
    </div>

    <!-- Login Form -->
    <form action="Admin" name="form1" class="login-box" method="post">
        <h2>Login</h2>
        <table>
            <tr>
                <td>Enter Name</td>
                <td>
                    <input type="text" name="u1" id="t1"  placeholder="Enter Name" onblur="Name()">
                    <br><font id="s1"></font>
                </td>
            </tr>
            <tr>
                <td>Enter Password</td>
                <td>
                    <input type="password" name="u2"  class="ro" id="t2" placeholder="Enter Password" onblur="Pass()">
                    <br><font id="s2"></font>
                </td>
            </tr>
            <tr>
                <th colspan="2"><input type="button" class="B" onclick="demo()" value="Login"></th>
            </tr>
        </table>
    </form>

    <script>
        function Name() {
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

        function Pass() {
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
            if (Name() && Pass()) {
                document.forms["form1"].submit();
            }
        }
    </script>
</body>
</html>
