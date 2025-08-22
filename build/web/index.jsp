<%-- 
    Document   : index
    Created on : 18/08/2025, 01:04:07 AM
    Author     : Usuario TFJA
--%>
<%@ page session="true" %>
<%
    if(session.getAttribute("usuario") == null){
        response.sendRedirect("login.jsp"); // Si no hay sesión, vuelve al login
    }
%>
<html>
<head><title>Panel Cafevera</title></head>
<body>
<h2>Bienvenido al Panel Administrativo, <%= session.getAttribute("usuario") %></h2>
<p><a href="ventas.jsp">Ir a Ventas</a></p>
<p><a href="logout.jsp">Cerrar sesión</a></p>
</body>
</html>

<html>
<head>
    <title>Cafevera - Panel Administrativo</title>
    <style>
        body { font-family: Arial; margin: 0; background: #f2f2f2; }
        header {
            background: #6f4e37; color: white; padding: 20px; text-align: center;
        }
        nav { background: #50342a; padding: 10px; display: flex; justify-content: center; }
        nav a {
            color: white; text-decoration: none; margin: 0 15px; font-weight: bold; padding: 8px 15px; border-radius: 5px;
        }
        nav a:hover { background: #6f4e37; }
        .container { display: flex; flex-wrap: wrap; justify-content: center; margin: 20px; }
        .card {
            background: white; width: 250px; margin: 15px; padding: 20px;
            border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.2);
            text-align: center; transition: transform 0.2s;
        }
        .card:hover { transform: scale(1.05); }
        .card h3 { margin-bottom: 15px; color: #6f4e37; }
        .card a {
            display: inline-block; padding: 10px 20px; background: #6f4e37;
            color: white; text-decoration: none; border-radius: 5px;
        }
        .card a:hover { background: #50342a; }
    </style>
</head>
<body>
<header>
    <h1>Bienvenido al Panel Administrativo de Cafevera</h1>
</header>

<nav>
    <a href="clientes.jsp">Clientes</a>
    <a href="proveedores.jsp">Proveedores</a>
    <a href="inventario.jsp">Inventario</a>
    <a href="nomina.jsp">Nómina</a>
    <a href="ventas.jsp">Ventas</a>
</nav>

<div class="container">
    <div class="card">
        <h3>Clientes</h3>
        <p>Gestiona toda la información de tus clientes</p>
        <a href="clientes.jsp">Ir</a>
    </div>
    <div class="card">
        <h3>Proveedores</h3>
        <p>Controla los datos de tus proveedores</p>
        <a href="proveedores.jsp">Ir</a>
    </div>
    <div class="card">
        <h3>Inventario</h3>
        <p>Revisa y agrega productos de la cafetería</p>
        <a href="inventario.jsp">Ir</a>
    </div>
    <div class="card">
        <h3>Nómina</h3>
        <p>Administra empleados y salarios</p>
        <a href="nomina.jsp">Ir</a>
    </div>
    <div class="card">
        <h3>Ventas</h3>
        <p>Registra y consulta ventas realizadas</p>
        <a href="ventas.jsp">Ir</a>
    </div>
</div>
</body>
</html>

