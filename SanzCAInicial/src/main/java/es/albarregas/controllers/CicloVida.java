package es.albarregas.controllers;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class CicloVida extends HttpServlet {

    @Override
    public void init() throws ServletException {
        super.init();
        System.out.println("Estoy en el método init");
    }

    @Override
    protected void service(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        System.out.println("Estoy en el método service");
        super.service(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet CicloVida</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CicloVida at " + request.getContextPath() + "</h1>");
            out.println("<p>El servlet ha pasado por los métodos del ciclo de vida.</p>");
            out.println("<p>Para ver el ejercicio mirar la consola TomCat Apache en NetBeans");
            out.println("</body>");
            out.println("</html>");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

    @Override
    public void destroy() {
        System.out.println("Estoy en el método destroy");
    }
    
}