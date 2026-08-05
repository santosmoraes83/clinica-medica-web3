package controller;

import dao.ConsultaDAO;
import dao.MedicoDAO;
import dao.PacienteDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Consulta;
import model.Medico;
import model.Paciente;

@WebServlet(name = "ConsultaServlet", urlPatterns = {"/ConsultaServlet"})
public class ConsultaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String acao = request.getParameter("acao");
        ConsultaDAO consultaDAO = new ConsultaDAO();

        if ("excluir".equals(acao)) {
            int id = Integer.parseInt(request.getParameter("id"));
            consultaDAO.excluir(id);
        } else if ("editar".equals(acao)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Consulta c = consultaDAO.buscarPorId(id);
            request.setAttribute("consultaEdit", c);
        }

        PacienteDAO pacienteDAO = new PacienteDAO();
        MedicoDAO medicoDAO = new MedicoDAO();

        List<Paciente> listaPacientes = pacienteDAO.listar();
        List<Medico> listaMedicos = medicoDAO.listar();
        List<Consulta> listaConsultas = consultaDAO.listar();

        request.setAttribute("listaPacientes", listaPacientes);
        request.setAttribute("listaMedicos", listaMedicos);
        request.setAttribute("listaConsultas", listaConsultas);

        RequestDispatcher rd = request.getRequestDispatcher("consultas.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("idConsulta");
        int idPaciente = Integer.parseInt(request.getParameter("idPaciente"));
        int idMedico = Integer.parseInt(request.getParameter("idMedico"));
        String dataConsulta = request.getParameter("dataConsulta");
        String horaConsulta = request.getParameter("horaConsulta");

        Consulta c = new Consulta();
        c.setIdPaciente(idPaciente);
        c.setIdMedico(idMedico);
        c.setDataConsulta(dataConsulta);
        c.setHoraConsulta(horaConsulta);

        ConsultaDAO dao = new ConsultaDAO();

        if (idStr != null && !idStr.isEmpty()) {
            c.setIdConsulta(Integer.parseInt(idStr));
            dao.atualizar(c);
        } else {
            dao.cadastrar(c);
        }

        response.sendRedirect("ConsultaServlet");
    }
}