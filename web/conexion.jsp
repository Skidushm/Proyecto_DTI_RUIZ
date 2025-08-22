<%@ page import="java.sql.*" %>
<%
Connection con = null;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/restaurante_Ruiz?useSSL=false&serverTimezone=UTC",
        "root",
        ""
    );
    // Guarda la conexión en sesión
    session.setAttribute("conexion", con);
    out.println("Conexión establecida.");
} catch (Exception e) {
    out.println("Error de conexión: " + e.getMessage());
}
%>
