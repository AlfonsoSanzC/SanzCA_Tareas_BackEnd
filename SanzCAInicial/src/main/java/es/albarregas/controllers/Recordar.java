package es.albarregas.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * @author alfon
 */
@WebServlet(name = "Recordar", urlPatterns = {"/Recordar"})
public class Recordar extends HttpServlet {

    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        StringBuilder formulario = new StringBuilder();

        if (request.getParameter("primera") == null) {
            formulario.append("<!DOCTYPE html>")
                    .append("<html lang='es'>")
                    .append("<head>")
                    .append("<title>Formulario</title>")
                    .append("<meta charset='UTF-8'>")
                    .append("<meta name='viewport' content='width=device-width, initial-scale=1.0'>")
                    .append("<link rel='stylesheet' href='css/estilos.css'>")
                    .append("</head>")
                    .append("<body>")
                    .append("<h1>Entrada de datos</h1>")
                    .append("<form action='Recordar' method='post'>")
                    .append("<label><strong>Nombre: </strong></label>")
                    .append("<input type='text' name='Nombre' value='Nombre'><br><br>")
                    .append("<label><strong>Apellidos: </strong></label>")
                    .append("<input type='text' name='Apellidos' value='Apellidos'><br><br>")
                    .append("<label><strong>Fecha Nacimiento: </strong></label>")
                    .append("<input type='date' name='Fecha_nacimiento' value='Fecha_Nacimiento'/><br><br>")
                    .append("<label for='direccion'><strong>Dirección: </strong></label>")
                    .append("<input type='text' id='direccion' name='Direccion' placeholder='Introduce tu dirección' value='direccion'/><br><br>")
                    .append("<br><input type='submit' name='Enviar'/>")
                    .append("</form>")
                    .append("</body></html>");
        } else {
            formulario.append("<!DOCTYPE html>").append("<html lang='es'>").append("<head>")
            .append("<title>Segunda visita</title>").append("</head>").append("<body>")
            .append("<h1>Esta es tu segunda visita</h1>").append("<a href='Recordar'>Volver al formulario</a>")
            .append("</body></html>");
        }

        try (PrintWriter out = response.getWriter()) {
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
    PrintWriter out = response.getWriter();

    // Verificamos si todos los campos están llenos
    boolean error = false;
    String[] camposRequeridos = {"Nombre", "Apellidos", "Fecha_nacimiento", "Direccion"};
    for (String campo : camposRequeridos) {
        if (request.getParameter(campo) == null || request.getParameter(campo).trim().isEmpty()) {
            error = true;
            break;
        }
    }

    out.println("<!DOCTYPE html>");
    out.println("<html lang='es'>");
    out.println("<head>");
    out.println("<title>Resultado del Formulario</title>");
    out.println("<meta charset='UTF-8'>");
    out.println("<link rel='stylesheet' href='css/estilos.css'>");
    out.println("</head>");
    out.println("<body>");

    if (!error) {
        out.println("<h2>Datos introducidos por el usuario:</h2>");
        Map<String, String[]> campos = request.getParameterMap();
        for (Map.Entry<String, String[]> entrada : campos.entrySet()) {
            if (!entrada.getKey().startsWith("env")) {
                out.println("<p>" + entrada.getKey() + ": <strong>" + entrada.getValue()[0] + "</strong></p>");
            }
        }
    } else {
        out.println("<h2>Todos los campos son obligatorios</h2>");
        out.println("<h3>Campos introducidos:</h3>");
        
        out.println("<form action='Recordar' method='post'>");
        Map<String, String[]> campos = request.getParameterMap();
        for (Map.Entry<String, String[]> entrada : campos.entrySet()) {
            if (!entrada.getKey().startsWith("env")) {
                String valor = entrada.getValue()[0];
                if (valor != null && !valor.trim().isEmpty()) {
                    out.println("<p>" + entrada.getKey() + ": <strong>" + valor + "</strong></p>");
                }
                out.println("<input type='hidden' name='" + entrada.getKey() + "' value='" + valor + "'>");
            }
        }
        out.println("</form>");
    }

    out.println("<br><a href='Recordar'>Volver al formulario inicial</a>");
    out.println("</body></html>");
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
