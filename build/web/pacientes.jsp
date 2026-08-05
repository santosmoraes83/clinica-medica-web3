<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Paciente"%>
<%
    // Verifica se existe um paciente sendo editado
    Paciente pEdit = (Paciente) request.getAttribute("pacienteEdit");
    if (pEdit == null) {
        pEdit = new Paciente(); // Evita NullPointerException se for novo cadastro
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gerenciamento de Pacientes - Clínica Médica</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4 shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="index.jsp">🏥 Clínica Médica</a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="index.jsp">
                    <i class="bi bi-house-door-fill me-1"></i> Início
                </a>
                <a class="nav-link active fw-semibold" href="PacienteServlet">Pacientes</a>
                <a class="nav-link" href="MedicoServlet">Médicos</a>
                <a class="nav-link" href="ConsultaServlet">Consultas</a>
            </div>
        </div>
    </nav>

    <div class="container">
        
        <!-- Formulário de Cadastro / Edição -->
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <h5 class="card-title mb-0">
                    <%= (pEdit.getIdPaciente() > 0) ? "Editar Paciente (ID: " + pEdit.getIdPaciente() + ")" : "Cadastrar Novo Paciente" %>
                </h5>
                <% if (pEdit.getIdPaciente() > 0) { %>
                    <a href="PacienteServlet" class="btn btn-sm btn-light">Cancelar Edição</a>
                <% } %>
            </div>
            <div class="card-body">
                <form action="PacienteServlet" method="POST">
                    <!-- Campo oculto para guardar o ID no caso de Edição -->
                    <input type="hidden" name="idPaciente" value="<%= (pEdit.getIdPaciente() > 0) ? pEdit.getIdPaciente() : "" %>">

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="nome" class="form-label">Nome Completo</label>
                            <input type="text" class="form-control" id="nome" name="nome" value="<%= (pEdit.getNome() != null) ? pEdit.getNome() : "" %>" required>
                        </div>
                        
                        <div class="col-md-3">
                            <label for="cpf" class="form-label">CPF</label>
                            <input type="text" class="form-control" id="cpf" name="cpf" value="<%= (pEdit.getCpf() != null) ? pEdit.getCpf() : "" %>" required>
                        </div>
                        
                        <div class="col-md-3">
                            <label for="dataNascimento" class="form-label">Data de Nascimento</label>
                            <input type="date" class="form-control" id="dataNascimento" name="dataNascimento" value="<%= (pEdit.getDataNascimento() != null) ? pEdit.getDataNascimento() : "" %>" required>
                        </div>
                        
                        <div class="col-md-4">
                            <label for="telefone" class="form-label">Telefone / WhatsApp</label>
                            <input type="text" class="form-control" id="telefone" name="telefone" value="<%= (pEdit.getTelefone() != null) ? pEdit.getTelefone() : "" %>" required>
                        </div>
                        
                        <div class="col-md-8">
                            <label for="email" class="form-label">E-mail</label>
                            <input type="email" class="form-control" id="email" name="email" value="<%= (pEdit.getEmail() != null) ? pEdit.getEmail() : "" %>" required>
                        </div>
                    </div>

                    <div class="mt-4 text-end">
                        <button type="submit" class="btn <%= (pEdit.getIdPaciente() > 0) ? "btn-warning" : "btn-success" %> px-4">
                            <%= (pEdit.getIdPaciente() > 0) ? "Atualizar Paciente" : "Salvar Paciente" %>
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Tabela de Pacientes -->
        <div class="card shadow-sm">
            <div class="card-header bg-dark text-white">
                <h5 class="card-title mb-0">Pacientes Cadastrados</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Nome</th>
                                <th>CPF</th>
                                <th>Data Nasc.</th>
                                <th>Telefone</th>
                                <th>E-mail</th>
                                <th class="text-center">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<Paciente> lista = (List<Paciente>) request.getAttribute("listaPacientes");
                                if (lista != null && !lista.isEmpty()) {
                                    for (Paciente p : lista) {
                            %>
                            <tr>
                                <td><%= p.getIdPaciente() %></td>
                                <td><%= p.getNome() %></td>
                                <td><%= p.getCpf() %></td>
                                <td><%= p.getDataNascimento() %></td>
                                <td><%= p.getTelefone() %></td>
                                <td><%= p.getEmail() %></td>
                                <td class="text-center">
                                    <!-- Botão de Editar -->
                                    <a href="PacienteServlet?acao=editar&id=<%= p.getIdPaciente() %>" class="btn btn-warning btn-sm me-1">
                                        Editar
                                    </a>
                                    <!-- Botão de Excluir -->
                                    <a href="PacienteServlet?acao=excluir&id=<%= p.getIdPaciente() %>" 
                                       class="btn btn-danger btn-sm" 
                                       onclick="return confirm('Tem certeza que deseja excluir este paciente?');">
                                        Excluir
                                    </a>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="7" class="text-center text-muted py-3">
                                    Nenhum paciente cadastrado até o momento.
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

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>