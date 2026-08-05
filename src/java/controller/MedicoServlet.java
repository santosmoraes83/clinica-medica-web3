package controller;

import dao.MedicoDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import model.Medico;

@WebServlet(name = "MedicoServlet", urlPatterns = {"/MedicoServlet"})
public class MedicoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String acao = request.getParameter("acao");
        MedicoDAO dao = new MedicoDAO();

        if ("excluir".equals(acao)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.excluir(id);
        } else if ("editar".equals(acao)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Medico m = dao.buscarPorId(id);
            request.setAttribute("medicoEdit", m);
        }

        List<Medico> listaMedicos = dao.listar();
        request.setAttribute("listaMedicos", listaMedicos);

        RequestDispatcher rd = request.getRequestDispatcher("medicos.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        String idStr = request.getParameter("idMedico");
        String nome = request.getParameter("nome");
        String crm = request.getParameter("crm");
        String especialidade = request.getParameter("especialidade");
        String telefone = request.getParameter("telefone");

        Medico m = new Medico();
        m.setNome(nome);
        m.setCrm(crm);
        m.setEspecialidade(especialidade);
        m.setTelefone(telefone);

        MedicoDAO dao = new MedicoDAO();

        if (idStr != null && !idStr.isEmpty()) {
            m.setIdMedico(Integer.parseInt(idStr));
            dao.atualizar(m);
        } else {
            dao.cadastrar(m);
        }

        response.sendRedirect("MedicoServlet");
    }
}