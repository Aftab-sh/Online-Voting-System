import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteVoter extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
    {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String s1 = request.getParameter("u1").trim();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root" );
            Statement st = con.createStatement();

            int x = st.executeUpdate("delete from voterregis where VOTERID='" + s1 + "'");

            if (x > 0) {
                // Record deleted → redirect to list page
                response.sendRedirect("ShowAllVoters.jsp");
            }
            else {
                // Record not found → show styled error
                out.println("<html><head><style>");
                out.println("body { font-family: Arial, sans-serif; background:#f0f2f5; }");
                out.println(".error-box { background:#fff3f3; border:1px solid #ff4d4d; color:#cc0000; ");
                out.println("padding:20px; margin:50px auto; width:400px; text-align:center; border-radius:10px; }");
                out.println(".error-box a { display:inline-block; margin-top:15px; padding:8px 15px; background:#007bff; color:white; text-decoration:none; border-radius:6px; }");
                out.println(".error-box a:hover { background:#0056b3; }");
                out.println("</style></head><body>");
                out.println("<div class='error-box'>");
                out.println("<h2Vote>r not found</h2>");
                out.println("<p>No voter found with Voter ID: <b>" + s1 + "</b></p>");
                out.println("<a href='DeleteVoterForm.html'>Go Back</a>");
                out.println("</div></body></html>");
            }

            con.close();
        } catch (Exception e) {
            out.println(e);
        }
    }
}
