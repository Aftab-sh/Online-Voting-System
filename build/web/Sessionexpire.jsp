<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Session Expired</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #ff6b6b, #ffcc70);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        margin: 0;
    }

    .error-box {
        background: #fff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0px 6px 18px rgba(0,0,0,0.25);
        text-align: center;
        max-width: 400px;
        width: 90%;   /* 🔥 ye add kiya responsive ke liye */
        animation: fadeIn 0.8s ease-in-out;
    }

    .error-box h2 {
        color: #d63031;
        margin-bottom: 15px;
        font-size: 22px;
    }

    .error-box p {
        color: #2d3436;
        margin-bottom: 20px;
        font-size: 16px;
    }

    .error-box a {
        display: inline-block;
        text-decoration: none;
        background: #0984e3;
        color: #fff;
        padding: 10px 18px;
        border-radius: 8px;
        transition: background 0.3s;
    }

    .error-box a:hover {
        background: #0652dd;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    /* 🔥 Mobile ke liye special rules */
    @media (max-width: 480px) {
        .error-box {
            padding: 20px;
        }
        .error-box h2 {
            font-size: 18px;
        }
        .error-box p {
            font-size: 14px;
        }
        .error-box a {
            display: block;
            width: 100%;
        }
    }
</style>

</head>
<body>
    <div class="error-box">
        <h2>Please login first </h2>
       
       
    </div>
</body>
</html>
