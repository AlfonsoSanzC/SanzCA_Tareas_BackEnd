<%@page import="java.time.Period"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/estilos.css">
        <title>Edad de una Persona</title>
    </head>
    <body class="pagina_form">
        <h1><strong>Edad de una Persona</strong></h1>

        <%
            // Obtengo los parámetros del formulario
            String nombre = request.getParameter("nombre");
            String fechaNacimientoStr = request.getParameter("fechaNacimiento");

            if (nombre != null && fechaNacimientoStr != null && !fechaNacimientoStr.isEmpty()) {
                // Crear un formateador de fecha para parsear la fecha de nacimiento
                DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd");
                LocalDate fechaNac = LocalDate.parse(fechaNacimientoStr, fmt);
                LocalDate ahora = LocalDate.now();

                // Comprobar si la fecha de nacimiento es en el futuro
                if (fechaNac.isAfter(ahora)) {
                    out.println("<p>Hola " + nombre + ", no has nacido todavía.</p>");
                    // Comprobar si la fecha de nacimiento es hoy
                } else if (fechaNac.isEqual(ahora)) {
                    out.println("<p>Hola " + nombre + ", has nacido hoy.</p>");
                    // Calcular la edad si la fecha de nacimiento es en el pasado
                } else {
                    // Calcular el período entre la fecha de nacimiento y hoy
                    Period periodo = Period.between(fechaNac, ahora);
                    int años = periodo.getYears();
                    int meses = periodo.getMonths();
                    int dias = periodo.getDays();

                    StringBuilder mensaje = new StringBuilder("Hola " + nombre + ", tienes ");

                    // Ajustar para singular y plural
                    // Añadir años
                    if (años > 0) {
                        mensaje.append(años);
                        mensaje.append(" año");
                        if (años != 1) {
                            mensaje.append("s");
                        }

                        // Añadir coma si hay meses o días
                        if (meses > 0 || dias > 0) {
                            mensaje.append(", ");
                        }
                    }

                    // Añadir meses
                    if (meses > 0) {
                        mensaje.append(meses);
                        mensaje.append(" mes");
                        if (meses != 1) {
                            mensaje.append("es");
                        }

                        // Añadir "y" si hay días
                        if (dias > 0) {
                            mensaje.append(" y ");
                        }
                    }
                    // Añadir días
                    if (dias > 0 || (años == 0 && meses == 0)) {
                        mensaje.append(dias);
                        mensaje.append(" día");
                        if (dias != 1) {
                            mensaje.append("s");
                        }
                    }
                    mensaje.append(" de edad.");
                    out.println("<p>" + mensaje.toString() + "</p>");
                }
            } else {
                out.println("<p>Introduzca un nombre y una fecha de nacimiento válidos.</p>");
            }
        %>

        <p><a href="<%=request.getContextPath()%>">Menú</a></p>
    </body>
</html>