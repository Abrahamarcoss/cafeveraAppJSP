<%-- 
    Document   : nomina
    Created on : 18/08/2025, 01:05:04 AM
    Author     : Usuario TFJA
--%>

<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Nómina Cafevera</title>
</head>
<body>
<h2>Listado de Empleados</h2>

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

        // Insertar empleado
        String nombre = request.getParameter("nombre");
        String puesto = request.getParameter("puesto");
        String salario = request.getParameter("salario");
        if(nombre != null && puesto != null && salario != null) {
            stmt.executeUpdate("INSERT INTO empleados(nombre, puesto, salario, fecha_ingreso) VALUES('"+nombre+"','"+puesto+"',"+salario+", CURDATE())");
        }

        rs = stmt.executeQuery("SELECT * FROM empleados");
%>

<table border="1">
    <tr>
        <th>ID</th><th>Nombre</th><th>Puesto</th><th>Salario</th><th>Fecha Ingreso</th>
    </tr>
    <%
        while(rs.next()){
    %>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("nombre") %></td>
        <td><%= rs.getString("puesto") %></td>
        <td><%= rs.getDouble("salario") %></td>
        <td><%= rs.getDate("fecha_ingreso") %></td>
    </tr>
    <% } %>
</table>

<h3>Agregar Empleado</h3>
<form method="post">
    Nombre: <input type="text" name="nombre" required><br>
    Puesto: <input type="text" name="puesto" required><br>
    Salario: <input type="number" step="0.01" name="salario" required><br>
    <input type="submit" value="Agregar Empleado">
</form>

<%
    } catch(Exception e){ out.print(e); }
    finally{
        try { if(rs!=null) rs.close(); if(stmt!=null) stmt.close(); if(con!=null) con.close(); } catch(Exception e){}
    }
%>
</body>
</html>
