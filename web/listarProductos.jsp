<%-- 
    Document   : listarProductos
    Created on : 21 oct. 2025, 18:59:33
    Author     : zigas
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Producto" %>
<%
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
%>
<html>
<head>
    <title>Lista de Productos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <h2>Inventario de Productos</h2>
        <table class="table table-striped mt-3">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Precio</th>
                    <th>Cantidad</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="producto" items="${productos}">
                    <tr>
                        <td>${producto.id}</td>
                        <td>${producto.nombre}</td>
                        <td>$${producto.precio}</td>
                        <td>${producto.cantidad}</td>
                        <td>
                            <a href="EditarServlet?id=${producto.id}" class="btn btn-warning btn-sm">Editar</a>
                            <a href="EliminarServlet?id=${producto.id}" class="btn btn-danger btn-sm" 
                               onclick="return confirm('¿Está seguro de eliminar?')">Eliminar</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <a href="dashboard.jsp" class="btn btn-primary">Volver al Dashboard</a>
    </div>
</body>
</html>
