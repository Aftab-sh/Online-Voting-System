<%@page import="java.sql.*"%>

<%
    if (session == null || session.getAttribute("u1") == null || session.getAttribute("u2") == null) {
        response.sendRedirect("Sessionexpire.jsp");
        return;
    }

    String votername = (String) session.getAttribute("u1");
    String voterId   = (String) session.getAttribute("u2");
%>

<html>
<head>
    <title>Update Voter Details</title>

    <script type="text/javascript">
        function vname() {
            var x = document.getElementById('t1').value.trim();
            if (x === "") { 
                document.getElementById('s1').innerHTML = "Name is required";
                return false; 
            }
            var y = /^[A-Za-z ]{4,}$/;
            if (y.test(x)) { document.getElementById('s1').innerHTML = ""; return true; }
            else { document.getElementById('s1').innerHTML = "Name must contain only letters (min 4)"; return false; }
        }

        function fname() {
            var x = document.getElementById('t2').value.trim();
            if (x === "") { document.getElementById('s2').innerHTML = "Father's name is required"; return false; }
            var y = /^[A-Za-z ]{4,}$/;
            if (y.test(x)) { document.getElementById('s2').innerHTML = ""; return true; }
            else { document.getElementById('s2').innerHTML = "Father's name must be min 4 letters"; return false; }
        }

        function mname() {
            var x = document.getElementById('t3').value.trim();
            if (x === "") 
            {
                document.getElementById('s3').innerHTML = "Mother's name is required"; return false;
            }
            var y = /^[A-Za-z ]{4,}$/;
            if (y.test(x))
            {
                document.getElementById('s3').innerHTML = ""; return true;
            }
            else
            {
                document.getElementById('s3').innerHTML = "Mother's name must be min 4 letters"; return false;
            }
        }

        function dob()
        {
            var x = document.getElementById('t4').value.trim();
            if (x === "") { document.getElementById('s4').innerHTML = "DOB is required"; return false;
            }
            var today = new Date();
            var selectedDate = new Date(x);
            if (selectedDate > today) 
            { 
                document.getElementById('s4').innerHTML = "DOB cannot be future"; return false;
            }
            document.getElementById('s4').innerHTML = ""; return true;
        }

        function address()
        {
            var x = document.getElementById('t5').value.trim();
            if (x === "") { document.getElementById('s5').innerHTML = "Address is required"; return false; }
            if (x.length >= 5) { document.getElementById('s5').innerHTML = ""; return true; 
            }
            else 
            {
                document.getElementById('s5').innerHTML = "Min 5 chars"; 
                return false; 
            }
        }

        function state()
        {
            var x = document.getElementById('t6').value.trim();
            if (x === "")
            {
                document.getElementById('s6').innerHTML = "State is required";
                return false;
            }
            var y = /^[A-Za-z ]+$/;
            if (y.test(x)) 
            {
                document.getElementById('s6').innerHTML = ""; return true;
            }
            else
            { 
                document.getElementById('s6').innerHTML = "State must contain only letters";
                return false;
            }
        }

        function district()
        {
            var x = document.getElementById('t7').value.trim();
            if (x === "")
            {
                document.getElementById('s7').innerHTML = "District is required"; 
                return false;
            }
            var y = /^[A-Za-z ]+$/;
            if (y.test(x))
            {
                document.getElementById('s7').innerHTML = "";
                return true;
            }
            else
            {
                document.getElementById('s7').innerHTML = "District must contain only letters"; return false;
            }
        }

        function pincode() 
        {
            var x = document.getElementById('t8').value.trim();
            if (x === "") 
            {
                
            document.getElementById('s8').innerHTML = "Pincode is required"; return false;
        }
            var regex = /^[0-9]{6}$/;
            if (regex.test(x))
            { 
                document.getElementById('s8').innerHTML = ""; return true; 
            }
            else
            {
                document.getElementById('s8').innerHTML = "6 digit pincode required"; return false; 
            }
        }

        function phone() 
        {
            var x = document.getElementById('t9').value.trim();
            if (x === "") { document.getElementById('s9').innerHTML = "Phone is required"; return false; 
            }
            var regex = /^[0-9]{10}$/;
            if (regex.test(x)) { document.getElementById('s9').innerHTML = ""; return true; }
            else { document.getElementById('s9').innerHTML = "10 digit phone required"; return false; }
        }

        function email()
        {
            var x = document.getElementById('t10').value.trim();
            if (x === "")
            {
                document.getElementById('s10').innerHTML = "Email is required"; return false; 
            }
            var y = /^\w{3,30}@gmail\.com$/;
            if (y.test(x))
            {
                document.getElementById('s10').innerHTML = ""; 
                return true;
            }
            else
            {
                document.getElementById('s10').innerHTML = "Invalid Gmail format";
                return false;
            }
        }

        function Aadharnumber()
        {
            var x = document.getElementById('t11').value.trim();
            if (x === "") 
            {
                document.getElementById('s11').innerHTML = "Aadhar is required"; 
                return false; 
            }
            var regex = /^[0-9]{12}$/;
            if (regex.test(x))
            {
                document.getElementById('s11').innerHTML = ""; 
                return true;
            }
            else
            {
                document.getElementById('s11').innerHTML = "12 digit Aadhar required";
                return false;
            }
        }

        function age() 
        {
            var x = document.getElementById('t12').value.trim();
            if (x === "")
            {
                document.getElementById('s12').innerHTML = "Age is required"; return false;
            }
            if (!isNaN(x) && parseInt(x) >= 18)
            {
                document.getElementById('s12').innerHTML = ""; 
                return true; 
            }
            else
            {
                document.getElementById('s12').innerHTML = "Age must be 18+"; 
                return false; 
            }
        }

        function password() 
        {
            var x = document.getElementById('t13').value.trim();
            if (x === "") { document.getElementById('s13').innerHTML = "Password is required";
                return false; 
            }
            if (x.length >= 6) 
            {
                document.getElementById('s13').innerHTML = "";
                return true;
            }
            else
            {
                
            document.getElementById('s13').innerHTML = "Min 6 chars";
            return false;
        }
       
        }

        function demo() {
            return (vname() && fname() && mname() && dob() && address() && state() && district() && pincode() && phone() && email() && Aadharnumber() && age() && password());
        }
    </script>

    <style>
        body 
        { 
            font-family: 'Segoe UI', Tahoma, sans-serif; background: linear-gradient(135deg,#6dd5ed,#2193b0); margin:0; padding:0; 
        }
        #mydata
        
        { 
            margin:40px auto; width:65%; background:white; padding:30px; border-radius:12px; box-shadow:0 8px 20px rgba(0,0,0,0.2); }
        h2
        {
            text-align:center; color:#2c3e50; margin-bottom:20px; 
        }
        table 
        { 
            width:100%; 
        }
        td
        {
            padding:10px; color:#333; font-weight:bold; 
        }
        input[type="text"],input[type="date"],input[type="password"] { width:95%; padding:10px; border-radius:6px; border:1px solid #ccc; }
        input[type="text"]:focus,input[type="date"]:focus,input[type="password"]:focus { border-color:#2980b9; box-shadow:0 0 6px rgba(41,128,185,0.5); outline:none; }
        .B 
        { 
            background:#2980b9; color:white; padding:12px 25px; border:none; border-radius:8px; cursor:pointer; transition:0.3s; }
        .B:hover
        {
            background:#1c5980; transform:scale(1.05);
        }
        font
        {
            color:red; font-size:13px;
        }
        @media(max-width:768px){ #mydata{width:90%;} table,td{display:block;width:100%;} .B{width:100%;} }
    </style>
</head>

<body>
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root","root");
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM voterregis WHERE NAME='"+votername+"' AND VOTERID='"+voterId+"'");

        if(rs.next()) {
%>

<div id="mydata">
    <h2>Update Voter Details</h2>
    <form action="UpdateVoter" method="post" onsubmit="return demo()">
        <table>
            <tr>
                <td>Voter Name</td>
                <td><input type="text" id="t1" name="u1" value="<%=rs.getString("NAME")%>" onblur="vname()" required><br>
                    <font id="s1"></font>
                </td>
            </tr>
            <tr>
                <td>Father's Name</td>
                <td>
                    <input type="text" id="t2" name="u2" value="<%=rs.getString("FATHERNAME")%>" onblur="fname()" required>
                    <br>
                    <font id="s2"></font>
                </td>
            </tr>
            <tr>
                <td>Mother's Name</td>
                <td>
                    <input type="text" id="t3" name="u3" value="<%=rs.getString("MOTHERNAME")%>" onblur="mname()" required>
                    <br>
                    <font id="s3"></font>
                </td>
            </tr>
            <tr>
                <td>Date of Birth</td>
                <td>
                    <input type="date" id="t4" name="u4" value="<%=rs.getString("DOB")%>" onblur="dob()" required>
                    <br>
                    <font id="s4"></font>
                </td>
            </tr>
            <tr>
                <td>Address</td>
                <td>
                    <input type="text" id="t5" name="u5" value="<%=rs.getString("ADDRESS")%>" onblur="address()" required>
                    <br>
                    <font id="s5"></font>
                </td>
            </tr>
            <tr>
                <td>State</td>
                <td>
                    <input type="text" id="t6" name="u6" value="<%=rs.getString("STATE")%>" onblur="state()" required>
                    <br>
                    <font id="s6"></font>
                </td>
            </tr>
            <tr>
                <td>District</td>
                <td>
                    <input type="text" id="t7" name="u7" value="<%=rs.getString("DISTRICT")%>" onblur="district()" required>
                    <br>
                    <font id="s7"></font>
                </td>
            </tr>
            <tr>
                <td>Pincode</td>
                <td>
                    <input type="text" id="t8" name="u8" value="<%=rs.getString("PINCODE")%>" onblur="pincode()" required>
                    <br>
                    <font id="s8"></font>
                </td>
            </tr>
            <tr>
                <td>Mobile No.</td>
                <td>
                    <input type="text" id="t9" name="u9" value="<%=rs.getString("NO")%>" onblur="phone()" required>
                    <br>
                    <font id="s9"></font>
                </td>
            </tr>
            <tr>
                <td>Email</td>
                <td>
                    <input type="text" id="t10" name="u10" value="<%=rs.getString("EMAILID")%>" onblur="email()" required>
                    <br>
                    <font id="s10"></font>
                </td>
            </tr>
            <tr>
                <td>Aadhar</td>
                <td>
                    <input type="text" id="t11" name="u11" value="<%=rs.getString("AADHARNO")%>" onblur="Aadharnumber()" required>
                    <br>
                    <font id="s11"></font>
                </td>
            </tr>
            <tr>
                <td>Age</td>
                <td>
                    <input type="text" id="t12" name="u12" value="<%=rs.getString("AGE")%>" onblur="age()" required>
                    <br><font id="s12"></font>
                </td>
            </tr>
            <tr>
                <td>Password</td>
                <td>
                    <input type="password" id="t13" name="u13" value="<%=rs.getString("PASSWORD")%>" onblur="password()" required><br><font id="s13">
                        
                    </font>
                </td>
            </tr>
            
            <!-- Hidden VoterId -->
            <input type="hidden" name="voterId" value="<%=rs.getString("VOTERID")%>">

            <tr><th colspan="2"><input type="submit" class="B" value="Update"></th></tr>
        </table>
    </form>
</div>

<%
        }
        con.close();
    }
catch(Exception e)
{
        out.println(e);
    }
%>
</body>
</html>
