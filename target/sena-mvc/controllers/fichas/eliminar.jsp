<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.FichaController" %>
<%
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        FichaController controller = new FichaController();
        controller.eliminar(id);
        session.setAttribute("mensaje", controller.getMensaje());
        session.setAttribute("tipoMensaje", controller.getTipoMensaje());
    } catch (Exception e) {
        session.setAttribute("mensaje", "Error: " + e.getMessage());
        session.setAttribute("tipoMensaje", "danger");
    }
    response.sendRedirect(request.getContextPath() + "/controllers/fichas/listar.jsp");
%>
