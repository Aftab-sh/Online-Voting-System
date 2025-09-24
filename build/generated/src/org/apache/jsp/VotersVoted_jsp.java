package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class VotersVoted_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write('\n');
      out.write('\n');

    

       if (session == null || session.getAttribute("u1") == null|| session.getAttribute("u2") == null)
        {
           response.sendRedirect("Sessionexpire.jsp");
            return;
        }
              


      out.write("\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>All Voter Requests</title>\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background: linear-gradient(135deg, #74b9ff, #a29bfe);\n");
      out.write("            margin: 0;\n");
      out.write("            padding: 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        h2 {\n");
      out.write("            text-align: center;\n");
      out.write("            color: #fff;\n");
      out.write("            margin: 20px 0;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .container {\n");
      out.write("            display: grid;\n");
      out.write("            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));\n");
      out.write("            gap: 20px;\n");
      out.write("            padding: 20px;\n");
      out.write("            max-width: 1200px;\n");
      out.write("            margin: auto;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .card {\n");
      out.write("            border-radius: 12px;\n");
      out.write("            padding: 20px;\n");
      out.write("            background: #ffffff;\n");
      out.write("            box-shadow: 0px 4px 12px rgba(0,0,0,0.2);\n");
      out.write("            transition: transform 0.2s;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .card:hover {\n");
      out.write("            transform: scale(1.03);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .row {\n");
      out.write("            display: flex;\n");
      out.write("            justify-content: space-between;\n");
      out.write("            margin: 8px 0;\n");
      out.write("            font-size: 16px;\n");
      out.write("            color: #2c3e50;\n");
      out.write("            flex-wrap: wrap;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .label {\n");
      out.write("            font-weight: bold;\n");
      out.write("            margin-right: 10px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=\"submit\"] {\n");
      out.write("            margin-top: 12px;\n");
      out.write("            padding: 10px;\n");
      out.write("            background: #0984e3;\n");
      out.write("            color: #fff;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 8px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            transition: 0.3s;\n");
      out.write("            width: 100%;\n");
      out.write("            font-size: 15px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=\"submit\"]:hover \n");
      out.write("        {\n");
      out.write("            background: #0652dd;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("      \n");
      out.write("        @media (max-width: 600px) {\n");
      out.write("            .row {\n");
      out.write("                flex-direction: column;\n");
      out.write("                align-items: flex-start;\n");
      out.write("                margin: 6px 0;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .label {\n");
      out.write("                margin-bottom: 3px;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            .card {\n");
      out.write("                padding: 15px;\n");
      out.write("            }\n");
      out.write("\n");
      out.write("            input[type=\"submit\"] {\n");
      out.write("                font-size: 14px;\n");
      out.write("                padding: 8px;\n");
      out.write("            }\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("    <h2>Voters have Voted</h2>\n");
      out.write("    <div class=\"container\">\n");
      out.write("\n");
      out.write("        ");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql:///electionmanagement?useSSL=false&allowPublicKeyRetrievel=true", "root", "root");
            Statement st = con.createStatement();
            ResultSet rs=st.executeQuery("select * from voterregis where STATUS='APPROVED' AND VOTE='1'");
          
            while(rs.next()) {
        
      out.write("\n");
      out.write("        \n");
      out.write("        <div class=\"card\">\n");
      out.write("          \n");
      out.write("                <div class=\"row\">\n");
      out.write("                    <span class=\"label\">Name:</span>\n");
      out.write("                    <span>");
      out.print(rs.getString("NAME"));
      out.write("</span>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"row\">\n");
      out.write("                    <span class=\"label\">Aadhar:</span>\n");
      out.write("                    <span>");
      out.print(rs.getString("AADHARNO"));
      out.write("</span>\n");
      out.write("                </div>\n");
      out.write("                \n");
      out.write("                       <div class=\"row\">\n");
      out.write("                    <span class=\"label\">Voter ID:</span>\n");
      out.write("                    <span>");
      out.print(rs.getString("VOTERID"));
      out.write("</span>\n");
      out.write("                </div>\n");
      out.write("\n");
      out.write("              \n");
      out.write("\n");
      out.write("        \n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        ");

            }

            con.close();
        } catch(Exception e) {
            out.println(e);
        }
        
      out.write("\n");
      out.write("\n");
      out.write("    </div>\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
