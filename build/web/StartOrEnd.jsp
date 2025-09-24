<%
   if (session == null || session.getAttribute("u1") == null || session.getAttribute("u2") == null) {
 response.sendRedirect("Sessionexpire.jsp");
 return;
   }
%>

<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Election Control</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #2980b9, #6dd5ed);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background: #fff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 8px 18px rgba(0,0,0,0.2);
            text-align: center;
            width: 400px;
            animation: fadeIn 1s ease-in-out;
        }

        .container h2 {
            margin-bottom: 25px;
            color: #2c3e50;
            font-size: 24px;
            font-weight: 600;
            letter-spacing: 1px;
        }

        form {
            margin: 15px 0;
        }

        input[type="submit"] {
            padding: 12px 25px;
            width: 80%;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, background 0.3s;
        }

        input[type="submit"]:hover {
            transform: scale(1.05);
        }

        /* Different button colors */
        form:nth-child(2) input {
            background: #27ae60;
            color: white;
        }
        form:nth-child(2) input:hover {
            background: #219150;
        }

        form:nth-child(3) input {
            background: #e74c3c;
            color: white;
        }
        form:nth-child(3) input:hover {
            background: #c0392b;
        }

        form:nth-child(4) input {
            background: #f39c12;
            color: white;
        }
        form:nth-child(4) input:hover {
            background: #d68910;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(-20px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Please Select Your Option</h2>

        <form action="Start" method="post">
            <input type="submit" value="Start Election">
        </form> 
        
        <form action="End" method="post">
            <input type="submit" value="End Election">
        </form>
        
        <form action="Result" method="post">
            <input type="submit" value="Declare Result">
        </form>
    </div>
</body>
</html>
