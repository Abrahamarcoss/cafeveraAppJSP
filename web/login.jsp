<%-- 
    Document   : login
    Created on : 18/08/2025, 01:26:11 AM
    Author     : Usuario TFJA
--%>

<<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<html>
<head>
    <title>Login Cafevera</title>
</head>
<body>
<h2>Login Cafevera</h2>

<%
    String error = "";
    if(request.getMethod().equalsIgnoreCase("POST")){
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cafevera_db","root","");
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM usuarios WHERE username='"+user+"' AND password='"+pass+"'");
            if(rs.next()){
                session.setAttribute("usuario", user); // Guardar usuario en sesión
                response.sendRedirect("index.jsp"); // Redirigir al panel
            } else {
                error = "Usuario o contraseña incorrecta";
            }
        } catch(Exception e){
            error = "Error: "+e;
        } finally{
            try{ if(rs!=null) rs.close(); if(stmt!=null) stmt.close(); if(con!=null) con.close(); } catch(Exception e){}
        }
    }
%>

<form method="post">
    Usuario: <input type="text" name="username" required><br>
    Contraseña: <input type="password" name="password" required><br>
    <input type="submit" value="Ingresar">
</form>
<p style="color:red;"><%= error %></p>
</body>
</html>
