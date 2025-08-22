<%-- 
    Document   : ventas
    Created on : 18/08/2025, 01:05:18 AM
    Author     : Usuario TFJA
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    // Variables Java separadas
    String url = "jdbc:mysql://localhost:3306/cafevera_db";
    String user = "root";
    String pass = "";

    Connection con = null;
    Statement stmtClientes = null;
    Statement stmtProductos = null;
    Statement stmtVentas = null;
    ResultSet rsClientes = null;
    ResultSet rsProductos = null;
    ResultSet rsVentas = null;

    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection(url, user, pass);

        stmtClientes = con.createStatement();
        stmtProductos = con.createStatement();
        stmtVentas = con.createStatement();

        // Insertar venta si hay datos del formulario
        String clienteId = request.getParameter("cliente");
        String productoId = request.getParameter("producto");
        String cantidad = request.getParameter("cantidad");

        if(clienteId != null && productoId != null && cantidad != null){
            ResultSet precioRS = stmtProductos.executeQuery("SELECT precio FROM productos WHERE id="+productoId);
            double total = 0;
            if(precioRS.next()){
                total = precioRS.getDouble("precio") * Integer.parseInt(cantidad);
            }
            precioRS.close();

            stmtVentas.executeUpdate("INSERT INTO ventas(id_cliente,id_producto,cantidad,total) VALUES("
                    + clienteId + "," + productoId + "," + cantidad + "," + total + ")");
        }

        rsClientes = stmtClientes.executeQuery("SELECT * FROM clientes");
        rsProductos = stmtProductos.executeQuery("SELECT * FROM productos");
        rsVentas = stmtVentas.executeQuery(
                "SELECT v.id, c.nombre as cliente, p.nombre as producto, v.cantidad, v.total, v.fecha " +
                "FROM ventas v " +
                "JOIN clientes c ON v.id_cliente = c.id " +
                "JOIN productos p ON v.id_producto = p.id"
        );
    } catch(Exception e){
        out.println("Error: "+e);
    }
%>

<html>
<head>
    <title>Ventas Cafevera</title>
</head>
<body>
<h2>Registrar Venta</h2>

<form method="post">
    Cliente:
    <select name="cliente" required>
        <%
            while(rsClientes.next()){
        %>
        <option value="<%= rsClientes.getInt("id") %>"><%= rsClientes.getString("nombre") %></option>
        <%
            }
        %>
    </select>

    Producto:
    <select name="producto" required>
        <%
            while(rsProductos.next()){
        %>
        <option value="<%= rsProductos.getInt("id") %>"><%= rsProductos.getString("nombre") %> - $<%= rsProductos.getDouble("precio") %></option>
        <%
            }
        %>
    </select>

    Cantidad:
    <input type="number" name="cantidad" min="1" required>
    <input type="submit" value="Registrar Venta">
</form>

<h3>Ventas Registradas</h3>
<table border="1">
    <tr>
        <th>ID</th><th>Cliente</th><th>Producto</th><th>Cantidad</th><th>Total</th><th>Fecha</th>
    </tr>
    <%
        while(rsVentas.next()){
    %>
    <tr>
        <td><%= rsVentas.getInt("id") %></td>
        <td><%= rsVentas.getString("cliente") %></td>
        <td><%= rsVentas.getString("producto") %></td>
        <td><%= rsVentas.getInt("cantidad") %></td>
        <td>$<%= rsVentas.getDouble("total") %></td>
        <td><%= rsVentas.getTimestamp("fecha") %></td>
    </tr>
    <%
        }
        // Cerrar conexiones
        try{ if(rsClientes!=null) rsClientes.close(); if(rsProductos!=null) rsProductos.close(); if(rsVentas!=null) rsVentas.close();
             if(stmtClientes!=null) stmtClientes.close(); if(stmtProductos!=null) stmtProductos.close(); if(stmtVentas!=null) stmtVentas.close();
             if(con!=null) con.close(); } catch(Exception e){}
    %>
</table>
</body>
</html>
