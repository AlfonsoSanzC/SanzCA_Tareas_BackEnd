<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Recordar Usuario</title>
    <link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/css/estilos.css">
</head>
<body class="borderForm">
    <%!
        //Comprobar que el usuario no sea null o esté vacío
    private boolean verificarCredenciales(String usuario, String contraseña) {
        return usuario != null && !usuario.isEmpty() && 
               contraseña != null && !contraseña.isEmpty();
    }
    %>

    <%
    String cookieName = "Usuario";
    Cookie[] cookies = request.getCookies();
    String usuarioGuardado = null;
    boolean usuarioRegistrado = false;

    if (cookies != null) {
        for (Cookie cookie : cookies) {
            if (cookie.getName().equals(cookieName)) {
                usuarioGuardado = cookie.getValue();
                usuarioRegistrado = true;
                break;
            }
        }
    }

    if (request.getMethod().equals("POST")) {
        String usuario = request.getParameter("usuario");
        String contraseña = request.getParameter("contra");
        String recordarUsuario = request.getParameter("recordarUsuario");

        boolean credencialesValidas = verificarCredenciales(usuario, contraseña);

        if (credencialesValidas) {
            usuarioRegistrado = true;

            if (recordarUsuario != null && recordarUsuario.equals("on")) {
                Cookie cookie = new Cookie(cookieName, usuario);
                cookie.setMaxAge(60 * 60 * 24 * 30); // 30 días
                response.addCookie(cookie);
            } else {
                Cookie cookie = new Cookie(cookieName, "");
                cookie.setMaxAge(0);
                response.addCookie(cookie);
            }
        }
    }
    %>

    <h1>Proceso de identificación</h1>

    <form action="" method="post">
    <div>
        <label for="usuario">Usuario:</label>
        <input type="text" id="usuario" name="usuario" value="<%= usuarioGuardado != null ? usuarioGuardado : "" %>" required>
    </div>
    <br><br>
    <div>
        <label for="contra">Contraseña:</label>
        <input type="password" id="contra" name="contra" required>
    </div>
    <br><br>
    <div class="recordarUsuario">
        <input type="checkbox" name="recordarUsuario" id="recordarUsuario" <%= !usuarioRegistrado ? "disabled" : "" %>>
        <label for="recordarUsuario"><strong>Recordar Usuario</strong></label>
    </div>
    <br><br>
    <div class="botones">
        <input type="submit" value="Iniciar Sesión">
        <input type="button" value="Inicio" onClick="location.href='<%=request.getContextPath()%>'">
    </div>
</form>
</body>
</html>