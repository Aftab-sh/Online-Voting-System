import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class VoterDetail extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        //response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        String s1 = request.getParameter("u1").trim();
        String s2 = request.getParameter("u2").trim();

 try
 {
          Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root","root");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("select * from voterregis where NAME='" + s1 + "' AND  PASSWORD ='" + s2 + "'");

            if (rs.next()) 
            {
                
               
            
               HttpSession session=request.getSession();
session.setAttribute("u1", s1);
session.setAttribute("u2", s2);
response.sendRedirect("ShowAllDetailofVoter.jsp");                          
         
               
            } 

                      
                
                
            
                   else {
               
              
                   response.sendRedirect("VoterDetail.jsp?s1=invalid user name and passward");
           
            }

            con.close();
        } catch (Exception e) {
            out.println(e);
        }
    }
}
