import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateCandidate extends HttpServlet {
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
        String ID=request.getParameter("CandidateId");
         

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root" );
            Statement st = con.createStatement();

    st.executeUpdate("update candidateregis set NAME='"+s1+"',PARTYNAME='"+s2+"',AGE='"+s3+"',PHONE='"+s4+"',EMAIL='"+s5+"',PASSWORD='"+s6+"',AADHAR='"+s7+"' where ID='"+ID+"'");

        
                // Record deleted → redirect to list page
                response.sendRedirect("CandidateDashboard.jsp");
            
        

            con.close();
        } catch (Exception e) {
            out.println(e);
        }
    }
}
