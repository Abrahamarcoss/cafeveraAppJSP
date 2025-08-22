<%-- 
    Document   : logout
    Created on : 18/08/2025, 01:57:20 AM
    Author     : Usuario TFJA
--%>

<%@ page session="true" %>
<%
    session.invalidate(); // Cierra sesión
    response.sendRedirect("login.jsp"); // Regresa al login
%>
