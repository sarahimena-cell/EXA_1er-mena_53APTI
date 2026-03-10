<%-- 
    Document   : rAlumno1
    Created on : 10/03/2026, 10:29:22 AM
    Author     : Nayeli
--%>

<%@include file="conexion.jsp"%>   
<%
    try {
        // 1. Capturamos los datos enviados desde el formulario de registro
        // Usamos trim() para limpiar espacios en blanco innecesarios
        String matricula = request.getParameter("matricula");
        String nombre = request.getParameter("nombre");
        String carrera = request.getParameter("carrera");
        
        // Convertimos las calificaciones a double para cálculos o guardado preciso
        double calif1 = Double.parseDouble(request.getParameter("calificacion_1"));
        double calif2 = Double.parseDouble(request.getParameter("calificacion_2"));
        
        // Calculamos el promedio antes de guardar
        double promedio = (calif1 + calif2) / 2.0;

        // 2. Preparamos la sentencia SQL
        // Ajustado a tu tabla 'calificaciones': matricula, nombre, carrera, calif1, calif2, promedio
        String sql = "INSERT INTO calificaciones (matricula, nombre, carrera, calificacion_1, calificacion_2, promedio) VALUES (?, ?, ?, ?, ?, ?)";
        st = conexion.prepareStatement(sql);
        
        st.setString(1, matricula);
        st.setString(2, nombre);
        st.setString(3, carrera);
        st.setDouble(4, calif1);
        st.setDouble(5, calif2);
        st.setDouble(6, promedio);

        // 3. Ejecutamos la inserción
        st.executeUpdate();
        
        // 4. Cerramos conexión y regresamos al índice para ver el nuevo alumno
        conexion.close();
        response.sendRedirect("index.jsp");

    } catch (Exception e) {
        // En caso de error (ej. matrícula duplicada), mostramos el mensaje
        out.println("Error al registrar alumno: " + e.getMessage());
    }
%>
