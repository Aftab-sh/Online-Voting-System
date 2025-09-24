<!DOCTYPE html>
<html>
<head>
    <title> View Voter Detail</title>
     <link rel="stylesheet" href="Voterdetailcandidatedetail.css">
</head>


<body>
    <!-- Top Menu -->
    <div id="mymenu">
        <ul>
            <li>Voter Detail</li>
        </ul>
    </div>
      <%
        String s11=request.getParameter("s1");
       if(s11!=null){ 
      %>
            <div style="color:red; font-weight:bold; margin-top:60px;"><%=s11%></div>
   
            <%     }
%>
    <!-- Login Form -->
    <form action="VoterDetail" name="form1" class="login-box" method="post">
        <h2>Voter Detail</h2>
        <table>
            <tr>
                        <td>Enter Name</td>
                        <td>
                            <input type="text" name="u1" id="t1" placeholder="Enter Name" onblur="name()">
                            <br><font id="s1"></font>
                        </td>
                    </tr>
                    <tr>

                 <td>Enter Password</td>
                        <td>
                            <input type="text" name="u2" id="t2" placeholder="Enter Password" onblur="pass()">
                            <br><font id="s2"></font>
                        </td>
                    </tr>
                       
                    <tr>
                        <th colspan="2"><input type="button" class="B" onclick="demo()" value="Insert"></th>
                    </tr>
        </table>
       
    </form>



<script>
      function name() {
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

function pass() {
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
    if (name() && pass()) {
        document.forms["form1"].submit();
    }
}

    </script>
</body>
</html>
