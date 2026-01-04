<%-- 
    Document   : calculadora
    Created on : 3 oct. 2024, 13:20:46
    Author     : alfon
--%>

<%@page import="java.util.Calendar"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="java.text.SimpleDateFormat, java.util.Date" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/estilos.css">
        <title>Calculadora</title>
        <!-- función js para limpiar todo en la calculadora -->
        <script>
            function limpiarTodo() {
                document.getElementById("calculadoraForm").reset();
                document.getElementById("resultado").innerHTML = "";
                document.getElementById("error").innerHTML = "";
                document.getElementById("operando1").value = "";
                document.getElementById("operando2").value = "";
            }
        </script>
    </head>
    <body class="pagina_form">
        <h1>Calculadora</h1>

        <%
            SimpleDateFormat formateador = new SimpleDateFormat("EEEE 'de' MMMM 'de' yyyy");
        %>

        <p><%= formateador.format(new Date())%></p>

        <%
            String operando1Str = request.getParameter("operando1");
            String operando2Str = request.getParameter("operando2");
            int operando1 = 0;
            int operando2 = 0;
            String signo = null;
            int resultado = 0;
            boolean error = false;
            String mensaje = "";

            if (request.getParameter("enviar") != null) {
                try {
                    operando1 = Integer.parseInt(operando1Str);
                    operando2 = Integer.parseInt(operando2Str);
                    String operacion = request.getParameter("operacion");

                    switch (operacion) {
                        case "suma":
                            resultado = operando1 + operando2;
                            signo = "+";
                            break;
                        case "resta":
                            resultado = operando1 - operando2;
                            signo = "-";
                            break;
                        case "producto":
                            resultado = operando1 * operando2;
                            signo = "*";
                            break;
                        case "division":
                            if (operando2 == 0) {
                                error = true;
                                mensaje = "Se está intentando dividir por 0.";
                            } else {
                                resultado = operando1 / operando2;
                                signo = "/";
                            }
                            break;
                    }
                } catch (NumberFormatException e) {
                    mensaje = "Algún dato de entrada no es un número válido";
                    error = true;
                }
            }
        %>

        <div id="resultado">
            <% if (request.getParameter("enviar") != null && !error) {%>
            <h2 class="operando">Resultado: <%= operando1 + " " + signo + " " + operando2 + " = " + resultado%></h2>
            <% } %>
        </div>

        <div id="error">
            <% if (error) {%>
            <h2 class="error"><%= mensaje%></h2>
            <% }%>
        </div>

        <form id="calculadoraForm" action="calculadora.jsp" method="post">
            <table>
                <tr>
                    <td>Primer número:</td>
                    <td><input type="text" id="operando1" name="operando1" value="<%= operando1Str != null ? operando1Str : ""%>"></td>
                </tr>
                <tr>
                    <td>Segundo número:</td>
                    <td><input type="text" id="operando2" name="operando2" value="<%= operando2Str != null ? operando2Str : ""%>"></td>
                </tr>
                <tr>
                    <td>Operación:</td>
                    <td>
                        <input type="radio" name="operacion" value="suma" checked> Sumar
                        <input type="radio" name="operacion" value="resta"> Restar
                        <input type="radio" name="operacion" value="producto"> Multiplicar
                        <input type="radio" name="operacion" value="division"> Dividir
                    </td>
                </tr>

                <tr>
                    <td colspan="2">
                        <input type="submit" name="enviar" value="Enviar" style="margin-right: 10px;">
                        <input type="button" value="Limpiar" onclick="limpiarTodo()" style="margin-right: 10px;">
                        <br><br>
                        <a href="<%=request.getContextPath()%>">Menú principal</a>
                    </td>
                </tr
            </table>
        </form>
    </body>
</html>
