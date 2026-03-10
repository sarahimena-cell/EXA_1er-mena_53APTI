<%-- 
    Document   : rGeneral
    Created on : 10/03/2026, 10:27:52 AM
    Author     : Nayeli
--%>

<jsp:include page="includes/header.jsp"/>
<jsp:include page="includes/nav.jsp"/>

<br><br><br>
  <!--Formulario alta-->
  <div class="container">
      <div class="container">
          <div class="order-details">
              <div class="row"><!--Inicia fila-->
                  <form method="post" action="rAlumno1.jsp">
                      <div class="row">
                          <center>
                              <h3>ALTA DE CONSEJO</h3>
                              <img src="./img/icon/inisesionalum2.jpg"/>
                        
                          <div class="col-sm-6">
                              <label>Titulo</label>
                              <input class="input" type="text" placeholder="titulo" required name="titulo"/>
                              <label>Contenido</label>
                              <input class="input" type="contenido" placeholder="contenido" required name="contenido"/>
                              <br><br><!-- 2 saltos de linea -->
                              <input type="submit" class="primary-btn order-submit" value="Registrarme"/>
                          </div>
                         </center>  
                      </div>
                      
                  </form>
              </div><!--/Termina fila-->
          </div>
      </div>
  </div> 
  <!--/Formulario alta-->
            
  <br>
<jsp:include page="includes/footer.jsp"/>
