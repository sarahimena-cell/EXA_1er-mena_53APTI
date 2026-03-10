package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class index_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(1);
    _jspx_dependants.add("/conexion.jsp");
  }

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
      org.apache.jasper.runtime.JspRuntimeLibrary.include(request, response, "includes/header.jsp", out, false);
      out.write('\n');
      org.apache.jasper.runtime.JspRuntimeLibrary.include(request, response, "includes/nav.jsp", out, false);
      out.write("\n");
      out.write("\n");
      out.write("<br>\n");
      out.write("<div class=\"container\">\n");
      out.write("    <center>\n");
      out.write("        <div class=\"thumbnail\">\n");
      out.write("            </div>\n");
      out.write("        <h4>LISTA DE CONSEJOS PARA LA SEGURIDAD PERSONAL</h4>\n");
      out.write("        <br>\n");
      out.write("    </center>  \n");
      out.write("\n");
      out.write("    ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");

       Connection conexion=null;
       PreparedStatement st=null;
       ResultSet rs=null;
    
       Class.forName("com.mysql.jdbc.Driver");
       conexion=DriverManager.getConnection("jdbc:mysql://localhost:3307/control_escolar","root","");


      out.write('\n');
      out.write("\n");
      out.write("    \n");
      out.write("    <div class=\"row col-md-12\">\n");
      out.write("        <table class=\"table table-striped table-bordered table-hover\" style=\"text-align: center\">\n");
      out.write("            <thead>\n");
      out.write("                <tr class=\"info\">\n");
      out.write("                    <th style=\"text-align: center\">ID</th>\n");
      out.write("                    <th style=\"text-align: center\">Titulo</th>\n");
      out.write("                    <th style=\"text-align: center\">Contenido</th>\n");
      out.write("                    <th style=\"text-align: center\">Categoria</th>\n");
      out.write("                    <th style=\"text-align: center\">Nivel de dificultad</th>\n");
      out.write("                    <th style=\"text-align: center\">Fecha de publicación</th>\n");
      out.write("                    <th colspan=\"2\" style=\"text-align: center\">Acciones</th>\n");
      out.write("                </tr>\n");
      out.write("            </thead>\n");
      out.write("            <tbody>\n");
      out.write("                ");

                    try {
                        // Asegúrate de que los nombres de las columnas coincidan con tu DB
                        st = conexion.prepareStatement("SELECT * FROM tips_seguridad");
                        rs = st.executeQuery();
                        while(rs.next()){ 
                
      out.write("  \n");
      out.write("                <tr>\n");
      out.write("                    <td>");
      out.print( rs.getString("id") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("titulo") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("contenido") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("categoria") );
      out.write("</td>\n");
      out.write("                    <td>");
      out.print( rs.getString("nivel_dificultad") );
      out.write("</td>\n");
      out.write("                    <td><strong>");
      out.print( rs.getString("fecha_publicacion") );
      out.write("</strong></td>\n");
      out.write("                    \n");
      out.write("                    ");
      out.write("\n");
      out.write("                    <td>\n");
      out.write("                        <a class=\"btn btn-danger btn-sm\" href=\"eliminar.jsp?id=");
      out.print( rs.getString("id") );
      out.write("\" \n");
      out.write("                           onclick=\"return confirm('¿Seguro que deseas eliminar este alumno?')\">\n");
      out.write("                           Eliminar\n");
      out.write("                        </a>\n");
      out.write("                    </td>\n");
      out.write("                    \n");
      out.write("                    ");
      out.write("\n");
      out.write("                    <td>\n");
      out.write("                        <a class=\"btn btn-success btn-sm\" href=\"editarAlumno.jsp?id=");
      out.print( rs.getString("id") );
      out.write("&titulo=");
      out.print( rs.getString("titulo") );
      out.write("&categoria=");
      out.print( rs.getString("categoria") );
      out.write("\">\n");
      out.write("                           Editar\n");
      out.write("                        </a>\n");
      out.write("                    </td>\n");
      out.write("                </tr>\n");
      out.write("                ");

                        } // termina while
                    } catch(Exception e) {
                        out.print("Error en la consulta: " + e.getMessage());
                    }
                
      out.write("\n");
      out.write("            </tbody>\n");
      out.write("        </table>\n");
      out.write("    </div>\n");
      out.write("</div>           \n");
      out.write("                    \n");
      out.write("<center>\n");
      out.write("    <hr>\n");
      out.write("    <h4>Fecha y hora del sistema: ");
      out.print( new java.util.Date() );
      out.write("</h4>\n");
      out.write("</center>  \n");
      out.write("\n");
      org.apache.jasper.runtime.JspRuntimeLibrary.include(request, response, "includes/footer.jsp", out, false);
      out.write('\n');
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
