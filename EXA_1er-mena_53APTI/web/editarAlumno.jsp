<%-- 
    Document   : editarAlumno
    Created on : 10/03/2026, 10:20:47 AM
    Author     : Nayeli
--%>

<jsp:include page="includes/header.jsp"/>
<jsp:include page="includes/nav.jsp"/>
                <br>
<%@include file="conexion.jsp"%>
          <%
            int id = Integer.parseInt(request.getParameter("id"));
            String titulo = request.getParameter("titulo");
            String contenido = request.getParameter("contenido");
        %>
        
        <!-- SECTION -->
<div class="section">
    <!-- container -->
    <div class="container">
        <form method="post" action="editarAlumno.jsp">
            <!-- row -->
            <div class="row">
                <!-- Order Details -->
                <div class="col-md-4">

                </div>
                <div class="col-md-4 order-details">
                    <div class="section-title text-center">
                        <a class="logo">
                            <img src="./img/icon/inisesionalum2.jpg" alt="">
                        </a>
                        <br>
                        <h3 class="title">Editar</h3>
                    </div>
                     <div class="form-group">
                            <label for="titulo">Título modificar</label>
                            <input type="text" class="form-control" id="titulo" value="<%=titulo%>" name="titulo" placeholder="titulo editar" required="required">
                        </div>
                        <div class="form-group">
                            <label for="contenido">Password Editar</label>
                            <input type="text" class="form-control" id="contenido" value="<%=contenido%>"  name="contenido" placeholder="contenido editar" required="required">
                        </div>
                    <center><input type="submit" class="primary-btn order-submit" name="enviar" value="Editar"></center>
                 <input type="hidden" name="id" value="<%= id%>" >
                </div>
                <!-- /Order Details -->
            </div>
            <!-- /row -->
        </form>
    </div>
    <!-- /container -->
    <div>
        <p><center>¿Quieres cancelar? Presiona <a href="index.jsp">Aquí</a></center></p>
    </div>
</div>
<!-- /SECTION -->
        
        
        
    
        <%
            if (request.getParameter("enviar") != null) {
                try {
                   PreparedStatement ps;
   ps =conexion.prepareStatement("update tips_seguridad set usuario='" + titulo + "', password='" + contenido + "' where id='"+id+"';");
                         ps.executeUpdate();
                        response.sendRedirect("index.jsp");        
            //request.getRequestDispatcher("index.jsp").forward(request, response);
               
                } catch (Exception e) {
                    out.print(e);
                }
            }
        %>
        
    <jsp:include page="includes/footer.jsp"/>  
