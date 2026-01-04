package es.albarregas.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ValidadorFormulario", urlPatterns = {"/ValidadorFormulario"})
public class ValidadorFormulario extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            StringBuilder formulario = new StringBuilder();
            formulario.append("<!DOCTYPE html>").append("<html lang='es'>").append("<head>").append("<title>Formulario</title>")
                    .append("<meta charset='UTF-8'>").append("<meta name='viewport' content='width=device-width, initial-scale=1.0'>").append("<link rel='stylesheet' href='css/estilos.css'>")
                    .append("</head>").append("<body>").append("<h1>Entrada de datos</h1>").append("<form action='ValidadorFormulario' method='post'>")
                    .append("<label><strong>Nombre: </strong></label>").append("<input type='text' name='Nombre'><br><br>")
                    .append("<label><strong>Apellidos: </strong></label>").append("<input type='text' name='Apellidos'><br><br>").append("<label><strong>Fecha Nacimiento: </strong></label>")
                    .append("<input type='date' name='Fecha_nacimiento'/><br><br>").append("<div class='preferencias'>").append("<label><strong>Preferencias:</strong></label>");

            String[] preferencias = {"Musica", "Teatro", "Cine", "Videojuegos"};
            for (String pref : preferencias) {
                formulario.append("<div class='preferencia'>").append("<input type='checkbox' name='Preferencias' value='").append(pref).append("'>").append("<label for='").append(pref).append("'><strong>").append(pref).append("</strong></label>")
                        .append("</div>");
            }

            formulario.append("</div><br>").append("<label for='Sistemas operativos'><strong>Sistema Operativo</strong></label>").append("<select id='Sistemas operativos' name='Sistemas_operativos'>");

            String[] sistemasOperativos = {"Ninguno", "Windows", "Linux", "Macintosh", "Solaris"};
            for (String so : sistemasOperativos) {
                formulario.append("<option value='").append(so).append("'>").append(so).append("</option>");
            }

            formulario.append("</select><br><br>");

            String[] generos = {"Hombre", "Mujer", "Otro"};
            for (String genero : generos) {
                formulario.append("<input type='radio' name='Genero' value='").append(genero).append("' ").append(genero.equals("Hombre") ? "checked" : "").append(">")
                        .append("<label><strong>").append(genero).append("</strong></label>&nbsp;");
            }

            formulario.append("<br><input type='submit' name='Enviar'/></form>").append("</body></html>");

            out.println(formulario.toString());
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
   @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    response.setContentType("text/html;charset=UTF-8");
    try (PrintWriter out = response.getWriter()) {
        boolean camposFaltantes = false;

        String[] camposObligatorios = {"Nombre", "Apellidos", "Fecha_nacimiento", "Sistemas_operativos", "Genero"};

        for (String campo : camposObligatorios) {
            String valor = request.getParameter(campo);
            if (valor == null || valor.trim().isEmpty()) {
                camposFaltantes = true;
                break; 
            }
        }

        String[] preferencias = request.getParameterValues("Preferencias");
        if (preferencias == null || preferencias.length == 0) {
            camposFaltantes = true;
        }

        if (camposFaltantes) {
            out.println("<!DOCTYPE html><html><head><title>Error - Campos Obligatorios</title></head><body>");
            out.println("<h1>Error</h1>");
            out.println("<p>Todos los campos son obligatorios.</p>");
            out.println("<h3><a href='ValidadorFormulario'>Volver al formulario</a></h3>");
            out.println("</body></html>");
        } else {
            out.println("<!DOCTYPE html><html><head><title>Datos introducidos</title></head><body>");
            out.println("<h1>Datos introducidos por el usuario</h1>");

            Map<String, String[]> campos = request.getParameterMap();
            for (Map.Entry<String, String[]> entry : campos.entrySet()) {
                String paramNombre = entry.getKey();
                String[] valores = entry.getValue();

                if (!paramNombre.equals("Enviar")) {
                    out.print("<p><strong>");
                    out.print(paramNombre.replace("_", " "));
                    out.println(":</strong> ");
                    if (valores.length == 1) {
                        out.println(valores[0]);
                    } else {
                        out.println("<ul>");
                        for (String valor : valores) {
                            out.print("<li>");
                            out.print(valor);
                            out.println("</li>");
                        }
                        out.println("</ul>");
                    }
                    out.println("</p>");
                }
            }

            out.println("<h3><a href='ValidadorFormulario'>Volver al formulario</a></h3>");
            out.println("</body></html>");
        }
    }
}

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
