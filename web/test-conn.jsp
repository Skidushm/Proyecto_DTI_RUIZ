<%@ page contentType="text/plain; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
Conectando...
<%
try {
  Class.forName("com.mysql.cj.jdbc.Driver");
  try (Connection c = DriverManager.getConnection(
      "jdbc:mysql://localhost:3306/restaurante_Ruiz?useSSL=false&serverTimezone=UTC",
      "root","")) {
    out.println("\nOK: conexión establecida. Catalog: " + c.getCatalog());
  }
} catch (Throwable t) {
  out.println("\nERROR: " + t.getClass().getName() + " - " + t.getMessage());
  t.printStackTrace(new java.io.PrintWriter(out));
}
%>
