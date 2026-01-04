<%@page import="java.util.Enumeration"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="es.albarregas.beans.Usuario" %>
<%@page import="java.text.SimpleDateFormat" %>

<%
    StringBuilder mensaje = new StringBuilder();
    StringBuilder url = new StringBuilder("menuSession.jsp");
    String nombreAtributo = request.getParameter("nombreAtributo");
    SimpleDateFormat parseador = new SimpleDateFormat("yyyy-MM-dd");
    SimpleDateFormat formateador = new SimpleDateFormat("dd 'de' MMMM 'de' yyyy");

    String accion = request.getParameter("enviar");
    if (accion != null && accion.equals("Inicio")) {
        url.replace(0, url.length(), request.getContextPath());
    } else {

        if (nombreAtributo != null && !nombreAtributo.isEmpty()) {
            Usuario usuarioSesion = (Usuario) request.getSession().getAttribute(nombreAtributo);
            switch (accion) {
                case "Crear":
                    if (usuarioSesion == null) {
                        Enumeration<String> controles = request.getParameterNames();
                        boolean camposVacios = false;
                        while (controles.hasMoreElements() && !camposVacios) {
                            String nombreControl = controles.nextElement();
                            if (request.getParameter(nombreControl).isEmpty()) {
                                camposVacios = true;
                            }
                        }

                        if (!camposVacios) {
                            Usuario usuario = new Usuario();
                            usuario.setNombre(request.getParameter("nombre"));
                            usuario.setfechaNac(parseador.parse(request.getParameter("fechaNac")));
                            try {
                                double salarioInput = Double.parseDouble(request.getParameter("salario"));
                                usuario.setSalario(salarioInput);
                                request.getSession().setAttribute(nombreAtributo, usuario);
                                mensaje.append("Se creó el atributo de sesión: ").append(nombreAtributo).append(" con los siguientes datos: <ul>").
                                        append("<li>Nombre: ").append(usuario.getNombre()).append("</li>").
                                        append("<li>Fecha de nacimiento: ").append(formateador.format(usuario.getfechaNac())).append("</li>").
                                        append("<li>Salario: ").append(usuario.getSalario()).append("</li></ul>");
                            } catch (NumberFormatException ex) {
                                mensaje.append("El salario ingresado no es un número válido.");
                            }
                        } else {
                            mensaje.append("Todos los datos del usuario son obligatorios.");
                        }
                    } else {
                        mensaje.append("El atributo de sesión ").append(nombreAtributo).append(" ya existe.");
                    }
                    break;

                case "Visualizar":
                    if (usuarioSesion != null) {
                        mensaje.append("El atributo de sesión ").append(nombreAtributo).append(" contiene los siguientes datos: <ul>").
                                append("<li>Nombre: ").append(usuarioSesion.getNombre()).append("</li>").
                                append("<li>Fecha de nacimiento: ").append(formateador.format(usuarioSesion.getfechaNac())).append("</li>").
                                append("<li>Salario: ").append(usuarioSesion.getSalario()).append("</li></ul>");
                    } else {
                        mensaje.append("El atributo de sesión ").append(nombreAtributo).append(" no existe.");
                    }
                    break;

                case "Modificar":
                    if (usuarioSesion != null) {
                        Enumeration<String> controles = request.getParameterNames();
                        boolean camposVacios = false;
                        while (controles.hasMoreElements() && !camposVacios) {
                            String nombreControl = controles.nextElement();
                            if (request.getParameter(nombreControl).isEmpty()) {
                                camposVacios = true;
                            }
                        }
                        if (!camposVacios) {
                            usuarioSesion.setNombre(request.getParameter("nombre"));
                            usuarioSesion.setfechaNac(parseador.parse(request.getParameter("fechaNac")));
                            try {
                                double nuevoSalario = Double.parseDouble(request.getParameter("salario"));
                                usuarioSesion.setSalario(nuevoSalario);
                                mensaje.append("Se actualizó el atributo de sesión ").append(nombreAtributo).append(".");
                            } catch (NumberFormatException ex) {
                                mensaje.append("El salario ingresado no es un número válido.");
                            }
                        } else {
                            mensaje.append("Todos los datos del usuario son obligatorios.");
                        }
                    } else {
                        mensaje.append("El atributo de sesión ").append(nombreAtributo).append(" no existe y no puede ser modificado.");
                    }
                    break;

                case "Eliminar":
                    if (usuarioSesion != null) {
                        request.getSession().removeAttribute(nombreAtributo);
                        mensaje.append("Se eliminó correctamente el atributo de sesión ").append(nombreAtributo).append(".");
                    } else {
                        mensaje.append("El atributo de sesión ").append(nombreAtributo).append(" no existe y no puede ser eliminado.");
                    }
                    break;

                default:
                    mensaje.append("Acción no reconocida.");
            }

        } else {
            mensaje.append("El campo Nombre del atributo de sesión es obligatorio.");
        }
    }
    request.getSession().setAttribute("mensaje", mensaje.toString());
    response.sendRedirect(url.toString());
%>