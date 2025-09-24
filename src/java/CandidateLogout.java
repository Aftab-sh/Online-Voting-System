import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class CandidateLogout extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        
      
        
       
         /* this is for the cookie
        
            Cookie ck=new Cookie("un","");
                        ck.setMaxAge(0);
                        response.addCookie(ck);
          
          Cookie ck2=new Cookie("up","");
          ck2.setMaxAge(0);
          response.addCookie(ck2);
*/
        HttpSession session=request.getSession();
       session.invalidate();

         
          
          response.sendRedirect("CandidateLogin.jsp");
    }
}
