<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.DecimalFormat"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/estilos.css">
        <title>Resultado Monedero</title>
    </head>
    <body class="pagina_form">
        <%
            if (request.getMethod().equals("POST")) {
                double precio = Double.parseDouble(request.getParameter("precio"));
                double entregado = Double.parseDouble(request.getParameter("entregado"));
                double cambio = entregado - precio;
                DecimalFormat df = new DecimalFormat("#.##");

                out.println("<h2>Vueltas</h2>");
                out.println("<p>Total a devolver: " + df.format(cambio) + "€</p>");

                out.println("<div class='imagen-contenedor'>");
                double[] valores = {500, 200, 100, 50, 20, 10, 5, 2, 1, 0.5, 0.2, 0.1, 0.05, 0.02, 0.01};
                int index = 0;

                while (cambio > 0.001 && index < valores.length) {
                    double valor = valores[index];
                    while (cambio >= valor) {
                        String nombreImagen = valor >= 1 ? Integer.toString((int) valor) : df.format(valor).replace(",", "").replace(".", "");
                        out.println("<img src='" + request.getContextPath() + "/img/" + nombreImagen + ".jpg' alt='" + valor + "€' class='moneda-imagen'>");
                        cambio -= valor;
                        cambio = Math.round(cambio * 100.0) / 100.0; // Redondeo
                    }
                    index++;
                }
                out.println("</div>");
            } else {
                out.println("<p>Se tienen que rellenar los campos.</p>");
            }
        %>

        <br>
        <input type="button" value="Volver" onclick="history.back()">
        <input type="button" value="Inicio" onClick="location.href = '<%=request.getContextPath()%>'">
    </body>
</html>