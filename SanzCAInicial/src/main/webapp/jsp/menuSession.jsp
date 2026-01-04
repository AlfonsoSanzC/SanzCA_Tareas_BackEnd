<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="es.albarregas.beans.Usuario"%>
<%@ page import="java.text.SimpleDateFormat"%>

<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/estilos.css">
        <title>Sesiones</title>
    </head>
    <body>
        <form action="controlSession.jsp" method="post">
            <div id="contenido" class="borderForm">
                <h2>Control de Sesiones</h2>
                <table>
                    <tr>
                        <td><label for="nombre">Nombre del atributo de sesi&oacute;n</label></td>
                        <td><input type="text" name="nombreAtributo" id="nombre" /></td>
                    </tr>
                    <tr>
                        <td><label for="nb">Nombre</label></td>
                        <td><input type="text" name="nombre" id="nb" /></td>
                    </tr>
                    <tr>
                        <td><label for="fn">Fecha de nacimiento</label></td>
                        <td><input type="date" name="fechaNac" id="fn" /></td>
                    </tr>
                    <tr>
                        <td><label for="sl">Salario</label></td>
                        <td><input type="text" name="salario" id="sl" /></td>
                    </tr>
                    <tr>
                        <td></td>
                    </tr>
                    <tr>
                        <td><input type="submit" name="enviar" value="Crear" /></td>
                        <td><input type="submit" name="enviar" value="Visualizar" /></td>
                        <td><input type="submit" name="enviar" value="Modificar" /></td>
                        <td><input type="submit" name="enviar" value="Eliminar" /></td>
                        <td><input type="submit" name="enviar" value="Inicio" /></td>
                    </tr>
                    <tr>
                        <td></td>
                    </tr>
                    <tr>
                        <td>
                            <%= (request.getSession().getAttribute("mensaje") != null)?request.getSession().getAttribute("mensaje"):"" %>
                        </td>
                    </tr>
                </table>
            </div>
        </form>
    </body>
</html>