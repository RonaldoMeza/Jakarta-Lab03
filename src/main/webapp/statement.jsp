<%--
  Created by IntelliJ IDEA.
  User: RNK
  Date: 02/09/2025
  Time: 17:09
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Filtro por Especialidad - Statement</title>
</head>
<body>
<h1>Filtro de Medicamentos por Especialidad (Statement)</h1>

<form method="get">
  <label>Seleccione Especialidad:</label>
  <select name="espec">
    <option value="1">Cardiología</option>
    <option value="2">Neurología</option>
    <option value="3">Pediatría</option>
  </select>
  <input type="submit" value="Filtrar">
</form>

<br>

<table border="1">
  <tr>
    <th>Código</th>
    <th>Medicamento</th>
    <th>Presentación</th>
    <th>Stock</th>
    <th>Precio Unitario</th>
    <th>Precio Presentación</th>
    <th>Especialidad</th>
  </tr>

  <%
    String url = "jdbc:mysql://localhost:3306/farmacia?useUnicode=true&characterEncoding=UTF-8";
    String user = "root";
    String pass = "";

    String codEspec = request.getParameter("espec");

    if(codEspec != null && !codEspec.trim().isEmpty()) {
      // STATEMENT - concatenando directamente el parámetro
      String query = "SELECT m.CodMedicamento, m.descriptor, m.Presentacion, " +
              "m.stock, m.precioVentaUni, m.precioVentaPres, e.descriptor as especialidad " +
              "FROM Medicamento m " +
              "INNER JOIN Especialidad e ON m.CodEspec = e.CodEspec " +
              "WHERE m.CodEspec = " + codEspec;

      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, pass);
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery(query);

        while(rs.next()) {
          int id = rs.getInt("CodMedicamento");
          String nombre = rs.getString("descriptor");
          String presentacion = rs.getString("Presentacion");
          int stock = rs.getInt("stock");
          double precioUni = rs.getDouble("precioVentaUni");
          double precioPres = rs.getDouble("precioVentaPres");
          String esp = rs.getString("especialidad");
  %>
  <tr>
    <td><%= id %></td>
    <td><%= nombre %></td>
    <td><%= presentacion %></td>
    <td><%= stock %></td>
    <td>S/. <%= precioUni %></td>
    <td>S/. <%= precioPres %></td>
    <td><%= esp %></td>
  </tr>
  <%
        }
        con.close();
      } catch(ClassNotFoundException e) {
        out.println("<p style='color:red;'>Error: No se encontró el driver JDBC.</p>");
      } catch(SQLException e) {
        out.println("<p style='color:red;'>Error de base de datos: " + e.getMessage() + "</p>");
      }
    } else {
      out.println("<tr><td colspan='7' style='text-align:center;'>Seleccione una especialidad para filtrar</td></tr>");
    }
  %>
</table>

</body>
</html>