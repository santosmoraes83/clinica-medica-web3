<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Painel de Controle - Clínica Médica</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">

    <!-- CSS Personalizado Interno -->
    <style>
        .hero-banner {
            background: linear-gradient(rgba(13, 110, 253, 0.75), rgba(13, 110, 253, 0.15)), 
                        url('https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?q=80&w=1200&auto=format&fit=crop') center/cover no-repeat;
            color: #ffffff;
            border-radius: 1rem;
            padding: 3.5rem 2rem;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
            text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.7);
        }

        .card-menu {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: none;
            border-radius: 0.75rem;
        }

        .card-menu:hover {
            transform: translateY(-5px);
            box-shadow: 0 0.75rem 1.5rem rgba(0, 0, 0, 0.1) !important;
        }

        .icon-box {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.75rem;
            margin-bottom: 1rem;
        }

        /* Estilização do Rodapé */
        .custom-footer {
            background-color: #ffffff;
            border-top: 1px solid #e9ecef;
            box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.03);
        }

        .custom-footer .footer-copy {
            color: #6c757d;
            font-size: 0.875rem;
        }

        .custom-footer .footer-info {
            color: #8c959e;
            font-size: 0.825rem;
        }

        .custom-footer strong {
            color: #0d6efd;
            font-weight: 600;
        }
    </style>
</head>
<body class="bg-light d-flex flex-column min-vh-100">

    <!-- Navbar Enxuta e Centralizada -->
    <nav class="navbar navbar-dark bg-primary mb-4 shadow-sm">
        <div class="container d-flex justify-content-between align-items-center">
            <a class="navbar-brand fw-bold" href="index.jsp">🏥 Clínica Médica</a>
        </div>
    </nav>

    <!-- Conteúdo Principal -->
    <div class="container mb-5 flex-grow-1">
        
        <!-- Banner Principal -->
        <div class="hero-banner mb-5 text-center text-md-start">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="display-5 fw-bold mb-2">Sistema de Gestão Clínica</h1>
                    <p class="lead mb-0">Bem-vindo ao painel administrativo. Selecione uma das opções abaixo para gerenciar os cadastros e agendamentos.</p>
                </div>
            </div>
        </div>

        <!-- Cards dos Módulos -->
        <div class="row g-4">
            
            <!-- Card: Pacientes -->
            <div class="col-md-4">
                <div class="card card-menu shadow-sm h-100 p-3 text-center">
                    <div class="card-body d-flex flex-column align-items-center">
                        <div class="icon-box bg-primary bg-opacity-10 text-primary">
                            <i class="bi bi-people-fill"></i>
                        </div>
                        <h4 class="card-title fw-bold">Pacientes</h4>
                        <p class="card-text text-muted small flex-grow-1">
                            Cadastre novos pacientes, atualize dados cadastrais, telefones de contato e histórico.
                        </p>
                        <a href="PacienteServlet" class="btn btn-primary w-100 mt-3 fw-semibold">
                            <i class="bi bi-gear-fill me-1"></i> Gerenciar Pacientes
                        </a>
                    </div>
                </div>
            </div>

            <!-- Card: Médicos -->
            <div class="col-md-4">
                <div class="card card-menu shadow-sm h-100 p-3 text-center">
                    <div class="card-body d-flex flex-column align-items-center">
                        <div class="icon-box bg-success bg-opacity-10 text-success">
                            <i class="bi bi-person-badge-fill"></i>
                        </div>
                        <h4 class="card-title fw-bold">Médicos</h4>
                        <p class="card-text text-muted small flex-grow-1">
                            Controle o corpo clínico, cadastre CRM, especialidades e contatos de cada médico.
                        </p>
                        <a href="MedicoServlet" class="btn btn-success w-100 mt-3 fw-semibold">
                            <i class="bi bi-gear-fill me-1"></i> Gerenciar Médicos
                        </a>
                    </div>
                </div>
            </div>

            <!-- Card: Consultas -->
            <div class="col-md-4">
                <div class="card card-menu shadow-sm h-100 p-3 text-center">
                    <div class="card-body d-flex flex-column align-items-center">
                        <div class="icon-box bg-warning bg-opacity-10 text-warning">
                            <i class="bi bi-calendar-check-fill"></i>
                        </div>
                        <h4 class="card-title fw-bold">Consultas</h4>
                        <p class="card-text text-muted small flex-grow-1">
                            Agende novos atendimentos, associe médicos a pacientes e altere horários agendados.
                        </p>
                        <a href="ConsultaServlet" class="btn btn-warning text-dark w-100 mt-3 fw-semibold">
                            <i class="bi bi-gear-fill me-1"></i> Gerenciar Consultas
                        </a>
                    </div>
                </div>
            </div>

        </div>

    </div>

    <!-- Rodapé -->
    <footer class="custom-footer mt-auto py-3">
        <div class="container text-center">
            <p class="footer-copy mb-1">&copy; 2026 Clínica Médica — Todos os direitos reservados.</p>
            <p class="footer-info mb-0">
                Projeto acadêmico para a disciplina de <strong>Desenvolvimento Web III</strong> | 
                Desenvolvido por <strong>Luis Moraes</strong> e <strong>Nathan Salasar</strong>
            </p>
        </div>
    </footer>

    <!-- JS do Bootstrap -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>