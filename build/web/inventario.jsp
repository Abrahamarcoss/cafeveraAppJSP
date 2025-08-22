<%-- 
    Document   : inventario
    Created on : 18/08/2025, 01:04:51 AM
    Author     : Usuario TFJA
--%>

<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Inventario Cafevera</title>
</head>
<body>
<h2>Listado de Productos</h2>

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

        // Insertar producto
        String nombre = request.getParameter("nombre");
        String precio = request.getParameter("precio");
        String stock = request.getParameter("stock");
        if(nombre != null && precio != null && stock != null) {
            stmt.executeUpdate("INSERT INTO productos(nombre, precio, stock) VALUES('"+nombre+"',"+precio+","+stock+")");
        }

        rs = stmt.executeQuery("SELECT * FROM productos");
%>

<table border="1">
    <tr>
        <th>ID</th><th>Nombre</th><th>Precio</th><th>Stock</th>
    </tr>
    <%
        while(rs.next()){
    %>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("nombre") %></td>
        <td><%= rs.getDouble("precio") %></td>
        <td><%= rs.getInt("stock") %></td>
    </tr>
    <% } %>
</table>

<h3>Agregar Producto</h3>
<form method="post">
    Nombre: <input type="text" name="nombre" required><br>
    Precio: <input type="number" step="0.01" name="precio" required><br>
    Stock: <input type="number" name="stock" required><br>
    <input type="submit" value="Agregar Producto">
</form>

<%
    } catch(Exception e){ out.print(e); }
    finally{
        try { if(rs!=null) rs.close(); if(stmt!=null) stmt.close(); if(con!=null) con.close(); } catch(Exception e){}
    }
%>
</body>
</html>
