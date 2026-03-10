<%-- 
    Document   : eliminar
    Created on : 10/03/2026, 10:16:20 AM
    Author     : Nayeli
--%>

<jsp:include page="includes/header.jsp"/>
<jsp:include page="includes/nav.jsp"/>
<%
            int id = Integer.parseInt(request.getParameter("id"));
        %>    
<!----------------------------- FORMULARIO IS ALUMNO -->

<!-- SECTION -->
<div class="section">
    <!-- container -->
    <div class="container">
        <form method="post" action="eliminarAlumno.jsp">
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
                        <h3 class="title">Eliminar</h3>
                    </div>
                    <div class="form-group">
                        <label>Confirma Id usuario a Borrar</label>
                        <input class="input" type="text" value="<%=id%>" required name="id">
                    </div>
                    <center><input type="submit" class="primary-btn order-submit" name="btnEliminar" value="Eliminar"></center>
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

<!----------------------------- / FORMULARIO IS ALUMNO -->
<br><!-- comment -->
<center>  <h4>Fecha y hora del sistema : <%= new java.util.Date() %></h4></center> 

        
    <jsp:include page="includes/footer.jsp"/>
