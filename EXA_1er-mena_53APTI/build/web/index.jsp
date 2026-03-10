<%-- 
    Document   : index
    Created on : 10/03/2026, 09:42:01 AM
    Author     : Nayeli
--%>

<jsp:include page="includes/header.jsp"/>
<jsp:include page="includes/nav.jsp"/>

<br>
<div class="container">
    <center>
        <div class="thumbnail">
            </div>
        <h4>LISTA DE CONSEJOS PARA LA SEGURIDAD PERSONAL</h4>
        <br>
    </center>  

    <%@include file="conexion.jsp"%>
    
    <div class="row col-md-12">
        <table class="table table-striped table-bordered table-hover" style="text-align: center">
            <thead>
                <tr class="info">
                    <th style="text-align: center">ID</th>
                    <th style="text-align: center">Titulo</th>
                    <th style="text-align: center">Contenido</th>
                    <th style="text-align: center">Categoria</th>
                    <th style="text-align: center">Nivel de dificultad</th>
                    <th style="text-align: center">Fecha de publicación</th>
                    <th colspan="2" style="text-align: center">Acciones</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try {
                        // Asegúrate de que los nombres de las columnas coincidan con tu DB
                        st = conexion.prepareStatement("SELECT * FROM tips_seguridad");
                        rs = st.executeQuery();
                        while(rs.next()){ 
                %>  
                <tr>
                    <td><%= rs.getString("id") %></td>
                    <td><%= rs.getString("titulo") %></td>
                    <td><%= rs.getString("contenido") %></td>
                    <td><%= rs.getString("categoria") %></td>
                    <td><%= rs.getString("nivel_dificultad") %></td>
                    <td><strong><%= rs.getString("fecha_publicacion") %></strong></td>
                    
                    <%-- Botón Eliminar --%>
                    <td>
                        <a class="btn btn-danger btn-sm" href="eliminar.jsp?id=<%= rs.getString("id") %>" 
                           onclick="return confirm('¿Seguro que deseas eliminar este alumno?')">
                           Eliminar
                        </a>
                    </td>
                    
                    <%-- Botón Editar: Se pasan los datos actuales por URL --%>
                    <td>
                        <a class="btn btn-success btn-sm" href="editarAlumno.jsp?id=<%= rs.getString("id") %>&titulo=<%= rs.getString("titulo") %>&categoria=<%= rs.getString("categoria") %>">
                           Editar
                        </a>
                    </td>
                </tr>
                <%
                        } // termina while
                    } catch(Exception e) {
                        out.print("Error en la consulta: " + e.getMessage());
                    }
                %>
            </tbody>
        </table>
    </div>
</div>           
                    
<center>
    <hr>
    <h4>Fecha y hora del sistema: <%= new java.util.Date() %></h4>
</center>  

<jsp:include page="includes/footer.jsp"/>
