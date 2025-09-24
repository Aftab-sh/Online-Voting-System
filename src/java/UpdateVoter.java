import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateVoter extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
         String s1=request.getParameter("u1");
        String s2=request.getParameter("u2");
          String s3=request.getParameter("u3");
        String s4=request.getParameter("u4");
            String s5=request.getParameter("u5");
        String s6=request.getParameter("u6");
          String s7=request.getParameter("u7");
        String s8=request.getParameter("u8");
          String s9=request.getParameter("u9");
            String s10=request.getParameter("u10");
        String s11=request.getParameter("u11");
          String s12=request.getParameter("u12");
        String s13=request.getParameter("u13");
         
        String voterId = request.getParameter("voterId");


        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root" );
            Statement st = con.createStatement();

    st.executeUpdate("update voterregis set NAME='"+s1+"',FATHERNAME='"+s2+"',MOTHERNAME='"+s3+"',DOB='"+s4+"',ADDRESS='"+s5+"',STATE='"+s6+"',DISTRICT='"+s7+"',PINCODE='"+s8+"',NO='"+s9+"',EMAILID='"+s10+"',AADHARNO='"+s11+"',AGE='"+s12+"',PASSWORD='"+s13+"' where VOTERID='"+voterId+"'");

        
                // Record deleted → redirect to list page
                response.sendRedirect("VoterDashboard1.jsp");
            
        

            con.close();
        } catch (Exception e) {
            out.println(e);
        }
    }
}
