
<%
    

       if (session == null || session.getAttribute("u1") == null|| session.getAttribute("u2") == null)
        {
           response.sendRedirect("Sessionexpire.jsp");
            return;
        }
              

%>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delete Voter</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.2);
            width: 350px;
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
        }

        h2 {
            margin-bottom: 20px;
            color: #333;
        }

        input[type="text"] {
            width: 90%;
            padding: 12px;
            margin: 15px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            transition: 0.3s;
        }

        input[type="text"]:focus {
            border-color: #2193b0;
            outline: none;
            box-shadow: 0px 0px 6px rgba(33, 147, 176, 0.5);
        }

        .B {
            width: 100%;
            padding: 12px;
            background: #2193b0;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .B:hover {
            background: #176d82;
            transform: scale(1.05);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Delete Candidates</h2>
        <form action="DeleteCandidate" method="post">
            <input type="text" name="u1" placeholder="Enter Candidates ID" required>
            <input type="submit" class="B" value="Delete">
        </form>
    </div>

</body>
</html>
