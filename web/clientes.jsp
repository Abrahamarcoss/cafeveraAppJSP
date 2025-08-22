<%-- 
    Document   : clientes
    Created on : 18/08/2025, 01:04:23 AM
    Author     : Usuario TFJA
--%>


<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Clientes Cafevera</title>
</head>
<body>
<h2>Listado de Clientes</h2>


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

        // Insertar cliente
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String telefono = request.getParameter("telefono");
        if(nombre != null && correo != null && telefono != null) {
            stmt.executeUpdate("INSERT INTO clientes(nombre, correo, telefono) VALUES('"+nombre+"','"+correo+"','"+telefono+"')");
        }

        rs = stmt.executeQuery("SELECT * FROM clientes");
%>

<table border="1">
    <tr>
        <th>ID</th><th>Nombre</th><th>Correo</th><th>Teléfono</th>
    </tr>
    <%
        while(rs.next()){
    %>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("nombre") %></td>
        <td><%= rs.getString("correo") %></td>
        <td><%= rs.getString("telefono") %></td>
    </tr>
    <% } %>
</table>

<h3>Agregar Cliente</h3>
<form method="post">
    Nombre: <input type="text" name="nombre" required><br>
    Correo: <input type="email" name="correo" required><br>
    Teléfono: <input type="text" name="telefono" required><br>
    <input type="submit" value="Agregar Cliente">
</form>

<%
    } catch(Exception e){ out.print(e); }
    finally{
        try { if(rs!=null) rs.close(); if(stmt!=null) stmt.close(); if(con!=null) con.close(); } catch(Exception e){}
    }
%>
</body>
</html>
