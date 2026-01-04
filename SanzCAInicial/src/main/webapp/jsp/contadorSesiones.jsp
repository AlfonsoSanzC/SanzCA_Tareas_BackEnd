<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/estilos.css">
        <title>Contador Sesiones</title>
    </head>
    <body>
        <%
            // Verificar si se ha solicitado eliminar la sesión
            String eliminarSesion = request.getParameter("eliminarSesion");
            if (eliminarSesion != null && eliminarSesion.equals("on")) {

                session.invalidate();
                // Crear una nueva sesión
                session = request.getSession(true);
                session.setAttribute("contadorVisitas", 1);
            } else {
                // Si no se está eliminando la sesión, incrementa el contador
                Integer visitas = (Integer) session.getAttribute("contadorVisitas");
                if (visitas == null) {
                    visitas = 1;
                } else {
                    visitas++;
                }
                session.setAttribute("contadorVisitas", visitas);
            }

            // Obtener el número actual de visitas
            Integer visitas = (Integer) session.getAttribute("contadorVisitas");
        %>

        <h2>Contador de Visitas</h2>
        <p>Has visitado la página <%= visitas%> <%= visitas == 1 ? "vez" : "veces"%>.</p>

        <form action="" method="post">
            <input type="checkbox" name="eliminarSesion" id="eliminarSesion">
            <label for="eliminarSesion">Eliminar sesión</label>
            <br><br>
            <input type="submit" value="Recargar">
        </form>

        <br>
        <input type="button" value="Inicio" onClick="location.href = '<%=request.getContextPath()%>'">
    </body>
</html>