<%--
  Created by IntelliJ IDEA.
  User: RNK
  Date: 02/09/2025
  Time: 17:26
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Filtro por Especialidad - CallableStatement</title>
</head>
<body>
<h1>Filtro de Medicamentos por Especialidad (CallableStatement)</h1>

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
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(url, user, pass);

                // CALLABLESTATEMENT - llamando al procedimiento almacenado
                CallableStatement cstmt = con.prepareCall("{call sp_FiltrarPorEspecialidad(?)}");
                cstmt.setInt(1, Integer.parseInt(codEspec));
                ResultSet rs = cstmt.executeQuery();

                while(rs.next()) {
                    int id = rs.getInt("CodMedicamento");
                    String nombre = rs.getString("descriptor");
                    String presentacion = rs.getString("Presentacion");
                    int stock = rs.getInt("stock");
                    double precioUni = rs.getDouble("precioVentaUni");
                    double precioPres = rs.getDouble("precioVentaPres");
                    int espCod = rs.getInt("CodEspec");

                    // Para mostrar el nombre de la especialidad necesitaríamos otra consulta
                    // Por simplicidad mostramos el código, o podrías modificar el stored procedure
                    String esp = "Especialidad " + espCod;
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
            } catch(NumberFormatException e) {
                out.println("<p style='color:red;'>Error: Valor de especialidad inválido.</p>");
            }
        } else {
            out.println("<tr><td colspan='7' style='text-align:center;'>Seleccione una especialidad para filtrar</td></tr>");
        }
    %>
</table>

</body>
</html>