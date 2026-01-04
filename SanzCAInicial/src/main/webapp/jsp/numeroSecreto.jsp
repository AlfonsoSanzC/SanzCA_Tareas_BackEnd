<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/estilos.css">
        <title>Número Secreto</title>
    </head>
    <body>
        <h1>Juego del número secreto</h1>
        <p>El ordenador "piensa" un número y tenemos que averiguarlo en la menor cantidad de intentos posibles.</p>

        <%
            StringBuilder intentos = null;
            int numeroOrdenador = 0;
            int numeroUsuario = 0;
            boolean acertado = false;
            String mensaje = "";

            if (request.getParameter("reiniciar") != null) {
                // Reiniciar variables
                intentos = new StringBuilder("cabecera#");
                numeroOrdenador = (int) (Math.floor(Math.random() * (100 - 1 + 1) + 1));
            } else if (request.getParameter("intentos") == null) {
                intentos = new StringBuilder("cabecera#");
                numeroOrdenador = (int) (Math.floor(Math.random() * (100 - 1 + 1) + 1));
            } else {
                intentos = new StringBuilder(request.getParameter("intentos"));
                numeroOrdenador = Integer.parseInt(request.getParameter("numeroOrdenador"));
            }

            // Procesar intento del usuario
            if (request.getParameter("enviar") != null) {
                numeroUsuario = Integer.parseInt(request.getParameter("numero"));

                if (numeroUsuario == numeroOrdenador) {
                    mensaje = "Acertado";
                    intentos.append(numeroUsuario).append("-").append(mensaje).append("#");
                    acertado = true;
                } else if (numeroUsuario < numeroOrdenador) {
                    mensaje = "El que he pensado es mayor";
                    intentos.append(numeroUsuario).append("-").append(mensaje).append("#");
                } else {
                    mensaje = "El que he pensado es menor";
                    intentos.append(numeroUsuario).append("-").append(mensaje).append("#");
                }
            }
        %>

        <form action="numeroSecreto.jsp" method="post">
            <p>Introduce un número de 1 a 100:</p>
            <input type="number" name="numero" min="1" max="100" required/>
            <input type="submit" name="enviar" value="Comprobar"/>
            <input type="hidden" name="intentos" value="<%=intentos%>">
            <input type="hidden" name="numeroOrdenador" value="<%=numeroOrdenador%>">
        </form>

        <% if (intentos.length() > 9) { %>
        <table>
            <tr><th>Número</th><th>Mensaje</th></tr>
            <% 
                String[] intentosArray = intentos.toString().split("#");
                for (int i = 1; i < intentosArray.length; i++) {
                    String[] partes = intentosArray[i].split("-");
                    if (partes.length == 2) {
            %>
                <tr><td><%= partes[0] %></td><td><%= partes[1] %></td></tr>
            <% 
                    }
                } 
            %>
        </table>
        <% } %>

        <% if (acertado) { %>
        <p><strong>¡Felicidades! Has adivinado el número.</strong></p>
        <% } %>
        
        <br><br>
        <!-- Botón para reiniciar el juego -->
        <form action="numeroSecreto.jsp" method="post">
            <input type="hidden" name="reiniciar" value="true">
            <input type="submit" value="Reiniciar Juego">
        </form>

        <p><a href="<%= request.getContextPath() %>">Menú</a></p>
    </body>
</html>