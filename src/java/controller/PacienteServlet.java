package controller;

import dao.PacienteDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Paciente;

@WebServlet(name = "PacienteServlet", urlPatterns = {"/PacienteServlet"})
public class PacienteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String acao = request.getParameter("acao");
        PacienteDAO dao = new PacienteDAO();

        // Se a ação for "excluir"
        if ("excluir".equals(acao)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.excluir(id);
        } 
        // Se a ação for "editar", busca os dados do paciente para enviar à tela
        else if ("editar".equals(acao)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Paciente p = dao.buscarPorId(id);
            request.setAttribute("pacienteEdit", p);
        }

        // Busca a lista atualizada de pacientes
        List<Paciente> listaPacientes = dao.listar();
        request.setAttribute("listaPacientes", listaPacientes);

        // Encaminha para a JSP
        RequestDispatcher rd = request.getRequestDispatcher("pacientes.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("idPaciente");
        String nome = request.getParameter("nome");
        String cpf = request.getParameter("cpf");
        String dataNascimento = request.getParameter("dataNascimento");
        String telefone = request.getParameter("telefone");
        String email = request.getParameter("email");

        Paciente p = new Paciente();
        p.setNome(nome);
        p.setCpf(cpf);
        p.setDataNascimento(dataNascimento);
        p.setTelefone(telefone);
        p.setEmail(email);

        PacienteDAO dao = new PacienteDAO();

        // Se o idPaciente não for nulo/vazio, significa que é uma EDIÇÃO (UPDATE)
        if (idStr != null && !idStr.isEmpty()) {
            p.setIdPaciente(Integer.parseInt(idStr));
            dao.atualizar(p);
        } else {
            // Se não tem ID, é um NOVO CADASTRO (INSERT)
            dao.cadastrar(p);
        }

        response.sendRedirect("PacienteServlet");
    }
}