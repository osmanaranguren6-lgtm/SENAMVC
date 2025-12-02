<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.ProgramaController" %>
<%
    // CONTROLADOR: Obtiene el programa a editar
    int id = Integer.parseInt(request.getParameter("id"));
    
    ProgramaController controller = new ProgramaController();
    String resultado = controller.obtenerPorId(id);
    
    if ("notfound".equals(resultado)) {
        response.sendRedirect(request.getContextPath() + "/controllers/programas/listar.jsp");
        return;
    }
    
    // Pasar datos a la vista
    request.setAttribute("programa", controller.getPrograma());
    request.setAttribute("titulo", "Editar Programa - Sistema SENA MVC");
    
    // Redirigir a la vista
    RequestDispatcher dispatcher = request.getRequestDispatcher("/views/programas/editar.jsp");
    dispatcher.forward(request, response);
%>
