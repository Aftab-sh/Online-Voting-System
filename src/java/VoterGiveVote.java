import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class VoterGiveVote extends HttpServlet 
{
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("u2") == null)
        {
            out.println("<h3 style='color:red;'>Session expired. Please login again.</h3>");
            return;
        }

        String voterId = (String) session.getAttribute("u2");
        String candidateId = request.getParameter("candidate_id");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true","root", "root");
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT VOTE FROM voterregis WHERE VOTERID='" + voterId + "'");
            if (rs.next() && rs.getInt("VOTE") == 1)
            {
                // Styled multiple vote message
                out.println("<html><head>");
                out.println("<style>");
                out.println("body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #f0f4f8, #d9e2ec); margin:0; padding:0; }");
                out.println("#errorMsg { max-width: 600px; margin: 100px auto; padding: 40px; background: #e74c3c; color: white; font-size: 22px; text-align: center; border-radius: 15px; box-shadow: 0 8px 25px rgba(0,0,0,0.3); animation: fadeIn 1s ease-in-out; }");
                out.println("@keyframes fadeIn { 0% {opacity:0; transform: scale(0.8);} 100% {opacity:1; transform: scale(1);} }");
                out.println("button { margin-top: 20px; padding: 12px 25px; font-size: 16px; border:none; border-radius:8px; cursor:pointer; background-color:#fff; color:#e74c3c; font-weight:bold; transition:0.3s; }");
                out.println("button:hover { background-color:#f2f2f2; }");
                out.println("</style>");
                out.println("</head><body>");
                out.println("<div id='errorMsg'>");
                out.println("You have already voted! Multiple votes are not allowed.");
                out.println("<br><button onclick=\"window.location.href='VoterDashboard1.jsp'\">Back to Dashboard</button>");
                out.println("</div>");
                out.println("</body></html>");
                
                con.close();
                return;
            }

            // Update candidate votes
            st.executeUpdate("UPDATE candidateregis SET VOTES = VOTES + 1 WHERE ID='" + candidateId + "'");

            // Update voter status
            st.executeUpdate("UPDATE voterregis SET VOTE=1 where VOTERID='" + voterId + "'");

            // Styled success message
            out.println("<html><head>");
            out.println("<style>");
            out.println("body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #f0f4f8, #d9e2ec); margin:0; padding:0; }");
            out.println("#successMsg { max-width: 600px; margin: 100px auto; padding: 40px; background: linear-gradient(135deg, #6DD5FA, #2980B9); color: white; font-size: 22px; text-align: center; border-radius: 15px; box-shadow: 0 8px 25px rgba(0,0,0,0.3); animation: fadeIn 1s ease-in-out; }");
            out.println("@keyframes fadeIn { 0% {opacity:0; transform: scale(0.8);} 100% {opacity:1; transform: scale(1);} }");
            out.println("button { margin-top: 20px; padding: 12px 25px; font-size: 16px; border:none; border-radius:8px; cursor:pointer; background-color:#fff; color:#2980B9; font-weight:bold; transition:0.3s; }");
            out.println("button:hover { background-color:#f2f2f2; }");
            out.println("</style>");
            out.println("</head><body>");
            out.println("<div id='successMsg'>");
            out.println("Your vote has been successfully submitted!");
            out.println("<br><button onclick=\"window.location.href='VoterDashboard1.jsp'\">Back to Dashboard</button>");
            out.println("</div>");
            out.println("</body></html>");

            con.close();
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e + "</h3>");
        }
    }
}
