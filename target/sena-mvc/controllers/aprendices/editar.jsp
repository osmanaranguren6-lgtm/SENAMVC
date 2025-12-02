<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.AprendizController, sena.dao.FichaDAO" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    AprendizController controller = new AprendizController();
    String resultado = controller.obtenerPorId(id);
    
    if ("notfound".equals(resultado)) {
        response.sendRedirect(request.getContextPath() + "/controllers/aprendices/listar.jsp");
        return;
    }
    
    request.setAttribute("aprendiz", controller.getAprendiz());
    request.setAttribute("fichas", new FichaDAO().listar());
    request.setAttribute("titulo", "Editar Aprendiz - Sistema SENA MVC");
    
    RequestDispatcher dispatcher = request.getRequestDispatcher("/views/aprendices/editar.jsp");
    dispatcher.forward(request, response);
%>
