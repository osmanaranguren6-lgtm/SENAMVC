package sena.controller;

import sena.dao.ProgramaDAO;
import sena.model.Programa;
import java.util.List;
import java.io.Serializable;

/**
 * Controlador JavaBean para gestionar la lógica de negocio de Programas
 * Implementa el patrón MVC sin servlets
 */
public class ProgramaController implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private ProgramaDAO programaDAO;
    private Programa programa;
    private List<Programa> programas;
    private String mensaje;
    private String tipoMensaje;
    
    // Constructor
    public ProgramaController() {
        this.programaDAO = new ProgramaDAO();
        this.programa = new Programa();
    }
    
    /**
     * Listar todos los programas
     */
    public String listar() {
        try {
            programas = programaDAO.listar();
            return "success";
        } catch (Exception e) {
            mensaje = "Error al listar programas: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    /**
     * Buscar programas por criterio
     */
    public String buscar(String criterio) {
        try {
            if (criterio != null && !criterio.trim().isEmpty()) {
                programas = programaDAO.buscar(criterio);
            } else {
                programas = programaDAO.listar();
            }
            return "success";
        } catch (Exception e) {
            mensaje = "Error en la búsqueda: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    /**
     * Obtener un programa por ID
     */
    public String obtenerPorId(int id) {
        try {
            programa = programaDAO.obtenerPorId(id);
            if (programa == null) {
                mensaje = "Programa no encontrado";
                tipoMensaje = "warning";
                return "notfound";
            }
            return "success";
        } catch (Exception e) {
            mensaje = "Error al obtener programa: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    /**
     * Crear un nuevo programa
     */
    public String crear(Programa nuevoPrograma) {
        try {
            if (programaDAO.insertar(nuevoPrograma)) {
                mensaje = "Programa creado exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al crear el programa";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    /**
     * Actualizar un programa existente
     */
    public String actualizar(Programa programaActualizado) {
        try {
            if (programaDAO.actualizar(programaActualizado)) {
                mensaje = "Programa actualizado exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al actualizar el programa";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    /**
     * Eliminar un programa
     */
    public String eliminar(int id) {
        try {
            if (programaDAO.eliminar(id)) {
                mensaje = "Programa eliminado exitosamente";
                tipoMensaje = "success";
                return "success";
            } else {
                mensaje = "Error al eliminar el programa. Puede tener fichas asociadas.";
                tipoMensaje = "danger";
                return "error";
            }
        } catch (Exception e) {
            mensaje = "Error: " + e.getMessage();
            tipoMensaje = "danger";
            return "error";
        }
    }
    
    // Getters y Setters
    public Programa getPrograma() {
        return programa;
    }
    
    public void setPrograma(Programa programa) {
        this.programa = programa;
    }
    
    public List<Programa> getProgramas() {
        return programas;
    }
    
    public void setProgramas(List<Programa> programas) {
        this.programas = programas;
    }
    
    public String getMensaje() {
        return mensaje;
    }
    
    public void setMensaje(String mensaje) {
        this.mensaje = mensaje;
    }
    
    public String getTipoMensaje() {
        return tipoMensaje;
    }
    
    public void setTipoMensaje(String tipoMensaje) {
        this.tipoMensaje = tipoMensaje;
    }
}
