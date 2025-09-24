import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class Start extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        PrintWriter out = response.getWriter();
        response.setContentType("text/html");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("u1") == null) {
            out.println("<h3 style='color:red;'>Session expired. Please login again.</h3>");
            return;
        }

        String AdminName = (String) session.getAttribute("u1");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql:///ElectionManagement?useSSL=false&allowPublicKeyRetrieval=true", 
                "root", 
                "root"
            );
            Statement st = con.createStatement();
            st.executeUpdate("UPDATE adminlogin SET StartOrNot=1, result=0 WHERE NAME='" + AdminName + "'");
            con.close();
        } catch (Exception e) {
            out.println(e);
        }

        // HTML + CSS + Message
        out.println("<!DOCTYPE html>");
        out.println("<html lang='en'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<title>Election Started</title>");

        // CSS
        out.println("<style>");
        out.println("body {"
                + "font-family: 'Segoe UI', sans-serif;"
                + "background: linear-gradient(135deg,#1abc9c,#16a085);"
                + "display: flex;"
                + "justify-content: center;"
                + "align-items: center;"
                + "height: 100vh;"
                + "margin: 0;"
                + "}");
        out.println(".msg-box {"
                + "background: linear-gradient(135deg, #ffffff, #ecf0f1);"
                + "color: #2c3e50;"
                + "padding: 40px;"
                + "border-radius: 15px;"
                + "text-align: center;"
                + "box-shadow: 0 8px 20px rgba(0,0,0,0.3);"
                + "animation: zoomIn 1s ease-in-out;"
                + "}");
        out.println(".msg-box h1 {"
                + "font-size: 32px;"
                + "margin-bottom: 15px;"
                + "color: #27ae60;"
                + "}");
        out.println(".msg-box p {"
                + "font-size: 18px;"
                + "margin: 0;"
                + "color: #2c3e50;"
                + "}");
        out.println("a {"
                + "display: inline-block;"
                + "margin-top: 20px;"
                + "padding: 12px 24px;"
                + "background: #f39c12;"
                + "color: white;"
                + "text-decoration: none;"
                + "border-radius: 8px;"
                + "transition: 0.3s;"
                + "font-weight: bold;"
                + "}");
        out.println("a:hover { background: #d68910; }");
    
        out.println("</style>");
        out.println("</head>");

        out.println("<body>");
        out.println("<div class='msg-box'>");
        out.println("<h1>The Election Has Started!</h1>");
       
        out.println("<a href='Dashboard.jsp'>Go to Dashboard</a>");
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");

        out.close();
    }
}
