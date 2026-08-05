<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.Consulta"%>
<%@page import="model.Paciente"%>
<%@page import="model.Medico"%>
<%
    Consulta cEdit = (Consulta) request.getAttribute("consultaEdit");
    if (cEdit == null) {
        cEdit = new Consulta();
    }
    List<Paciente> listaPacientes = (List<Paciente>) request.getAttribute("listaPacientes");
    List<Medico> listaMedicos = (List<Medico>) request.getAttribute("listaMedicos");
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agendamento de Consultas - Clínica Médica</title>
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
                <a class="nav-link" href="MedicoServlet">Médicos</a>
                <a class="nav-link active fw-semibold" href="ConsultaServlet">Consultas</a>
            </div>
        </div>
    </nav>

    <div class="container">
        
        <!-- Formulário de Agendamento / Edição -->
        <div class="card shadow-sm mb-4">
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                <h5 class="card-title mb-0">
                    <%= (cEdit.getIdConsulta() > 0) ? "Editar Agendamento (ID: " + cEdit.getIdConsulta() + ")" : "Agendar Nova Consulta" %>
                </h5>
                <% if (cEdit.getIdConsulta() > 0) { %>
                    <a href="ConsultaServlet" class="btn btn-sm btn-light">Cancelar Edição</a>
                <% } %>
            </div>
            <div class="card-body">
                <form action="ConsultaServlet" method="POST">
                    <input type="hidden" name="idConsulta" value="<%= (cEdit.getIdConsulta() > 0) ? cEdit.getIdConsulta() : "" %>">

                    <div class="row g-3">
                        <!-- Selecionar Paciente -->
                        <div class="col-md-6">
                            <label for="idPaciente" class="form-label">Paciente</label>
                            <select class="form-select" id="idPaciente" name="idPaciente" required>
                                <option value="">-- Selecione o Paciente --</option>
                                <%
                                    if (listaPacientes != null) {
                                        for (Paciente p : listaPacientes) {
                                            boolean selected = (cEdit.getIdPaciente() == p.getIdPaciente());
                                %>
                                <option value="<%= p.getIdPaciente() %>" <%= selected ? "selected" : "" %>>
                                    <%= p.getNome() %> (CPF: <%= p.getCpf() %>)
                                </option>
                                <%
                                        }
                                    }
                                %>
                            </select>
                        </div>

                        <!-- Selecionar Médico -->
                        <div class="col-md-6">
                            <label for="idMedico" class="form-label">Médico</label>
                            <select class="form-select" id="idMedico" name="idMedico" required>
                                <option value="">-- Selecione o Médico --</option>
                                <%
                                    if (listaMedicos != null) {
                                        for (Medico m : listaMedicos) {
                                            boolean selected = (cEdit.getIdMedico() == m.getIdMedico());
                                %>
                                <option value="<%= m.getIdMedico() %>" <%= selected ? "selected" : "" %>>
                                    Dr(a). <%= m.getNome() %> - <%= m.getEspecialidade() %>
                                </option>
                                <%
                                        }
                                    }
                                %>
                            </select>
                        </div>

                        <!-- Data da Consulta -->
                        <div class="col-md-6">
                            <label for="dataConsulta" class="form-label">Data da Consulta</label>
                            <input type="date" class="form-control" id="dataConsulta" name="dataConsulta" value="<%= (cEdit.getDataConsulta() != null) ? cEdit.getDataConsulta() : "" %>" required>
                        </div>

                        <!-- Hora da Consulta -->
                        <div class="col-md-6">
                            <label for="horaConsulta" class="form-label">Horário</label>
                            <input type="time" class="form-control" id="horaConsulta" name="horaConsulta" value="<%= (cEdit.getHoraConsulta() != null) ? cEdit.getHoraConsulta() : "" %>" required>
                        </div>
                    </div>

                    <div class="mt-4 text-end">
                        <button type="submit" class="btn <%= (cEdit.getIdConsulta() > 0) ? "btn-warning" : "btn-success" %> px-4">
                            <%= (cEdit.getIdConsulta() > 0) ? "Atualizar Consulta" : "Agendar Consulta" %>
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Tabela de Consultas Agendadas -->
        <div class="card shadow-sm">
            <div class="card-header bg-dark text-white">
                <h5 class="card-title mb-0">Consultas Agendadas</h5>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th>ID</th>
                                <th>Paciente</th>
                                <th>Médico</th>
                                <th>Data</th>
                                <th>Hora</th>
                                <th class="text-center">Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<Consulta> lista = (List<Consulta>) request.getAttribute("listaConsultas");
                                if (lista != null && !lista.isEmpty()) {
                                    for (Consulta c : lista) {
                            %>
                            <tr>
                                <td><%= c.getIdConsulta() %></td>
                                <td><strong><%= c.getNomePaciente() %></strong></td>
                                <td>Dr(a). <%= c.getNomeMedico() %></td>
                                <td><%= c.getDataConsulta() %></td>
                                <td><%= c.getHoraConsulta() %></td>
                                <td class="text-center">
                                    <a href="ConsultaServlet?acao=editar&id=<%= c.getIdConsulta() %>" class="btn btn-warning btn-sm me-1">
                                        Editar
                                    </a>
                                    <a href="ConsultaServlet?acao=excluir&id=<%= c.getIdConsulta() %>" 
                                       class="btn btn-danger btn-sm" 
                                       onclick="return confirm('Tem certeza que deseja cancelar esta consulta?');">
                                        Cancelar
                                    </a>
                                </td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="6" class="text-center text-muted py-3">
                                    Nenhuma consulta agendada até o momento.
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