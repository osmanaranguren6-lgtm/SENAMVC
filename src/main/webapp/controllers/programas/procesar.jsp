<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="sena.controller.ProgramaController, sena.model.Programa" %>
<%
    // CONTROLADOR: Procesa las acciones crear/editar
    request.setCharacterEncoding("UTF-8");
    String accion = request.getParameter("accion");
    
    // Instanciar el controlador
    ProgramaController controller = new ProgramaController();
    String resultado = "";
    
    try {
        if ("crear".equals(accion)) {
            // Crear nuevo programa
            Programa programa = new Programa();
            programa.setCodigo(request.getParameter("codigo"));
            programa.setNombre(request.getParameter("nombre"));
            programa.setNivel(request.getParameter("nivel"));
            programa.setDuracion(Integer.parseInt(request.getParameter("duracion")));
            programa.setEstado(request.getParameter("estado"));
            
            resultado = controller.crear(programa);
            
        } else if ("editar".equals(accion)) {
            // Actualizar programa existente
            Programa programa = new Programa();
            programa.setId(Integer.parseInt(request.getParameter("id")));
            programa.setCodigo(request.getParameter("codigo"));
            programa.setNombre(request.getParameter("nombre"));
            programa.setNivel(request.getParameter("nivel"));
            programa.setDuracion(Integer.parseInt(request.getParameter("duracion")));
            programa.setEstado(request.getParameter("estado"));
            
            resultado = controller.actualizar(programa);
        }
        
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
