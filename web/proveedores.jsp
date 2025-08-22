<%-- 
    Document   : proveedores
    Created on : 18/08/2025, 01:04:37 AM
    Author     : Usuario TFJA
--%>

<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Proveedores Cafevera</title>
</head>
<body>
<h2>Listado de Proveedores</h2>

<%
    String url = "jdbc:mysql://localhost:3306/cafevera_db";
    String user = "root";
    String pass = "";
    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);
        stmt = con.createStatement();

        // Insertar proveedor
        String nombre = request.getParameter("nombre");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("correo");
        if(nombre != null && telefono != null && correo != null) {
            stmt.executeUpdate("INSERT INTO proveedores(nombre, telefono, email) VALUES('"+nombre+"','"+telefono+"','"+correo+"')");
        }

        rs = stmt.executeQuery("SELECT * FROM proveedores");
%>

<table border="1">
    <tr>
        <th>ID</th><th>Nombre</th><th>Teléfono</th><th>Email</th>
    </tr>
    <%
        while(rs.next()){
    %>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("nombre") %></td>
        <td><%= rs.getString("telefono") %></td>
        <td><%= rs.getString("email") %></td>
    </tr>
    <% } %>
</table>

<h3>Agregar Proveedor</h3>
<form method="post">
    Nombre: <input type="text" name="nombre" required><br>
    Teléfono: <input type="text" name="telefono" required><br>
    Correo: <input type="email" name="correo" required><br>
    <input type="submit" value="Agregar Proveedor">
</form>

<%
    } catch(Exception e){ out.print(e); }
    finally{
        try { if(rs!=null) rs.close(); if(stmt!=null) stmt.close(); if(con!=null) con.close(); } catch(Exception e){}
    }
%>
</body>
</html>
