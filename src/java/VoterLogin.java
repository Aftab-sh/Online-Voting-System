import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class VoterLogin extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
  
        PrintWriter out = response.getWriter();
     String s1 = request.getParameter("u1").trim();
String s2 = request.getParameter("u2").trim();
 try
 {
            Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root","root");
            Statement st = con.createStatement();
           
            ResultSet rs = st.executeQuery("select * from voterregis where NAME='"+s1+"' AND VOTERID='"+s2+"' AND STATUS='APPROVED'");

            if (rs.next()) 
            {
                
                HttpSession session=request.getSession();
                session.setAttribute("u2",s2);
                         session.setAttribute("u1",s1);
                
             /*   Cookie ck=new Cookie("un",s1);
                        ck.setMaxAge(60*30);
                        response.addCookie(ck);
                        
                        Cookie ck2=new Cookie("up",s2);
                        ck2.setMaxAge(60*60);
                        response.addCookie(ck2);*/
                        
                                                //response.sendRedirect("MenuDemo1");
            
                response.sendRedirect("VoterDashboard1.jsp");
               
            } 

                      
      
            
                   else {
               
              
                   response.sendRedirect("VoterLogin.jsp?s1=invalid user NAME and Voter ID");
           
            }

            con.close();
        } catch (Exception e) {
            out.println(e);
        }
    }
}
