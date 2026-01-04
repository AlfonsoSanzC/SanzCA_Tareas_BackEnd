package es.albarregas.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Enumeration;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "CabeceraPeticion", urlPatterns = {"/CabeceraPeticion"})
public class CabeceraPeticion extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Cabeceras de Petición</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Cabeceras de Petición</h1>");
            
            Enumeration<String> headerNames = request.getHeaderNames();
            if (headerNames != null) {
                out.println("<ul>");
                while (headerNames.hasMoreElements()) {
                    String headerName = headerNames.nextElement();
                    String headerValue = request.getHeader(headerName);
                    out.println("<li><strong>" + headerName + ":</strong> " + headerValue + "</li>");
                }
                out.println("</ul>");
            }
            out.println("<h3><a href='.'>Volver</a></h3>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Manejo de solicitudes POST si es necesario
    }

    @Override
    public String getServletInfo() {
        return "Servlet que muestra las cabeceras de la petición HTTP";
    }
}