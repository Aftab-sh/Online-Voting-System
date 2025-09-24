import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class VoterRegisjava extends HttpServlet
{
    public void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException
    {
        PrintWriter out=response.getWriter();
        String s1=request.getParameter("u1");
        String s2=request.getParameter("u2");
        String s3=request.getParameter("u3");
        String s4=request.getParameter("x");
        String s5=request.getParameter("u4");
        String s6=request.getParameter("u5");
        String s7=request.getParameter("u6");
        String s8=request.getParameter("u7");
        String s9=request.getParameter("u8");
        String s10=request.getParameter("u9");   // Mobile Number
        String s11=request.getParameter("u10");  // Email
        String s12=request.getParameter("u11");  // Aadhaar
        String s13=request.getParameter("u12");
        String s14="PANDING";
        String s15="NOT GIVE";
        String s16=request.getParameter("u13");
        
       
        out.println("<html>");
        out.println("<head>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; background:#f4f7fc; text-align:center; padding:50px; }");
        out.println(".error-box { background:#ffe6e6; color:#d8000c; padding:15px; margin:20px auto; border:1px solid #d8000c; border-radius:8px; width:60%; font-size:18px; box-shadow:0px 4px 10px rgba(0,0,0,0.1); }");
        out.println(".success-box { background:#e6ffea; color:#006400; padding:15px; margin:20px auto; border:1px solid #006400; border-radius:8px; width:60%; font-size:18px; box-shadow:0px 4px 10px rgba(0,0,0,0.1); }");
        out.println("a { display:inline-block; margin-top:15px; padding:10px 20px; background:#007bff; color:white; text-decoration:none; border-radius:5px; }");
        out.println("a:hover { background:#0056b3; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true", "root", "root");
            Statement st = con.createStatement();

            // Aadhaar check
            ResultSet rs1 = st.executeQuery("SELECT * FROM voterregis WHERE AADHARNO='"+s12+"'");
            if(rs1.next()) {
                out.println("<div class='error-box'> This Aadhaar Number is already registered!</div>");
                out.println("<a href='VoterRegistration.html'>Go Back</a>");
                con.close();
                return;
            }

            // Email check
            ResultSet rs2 = st.executeQuery("SELECT * FROM voterregis WHERE EMAILID='"+s11+"'");
            if(rs2.next()) {
                out.println("<div class='error-box'> This Email is already registered!</div>");
                out.println("<a href='VoterRegistration.html'>Go Back</a>");
                con.close();
                return;
            }

            // Mobile Number check
            ResultSet rs3 = st.executeQuery("SELECT * FROM voterregis WHERE NO='"+s10+"'");
            if(rs3.next()) {
                out.println("<div class='error-box'> This Mobile Number is already registered!</div>");
                out.println("<a href='VoterRegistration.html'>Go Back</a>");
                con.close();
                return;
            }
            
            
                    ResultSet rs4 = st.executeQuery("SELECT * FROM voterregis WHERE PASSWORD='"+s16+"'");
            if(rs4.next()) {
                out.println("<div class='error-box'> This Password is already registered!</div>");
                out.println("<a href='VoterRegistration.html'>Go Back</a>");
                con.close();
                return;
            }

            // If all unique → insert
            st.executeUpdate("insert into voterregis (NAME,FATHERNAME,MOTHERNAME,GENDER,DOB,ADDRESS,STATE,DISTRICT,PINCODE,NO,EMAILID,AADHARNO,AGE,STATUS,VOTERID,PASSWORD) "+"values('"+s1+"','"+s2+"','"+s3+"','"+s4+"','"+s5+"','"+s6+"','"+s7+"','"+s8+"','"+s9+"','"+s10+"','"+s11+"','"+s12+"','"+s13+"','"+s14+"','"+s15+"','"+s16+"')");

             response.sendRedirect("RegistrationSuccess.html");


            con.close();
        } catch(Exception e) {
            out.println("<div class='error-box'>Error: "+e+"</div>");
            out.println("<a href='VoterRegistration.html'>Try Again</a>");
        }
        
        out.println("</body>");
        out.println("</html>");
        out.close();
    }
}
