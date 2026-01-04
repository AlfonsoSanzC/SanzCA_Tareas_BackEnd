<%@page import="java.net.URLEncoder"%>
<%@page import="java.net.URLDecoder"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    StringBuilder mensaje = new StringBuilder();
    String accion = request.getParameter("accion");
    String nombreCookie = request.getParameter("nombreCookie");
    Cookie[] cookies = request.getCookies();

    if (accion != null && !accion.equals("Índice")) {
        if (nombreCookie != null && !nombreCookie.isEmpty()) {
            Cookie cookie = null;

            if (cookies != null) {
                for (Cookie c : cookies) {
                    if (c.getName().equals(nombreCookie)) {
                        cookie = c;
                        break;
                    }
                }
            }
            if ("Crear".equals(accion)) {
                if (cookie == null) {
                    cookie = new Cookie(nombreCookie, URLEncoder.encode(request.getParameter("valorCookie"), "UTF-8"));
                    cookie.setMaxAge(60 * 60);
                    response.addCookie(cookie);
                    mensaje.append("Cookie creada con nombre: <strong>").append(nombreCookie)
                           .append("</strong> y contenido: <strong>").append(request.getParameter("valorCookie")).append("</strong>");
                } else {
                    mensaje.append("La cookie ").append(nombreCookie).append(" ya existe");
                }
            } else if ("Modificar".equals(accion)) {
                if (cookie != null) {
                    cookie.setValue(URLEncoder.encode(request.getParameter("valorCookie"), "UTF-8"));
                    response.addCookie(cookie);
                    mensaje.append("Cookie modificada: ").append(nombreCookie);
                } else {
                    mensaje.append("La cookie ").append(nombreCookie).append(" no existe");
                }
            } else if ("Eliminar".equals(accion)) {
                if (cookie != null) {
                    cookie.setMaxAge(0);
                    response.addCookie(cookie);
                    mensaje.append("Cookie eliminada: ").append(nombreCookie);
                } else {
                    mensaje.append("La cookie ").append(nombreCookie).append(" no existe");
                }
            }
        } else if ("Mostrar".equals(accion)) {
            if (cookies != null && cookies.length > 0) {
                mensaje.append("Cookies existentes:<br>");
                for (Cookie c : cookies) {
                    mensaje.append("Nombre: ").append(c.getName())
                           .append(", Valor: ").append(URLDecoder.decode(c.getValue(), "UTF-8")).append("<br>");
                }
            } else {
                mensaje.append("No hay cookies para mostrar");
            }
        } else {
            mensaje.append("El nombre de la cookie es necesario para esta acción");
        }
    } else {
        mensaje.append("Acción no especificada");
    }
    
    //Codificar el mensaje
    String mensajeCodificado = URLEncoder.encode(mensaje.toString(), "UTF-8");
    response.sendRedirect("menuCookie.jsp?mensaje=" + mensajeCodificado);
%>
