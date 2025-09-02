<%--
  Created by IntelliJ IDEA.
  User: RNK
  Date: 02/09/2025
  Time: 17:25
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Filtro por Tipo - PreparedStatement</title>
</head>
<body>
<h1>Filtro de Medicamentos por Tipo (PreparedStatement)</h1>

<form method="get">
  <label>Seleccione Tipo:</label>
  <select name="tipo">
    <option value="1">Tableta</option>
    <option value="2">Jarabe</option>
    <option value="3">Inyectable</option>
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
    <th>Tipo</th>
  </tr>

  <%
    String url = "jdbc:mysql://localhost:3306/farmacia?useUnicode=true&characterEncoding=UTF-8";
    String user = "root";
    String pass = "";

    String codTipo = request.getParameter("tipo");

    if(codTipo != null && !codTipo.trim().isEmpty()) {
      // PREPAREDSTATEMENT - usando parámetros seguros
      String query = "SELECT m.CodMedicamento, m.descriptor, m.Presentacion, " +
              "m.stock, m.precioVentaUni, m.precioVentaPres, t.descriptor as tipo " +
              "FROM Medicamento m " +
              "INNER JOIN TipoMedic t ON m.CodTipoMed = t.CodTipoMed " +
              "WHERE m.CodTipoMed = ?";

      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, pass);
        PreparedStatement pstmt = con.prepareStatement(query);
        pstmt.setInt(1, Integer.parseInt(codTipo));
        ResultSet rs = pstmt.executeQuery();

        while(rs.next()) {
          int id = rs.getInt("CodMedicamento");
          String nombre = rs.getString("descriptor");
          String presentacion = rs.getString("Presentacion");
          int stock = rs.getInt("stock");
          double precioUni = rs.getDouble("precioVentaUni");
          double precioPres = rs.getDouble("precioVentaPres");
          String tipo = rs.getString("tipo");
  %>
  <tr>
    <td><%= id %></td>
    <td><%= nombre %></td>
    <td><%= presentacion %></td>
    <td><%= stock %></td>
    <td>S/. <%= precioUni %></td>
    <td>S/. <%= precioPres %></td>
    <td><%= tipo %></td>
  </tr>
  <%
        }
        con.close();
      } catch(ClassNotFoundException e) {
        out.println("<p style='color:red;'>Error: No se encontró el driver JDBC.</p>");
      } catch(SQLException e) {
        out.println("<p style='color:red;'>Error de base de datos: " + e.getMessage() + "</p>");
      } catch(NumberFormatException e) {
        out.println("<p style='color:red;'>Error: Valor de tipo inválido.</p>");
      }
    } else {
      out.println("<tr><td colspan='7' style='text-align:center;'>Seleccione un tipo para filtrar</td></tr>");
    }
  %>
</table>

</body>
</html>
