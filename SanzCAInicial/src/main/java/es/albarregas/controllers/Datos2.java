package es.albarregas.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Enumeration;
import java.util.Map;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author alfon
 */
@WebServlet(name = "Datos2", urlPatterns = {"/Datos2"})
public class Datos2 extends HttpServlet {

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
        doPost(request, response);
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
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Servlet Datos2</title>");
        out.println("</head>");
        out.println("<body>");
        out.println("<h1>El Servlet Datos2 est&aacute; " + request.getContextPath() + "</h1>");
        out.println("<h2>Llamada realizada por el método " + request.getMethod() + "</h2>");

        // Obtener los parámetros del formulario
        String nombre = request.getParameter("Nombre");
        String apellidos = request.getParameter("Apellidos");
        String fechaNacimiento = request.getParameter("Fecha_nacimiento");

        // Formatos de fecha
        SimpleDateFormat formatoFechaEntrada = new SimpleDateFormat("yyyy-MM-dd");
        SimpleDateFormat formatoFechaSalida = new SimpleDateFormat("dd-MM-yyyy");

        // Procesar los parámetros
        if (request.getParameter("Enumeration") != null) {
            // Método usando getParameterNames
            Enumeration<String> parametros = request.getParameterNames();
            while (parametros.hasMoreElements()) {
                String paramNombre = parametros.nextElement();
                if (!paramNombre.equals("Enumeration")) {
                    String[] valores = request.getParameterValues(paramNombre);
                    if (valores.length == 1) {
                        if (paramNombre.equals("Fecha_nacimiento")) {
                            Date fecha = formatoFechaEntrada.parse(valores[0]);
                            out.println("<p>" + paramNombre + ": " + formatoFechaSalida.format(fecha) + "</p>");
                        } else {
                            out.println("<p>" + paramNombre + ": " + valores[0] + "</p>");
                        }
                    } else {
                        out.println("<p>" + paramNombre + "</p>");
                        out.println("<ul>");
                        for (String valor : valores) {
                            out.println("<li>" + valor + "</li>");
                        }
                        out.println("</ul>");
                    }
                }
            }
        } else {
            // Método usando getParameterMap
            Map<String, String[]> parameterMap = request.getParameterMap();
            for (Map.Entry<String, String[]> entry : parameterMap.entrySet()) {
                String paramNombre = entry.getKey();
                String[] valores = entry.getValue();
                if (!paramNombre.equals("Map")) {
                    if (valores.length == 1) {
                        if (paramNombre.equals("Fecha_nacimiento")) {
                            Date fecha = formatoFechaEntrada.parse(valores[0]);
                            out.println("<p>" + paramNombre + ": " + formatoFechaSalida.format(fecha) + "</p>");
                        } else {
                            out.println("<p>" + paramNombre + ": " + valores[0] + "</p>");
                        }
                    } else {
                        out.println("<p>" + paramNombre + "</p>");
                        out.println("<ul>");
                        for (String valor : valores) {
                            out.println("<li>" + valor + "</li>");
                        }
                        out.println("</ul>");
                    }
                }
            }
        }

        out.println("<h3><a href='.'>Volver</a></h3>");
        out.println("</body>");
        out.println("</html>");
    }   catch (ParseException ex) {
            Logger.getLogger(Datos2.class.getName()).log(Level.SEVERE, null, ex);
        }}
    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
