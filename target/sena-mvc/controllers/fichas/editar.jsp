<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.FichaController, sena.dao.ProgramaDAO" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    FichaController controller = new FichaController();
    String resultado = controller.obtenerPorId(id);
    
    if ("notfound".equals(resultado)) {
        response.sendRedirect(request.getContextPath() + "/controllers/fichas/listar.jsp");
        return;
    }
    
    request.setAttribute("ficha", controller.getFicha());
    request.setAttribute("programas", new ProgramaDAO().listar());
    request.setAttribute("titulo", "Editar Ficha - Sistema SENA MVC");
    
    RequestDispatcher dispatcher = request.getRequestDispatcher("/views/fichas/editar.jsp");
    dispatcher.forward(request, response);
%>
