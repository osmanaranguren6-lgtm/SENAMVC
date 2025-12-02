<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.ProgramaController" %>
<%
    // CONTROLADOR: Procesa la eliminación
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        
        ProgramaController controller = new ProgramaController();
        controller.eliminar(id);
        
        // Guardar mensaje en sesión
        session.setAttribute("mensaje", controller.getMensaje());
        session.setAttribute("tipoMensaje", controller.getTipoMensaje());
        
    } catch (Exception e) {
        session.setAttribute("mensaje", "Error: " + e.getMessage());
        session.setAttribute("tipoMensaje", "danger");
        e.printStackTrace();
    }
    
    // Redirigir a la lista
    response.sendRedirect(request.getContextPath() + "/controllers/programas/listar.jsp");
%>
