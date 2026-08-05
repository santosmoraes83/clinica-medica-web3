<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Medico"%>
<%
    // Verifica se existe um médico sendo editado
    Medico mEdit = (Medico) request.getAttribute("medicoEdit");
    if (mEdit == null) {
        mEdit = new Medico();
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gerenciamento de Médicos - Clínica Médica</title>
    <!-- Bootstrap 5 CSS via CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

    <!-- Menu Superior de Navegação -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4 shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="index.jsp">🏥 Clínica Médica</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="index.jsp">
                    <i class="bi bi-house-door-fill me-1"></i> Início
                </a>
                <a class="nav-link" href="PacienteServlet">Pacientes</a>
                <a class="nav-link active fw-semibold" href="MedicoServlet">Médicos</a>
                <a class="nav-link" href="ConsultaServlet">Consultas</a>
            </div>
        </div>
    </nav>

    <div class="container">
        
        <!-- Formulário de Cadastro / Edição -->
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <h5 class="card-title mb-0">
                    <%= (mEdit.getIdMedico() > 0) ? "Editar Médico (ID: " + mEdit.getIdMedico() + ")" : "Cadastrar Novo Médico" %>
                </h5>
                <% if (mEdit.getIdMedico() > 0) { %>
                    <a href="MedicoServlet" class="btn btn-sm btn-light">Cancelar Edição</a>
                <% } %>
            </div>
            <div class="card-body">
                <form action="MedicoServlet" method="POST">
                    <!-- Campo oculto com o ID para edição -->
                    <input type="hidden" name="idMedico" value="<%= (mEdit.getIdMedico() > 0) ? mEdit.getIdMedico() : "" %>">

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="nome" class="form-label">Nome Completo</label>
                            <input type="text" class="form-control" id="nome" name="nome" value="<%= (mEdit.getNome() != null) ? mEdit.getNome() : "" %>" required>
                        </div>
                        
                        <div class="col-md-3">
                            <label for="crm" class="form-label">CRM</label>
                            <input type="text" class="form-control" id="crm" name="crm" placeholder="12345/RS" value="<%= (mEdit.getCrm() != null) ? mEdit.getCrm() : "" %>" required>
                        </div>
                        
                        <div class="col-md-3">
                            <label for="especialidade" class="form-label">Especialidade</label>
                            <input type="text" class="form-control" id="especialidade" name="especialidade" placeholder="Ex: Cardiologia" value="<%= (mEdit.getEspecialidade() != null) ? mEdit.getEspecialidade() : "" %>" required>
                        </div>
                        
                        <div class="col-md-6">
                            <label for="telefone" class="form-label">Telefone / WhatsApp</label>
                            <input type="text" class="form-control" id="telefone" name="telefone" placeholder="(51) 99999-9999" value="<%= (mEdit.getTelefone() != null) ? mEdit.getTelefone() : "" %>" required>
                        </div>
                    </div>

                    <div class="mt-4 text-end">
                        <button type="submit" class="btn <%= (mEdit.getIdMedico() > 0) ? "btn-warning" : "btn-success" %> px-4">
                            <%= (mEdit.getIdMedico() > 0) ? "Atualizar Médico" : "Salvar Médico" %>
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Tabela de Médicos Cadastrados -->
        <div class="card shadow-sm">
            <div class="card-header bg-dark text-white">
                <h5 class="card-title mb-0">Médicos Cadastrados</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Nome</th>
                                <th>CRM</th>
                                <th>Especialidade</th>
                                <th>Telefone</th>
                                <th class="text-center">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<Medico> lista = (List<Medico>) request.getAttribute("listaMedicos");
                                if (lista != null && !lista.isEmpty()) {
                                    for (Medico m : lista) {
                            %>
                            <tr>
                                <td><%= m.getIdMedico() %></td>
                                <td><%= m.getNome() %></td>
                                <td><%= m.getCrm() %></td>
                                <td><%= m.getEspecialidade() %></td>
                                <td><%= m.getTelefone() %></td>
                                <td class="text-center">
                                    <a href="MedicoServlet?acao=editar&id=<%= m.getIdMedico() %>" class="btn btn-warning btn-sm me-1">
                                        Editar
                                    </a>
                                    <a href="MedicoServlet?acao=excluir&id=<%= m.getIdMedico() %>" 
                                       class="btn btn-danger btn-sm" 
                                       onclick="return confirm('Tem certeza que deseja excluir este médico?');">
                                        Excluir
                                    </a>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="6" class="text-center text-muted py-3">
                                    Nenhum médico cadastrado até o momento.
                                </td>
                            </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </div>

    <!-- Bootstrap JS via CDN -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>