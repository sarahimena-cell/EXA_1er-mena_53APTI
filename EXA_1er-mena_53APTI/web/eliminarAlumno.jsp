<%-- 
    Document   : eliminarAlumno
    Created on : 10/03/2026, 10:18:23 AM
    Author     : Nayeli
--%>

<%@include file="conexion.jsp"%>
<%
int numeroCodigo=Integer.parseInt(request.getParameter("id"));
PreparedStatement ps;
ps=conexion.prepareCall("DELETE from tips_seguridad WHERE id = '"+numeroCodigo+"'");
       ps.executeUpdate();
       response.sendRedirect("index.jsp");
%>
