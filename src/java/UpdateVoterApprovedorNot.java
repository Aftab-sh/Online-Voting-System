import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;
public class UpdateVoterApprovedorNot extends HttpServlet
{
	public void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException,IOException
	{
		PrintWriter out=response.getWriter();
                     String s1=request.getParameter("ID");
               String s2=request.getParameter("UPDATE");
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
                try
                {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    
             Connection con=DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root","root");
            Statement st = con.createStatement();
                       ResultSet rs1 = st.executeQuery("SELECT * FROM voterregis WHERE VOTERID='"+s1+"'");
                       
            if(rs1.next()) 
            {
                out.println("<div class='error-box'> This VoterID is already registered!</div>");
                out.println("<a href='ALLVoterRequest.jsp'>Go Back</a>");
                con.close();
                return;
            }

int x = st.executeUpdate("update voterregis set STATUS='"+s2+"', VOTERID='"+s1+"' where AADHARNO='"+request.getParameter("AADHARNO")+"'");
                    response.sendRedirect("Dashboard.jsp");
                    con.close();
                }
                catch(Exception e)
                {
                    out.println(e);
                }
                out.close();
        }
}