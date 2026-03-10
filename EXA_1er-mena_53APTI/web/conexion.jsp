<%-- 
    Document   : conexion
    Created on : 10/03/2026, 10:03:39 AM
    Author     : Nayeli
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page language="java" import="java.sql.*" %>

<%
       Connection conexion=null;
       PreparedStatement st=null;
       ResultSet rs=null;
    
       Class.forName("com.mysql.jdbc.Driver");
       conexion=DriverManager.getConnection("jdbc:mysql://localhost:3307/control_escolar","root","");

%>
