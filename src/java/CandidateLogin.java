import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class CandidateLogin extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
  
        PrintWriter out = response.getWriter();
        String s1 = request.getParameter("u1").trim();
        String s2 = request.getParameter("u2").trim();
         String s3="APPROVED";

 try
 {
            Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root","root");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("select * from CandidateRegis where NAME='" + s1 + "' AND ID  ='" + s2 + "' AND STATUS='"+s3+"'");

            if (rs.next()) 
            {
                
                HttpSession session=request.getSession();
                session.setAttribute("u1",s1);
                       session.setAttribute("u2",s2);
                
             /*   Cookie ck=new Cookie("un",s1);
                        ck.setMaxAge(60*30);
                        response.addCookie(ck);
                        
                        Cookie ck2=new Cookie("up",s2);
                        ck2.setMaxAge(60*60);
                        response.addCookie(ck2);*/
                        
                                                //response.sendRedirect("MenuDemo1");
            
                response.sendRedirect("CandidateDashboard.jsp");
               
            } 

                      
      
            
                         else {
               
              
                   response.sendRedirect("CandidateLogin.jsp?s1=invalid user Name and ID");
           
            }

            con.close();
        } catch (Exception e) {
            out.println(e);
        }
    }
}
