<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{REPORT_TITLE}}</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            /* Cores Primárias Corporativas */
            --primary-navy: #1e3a8a;
            --primary-steel: #334155;
            --primary-slate: #475569;
            --primary-emerald: #059669;
            --primary-white: #ffffff;
            
            /* Cores de Status */
            --status-success: #10b981;
            --status-warning: #f59e0b;
            --status-danger: #dc2626;
            --status-info: #3b82f6;
            --status-neutral: #6b7280;
            
            /* Cores de Fundo */
            --bg-primary: #f8fafc;
            --bg-secondary: #f1f5f9;
            --bg-dark: #0f172a;
            --bg-card: #ffffff;
            --bg-muted: #f8fafc;
            
            /* Gradientes */
            --gradient-primary: linear-gradient(135deg, #1e3a8a 0%, #334155 100%);
            --gradient-header: linear-gradient(135deg, #0f172a 0%, #1e3a8a 100%);
            --gradient-success: linear-gradient(135deg, #059669 0%, #10b981 100%);
            
            /* Sombras */
            --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
            --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
            --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
            --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background-color: var(--bg-primary);
            color: var(--primary-slate);
            line-height: 1.6;
        }
        
        /* Header Corporativo */
        .corporate-header {
            background: var(--gradient-header);
            color: var(--primary-white);
            padding: 3rem 0;
            position: relative;
            overflow: hidden;
        }
        
        .corporate-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grid" width="10" height="10" patternUnits="userSpaceOnUse"><path d="M 10 0 L 0 0 0 10" fill="none" stroke="rgba(255,255,255,0.05)" stroke-width="1"/></pattern></defs><rect width="100" height="100" fill="url(%23grid)"/></svg>');
            opacity: 0.3;
        }
        
        .corporate-header .container {
            position: relative;
            z-index: 2;
        }
        
        .header-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            letter-spacing: -0.025em;
        }
        
        .header-subtitle {
            font-size: 1.125rem;
            opacity: 0.9;
            font-weight: 400;
        }
        
        .header-meta {
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        /* Navigation Tabs */
        .nav-tabs {
            border-bottom: 2px solid var(--bg-secondary);
            margin-bottom: 2rem;
            background: var(--bg-card);
            border-radius: 12px 12px 0 0;
            padding: 0 1rem;
            box-shadow: var(--shadow-sm);
        }
        
        .nav-tabs .nav-link {
            color: var(--primary-slate);
            border: none;
            border-bottom: 3px solid transparent;
            padding: 1rem 1.5rem;
            font-weight: 500;
            transition: all 0.3s ease;
            position: relative;
        }
        
        .nav-tabs .nav-link:hover {
            color: var(--primary-navy);
            background-color: var(--bg-muted);
            border-radius: 8px 8px 0 0;
        }
        
        .nav-tabs .nav-link.active {
            background-color: transparent;
            border-bottom: 3px solid var(--primary-navy);
            color: var(--primary-navy);
            font-weight: 600;
        }
        
        /* Cards Corporativos */
        .corporate-card {
            background: var(--bg-card);
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: var(--shadow-md);
            margin-bottom: 2rem;
            overflow: hidden;
            transition: all 0.3s ease;
        }
        
        .corporate-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-2px);
        }
        
        .corporate-card-header {
            background: var(--gradient-primary);
            color: var(--primary-white);
            padding: 1.5rem;
            font-weight: 600;
            font-size: 1.125rem;
            border-radius: 16px 16px 0 0;
        }
        
        .corporate-card-body {
            padding: 2rem;
        }
        
        /* Métricas Dashboard */
        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .metric-card {
            background: var(--bg-card);
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 2rem;
            text-align: center;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        
        .metric-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--gradient-primary);
        }
        
        .metric-card:hover {
            box-shadow: var(--shadow-lg);
            transform: translateY(-4px);
        }
        
        .metric-value {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-navy);
            margin-bottom: 0.5rem;
            line-height: 1;
        }
        
        .metric-label {
            font-size: 0.875rem;
            color: var(--primary-slate);
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        
        .metric-sublabel {
            font-size: 0.75rem;
            color: var(--status-neutral);
            margin-top: 0.25rem;
        }
        
        /* Status Badges */
        .status-badge {
            padding: 0.375rem 0.75rem;
            border-radius: 6px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        
        .status-success {
            background-color: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        
        .status-warning {
            background-color: #fffbeb;
            color: #92400e;
            border: 1px solid #fde68a;
        }
        
        .status-danger {
            background-color: #fef2f2;
            color: #7f1d1d;
            border: 1px solid #fecaca;
        }
        
        .status-info {
            background-color: #eff6ff;
            color: #1e40af;
            border: 1px solid #bfdbfe;
        }
        
        .status-neutral {
            background-color: #f9fafb;
            color: #374151;
            border: 1px solid #d1d5db;
        }
        
        /* Tabelas Corporativas */
        .corporate-table {
            background: var(--bg-card);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--shadow-sm);
            border: 1px solid #e2e8f0;
        }
        
        .corporate-table table {
            margin: 0;
        }
        
        .corporate-table thead th {
            background: var(--bg-secondary);
            color: var(--primary-slate);
            font-weight: 600;
            font-size: 0.875rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            padding: 1rem;
            border: none;
        }
        
        .corporate-table tbody td {
            padding: 1rem;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }
        
        .corporate-table tbody tr:hover {
            background-color: var(--bg-muted);
        }
        
        .corporate-table tbody tr:last-child td {
            border-bottom: none;
        }
        
        /* Gráficos */
        .chart-container {
            background: var(--bg-card);
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--shadow-sm);
            border: 1px solid #e2e8f0;
            margin-bottom: 2rem;
            height: 400px; /* Altura fixa para evitar redimensionamento */
        }
        
        .chart-title {
            font-size: 1.125rem;
            font-weight: 600;
            color: var(--primary-navy);
            margin-bottom: 1.5rem;
            text-align: center;
        }
        
        .chart-wrapper {
            position: relative;
            height: 300px; /* Altura fixa para o canvas */
            width: 100%;
        }
        
        /* Responsividade */
        @media (max-width: 768px) {
            .header-title {
                font-size: 2rem;
            }
            
            .metrics-grid {
                grid-template-columns: 1fr;
            }
            
            .nav-tabs .nav-link {
                padding: 0.75rem 1rem;
                font-size: 0.875rem;
            }
            
            .corporate-card-body {
                padding: 1.5rem;
            }
        }
        
        /* Animações */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .fade-in-up {
            animation: fadeInUp 0.6s ease-out;
        }
        
        /* Loading States */
        .loading {
            opacity: 0.6;
            pointer-events: none;
        }
        
        .loading::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 20px;
            height: 20px;
            margin: -10px 0 0 -10px;
            border: 2px solid var(--primary-navy);
            border-radius: 50%;
            border-top-color: transparent;
            animation: spin 1s linear infinite;
        }
        
        @keyframes spin {
            to {
                transform: rotate(360deg);
            }
        }
    </style>
</head>
<body>
    <!-- Header Corporativo -->
    <header class="corporate-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <h1 class="header-title">
                        <i class="fas fa-shield-alt me-3"></i>{{REPORT_TITLE}}
                    </h1>
                    <p class="header-subtitle">{{REPORT_SUBTITLE}}</p>
                </div>
                <div class="col-lg-4 text-lg-end">
                    <div class="header-meta">
                        <small><i class="fas fa-calendar me-2"></i>Gerado em: {{GENERATION_DATE}}</small>
                    </div>
                </div>
            </div>
        </div>
    </header>

    <!-- Navigation -->
    <div class="container mt-4">
        <ul class="nav nav-tabs" id="mainTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="dashboard-tab" data-bs-toggle="tab" data-bs-target="#dashboard" type="button" role="tab">
                    <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="ec2-tab" data-bs-toggle="tab" data-bs-target="#ec2" type="button" role="tab">
                    <i class="fas fa-server me-2"></i>EC2 ({{EC2_TOTAL}})
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="rds-tab" data-bs-toggle="tab" data-bs-target="#rds" type="button" role="tab">
                    <i class="fas fa-database me-2"></i>RDS ({{RDS_TOTAL}})
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="ebs-tab" data-bs-toggle="tab" data-bs-target="#ebs" type="button" role="tab">
                    <i class="fas fa-hdd me-2"></i>EBS ({{EBS_TOTAL}})
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="snapshots-tab" data-bs-toggle="tab" data-bs-target="#snapshots" type="button" role="tab">
                    <i class="fas fa-camera me-2"></i>Snapshots ({{SNAPSHOTS_TOTAL}})
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="elastic-ips-tab" data-bs-toggle="tab" data-bs-target="#elastic-ips" type="button" role="tab">
                    <i class="fas fa-globe me-2"></i>Elastic IPs ({{ELASTIC_IPS_TOTAL}})
                </button>
            </li>
        </ul>

        <!-- Tab Content -->
        <div class="tab-content" id="mainTabContent">
            <!-- Dashboard Tab -->
            <div class="tab-pane fade show active" id="dashboard" role="tabpanel">
                <!-- Métricas Principais -->
                <div class="metrics-grid">
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{TOTAL_RESOURCES}}</div>
                        <div class="metric-label">Total de Recursos</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{TOTAL_WITH_BACKUP}}</div>
                        <div class="metric-label">Com Backup</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{TOTAL_PARTIAL_BACKUP}}</div>
                        <div class="metric-label">Backup Parcial</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{TOTAL_NO_BACKUP}}</div>
                        <div class="metric-label">Sem Backup</div>
                    </div>
                </div>

                <!-- Métricas de Snapshots -->
                <div class="corporate-card fade-in-up">
                    <div class="corporate-card-header">
                        <i class="fas fa-camera me-2"></i>Análise de Snapshots
                    </div>
                    <div class="corporate-card-body">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="metric-card">
                                    <div class="metric-value">{{SNAPSHOTS_RECENT_COUNT}}</div>
                                    <div class="metric-label">Recentes</div>
                                    <div class="metric-sublabel">{{SNAPSHOTS_RECENT_SIZE}} GB</div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="metric-card">
                                    <div class="metric-value">{{SNAPSHOTS_OLD_COUNT}}</div>
                                    <div class="metric-label">Antigas</div>
                                    <div class="metric-sublabel">{{SNAPSHOTS_OLD_SIZE}} GB</div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="metric-card">
                                    <div class="metric-value">{{SNAPSHOTS_LEGACY_COUNT}}</div>
                                    <div class="metric-label">Legadas</div>
                                    <div class="metric-sublabel">{{SNAPSHOTS_LEGACY_SIZE}} GB</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Gráficos -->
                <div class="row">
                    <div class="col-lg-6">
                        <div class="chart-container fade-in-up">
                            <h3 class="chart-title">Cobertura de Backup EC2</h3>
                            <div class="chart-wrapper">
                                <canvas id="ec2CoverageChart"></canvas>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="chart-container fade-in-up">
                            <h3 class="chart-title">Cobertura de Backup RDS</h3>
                            <div class="chart-wrapper">
                                <canvas id="rdsCoverageChart"></canvas>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- EC2 Tab -->
            <div class="tab-pane fade" id="ec2" role="tabpanel">
                <div class="corporate-card fade-in-up">
                    <div class="corporate-card-header">
                        <i class="fas fa-server me-2"></i>Instâncias EC2
                    </div>
                    <div class="corporate-card-body">
                        <div class="corporate-table">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Instance ID</th>
                                        <th>Nome</th>
                                        <th>Tipo</th>
                                        <th>AMI</th>
                                        <th>Estado</th>
                                        <th>Status Backup</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {{EC2_TABLE_ROWS}}
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- RDS Tab -->
            <div class="tab-pane fade" id="rds" role="tabpanel">
                <div class="corporate-card fade-in-up">
                    <div class="corporate-card-header">
                        <i class="fas fa-database me-2"></i>Instâncias RDS
                    </div>
                    <div class="corporate-card-body">
                        <div class="corporate-table">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>DB Instance</th>
                                        <th>Engine</th>
                                        <th>Versão</th>
                                        <th>Status Backup</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {{RDS_TABLE_ROWS}}
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- EBS Tab -->
            <div class="tab-pane fade" id="ebs" role="tabpanel">
                <!-- Métricas EBS -->
                <div class="metrics-grid">
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{EBS_TOTAL_VOLUMES}}</div>
                        <div class="metric-label">Total Volumes</div>
                        <div class="metric-sublabel">{{EBS_TOTAL_SIZE}} GB</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{EBS_ENCRYPTED_COUNT}}</div>
                        <div class="metric-label">Criptografados</div>
                        <div class="metric-sublabel">{{EBS_TOTAL_IOPS}} IOPS</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{EBS_GP3_COUNT}}</div>
                        <div class="metric-label">GP3</div>
                        <div class="metric-sublabel">{{EBS_GP2_COUNT}} gp2</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{EBS_ATTACHED_COUNT}}</div>
                        <div class="metric-label">Anexados</div>
                        <div class="metric-sublabel">{{EBS_AVAILABLE_COUNT}} disponíveis</div>
                    </div>
                </div>

                <div class="corporate-card fade-in-up">
                    <div class="corporate-card-header">
                        <i class="fas fa-hdd me-2"></i>Volumes EBS
                    </div>
                    <div class="corporate-card-body">
                        <div class="corporate-table">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Volume ID</th>
                                        <th>Tamanho</th>
                                        <th>Tipo</th>
                                        <th>IOPS</th>
                                        <th>Estado</th>
                                        <th>Anexado a</th>
                                        <th>Snapshots</th>
                                        <th>Criptografado</th>
                                        <th>Backup</th>
                                        <th>Ações</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {{EBS_TABLE_ROWS}}
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Snapshots Tab -->
            <div class="tab-pane fade" id="snapshots" role="tabpanel">
                <div class="corporate-card">
                    <div class="corporate-card-header">
                        <i class="fas fa-camera me-2"></i>Snapshots EBS
                    </div>
                    <div class="corporate-card-body">
                        <div class="corporate-table">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Snapshot ID</th>
                                        <th>Volume ID</th>
                                        <th>Descrição</th>
                                        <th>Tamanho (GB)</th>
                                        <th>Data Criação</th>
                                        <th>Idade</th>
                                        <th>Estado</th>
                                        <th>Categoria</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {{SNAPSHOTS_TABLE_ROWS}}
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Elastic IPs Tab -->
            <div class="tab-pane fade" id="elastic-ips" role="tabpanel">
                <!-- Métricas Elastic IPs -->
                <div class="metrics-grid">
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{ELASTIC_IPS_TOTAL}}</div>
                        <div class="metric-label">Total IPs</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{ELASTIC_IPS_IN_USE}}</div>
                        <div class="metric-label">Em Uso</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">{{ELASTIC_IPS_NOT_IN_USE}}</div>
                        <div class="metric-label">Não Utilizados</div>
                    </div>
                    <div class="metric-card fade-in-up">
                        <div class="metric-value">${{ELASTIC_IPS_MONTHLY_COST}}</div>
                        <div class="metric-label">Custo Mensal Estimado</div>
                        <div class="metric-sublabel">IPs não utilizados</div>
                    </div>
                </div>

                <div class="corporate-card fade-in-up">
                    <div class="corporate-card-header">
                        <i class="fas fa-globe me-2"></i>Elastic IPs
                    </div>
                    <div class="corporate-card-body">
                        <div class="corporate-table">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>IP Público</th>
                                        <th>Nome</th>
                                        <th>Status</th>
                                        <th>Instance ID</th>
                                        <th>Allocation ID</th>
                                        <th>Domínio</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {{ELASTIC_IPS_TABLE_ROWS}}
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        // Dados do relatório
        const chartData = {{CHART_DATA}};
        const instancesData = {{INSTANCES_DATA}};
        const brandColors = {{BRAND_COLORS}};
        
        // Configuração de cores corporativas
        const corporateColors = {
            primary: '#1e3a8a',
            success: '#10b981',
            warning: '#f59e0b',
            danger: '#dc2626',
            info: '#3b82f6',
            neutral: '#6b7280'
        };
        
        // Gráfico de Cobertura EC2
        if (document.getElementById('ec2CoverageChart')) {
            const ec2Ctx = document.getElementById('ec2CoverageChart').getContext('2d');
            new Chart(ec2Ctx, {
                type: 'doughnut',
                data: {
                    labels: ['Com Backup', 'Backup Parcial', 'Sem Backup'],
                    datasets: [{
                        data: [
                            chartData.ec2?.with_backup || 0,
                            chartData.ec2?.partial_backup || 0,
                            chartData.ec2?.no_backup || 0
                        ],
                        backgroundColor: [
                            corporateColors.success,
                            corporateColors.warning,
                            corporateColors.danger
                        ],
                        borderWidth: 0
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                usePointStyle: true
                            }
                        }
                    }
                }
            });
        }
        
        // Gráfico de Cobertura RDS
        if (document.getElementById('rdsCoverageChart')) {
            const rdsCtx = document.getElementById('rdsCoverageChart').getContext('2d');
            new Chart(rdsCtx, {
                type: 'doughnut',
                data: {
                    labels: ['Com Backup', 'Sem Backup'],
                    datasets: [{
                        data: [
                            chartData.rds?.with_backup || 0,
                            chartData.rds?.no_backup || 0
                        ],
                        backgroundColor: [
                            corporateColors.success,
                            corporateColors.danger
                        ],
                        borderWidth: 0
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                usePointStyle: true
                            }
                        }
                    }
                }
            });
        }
        
        // Animações de entrada
        document.addEventListener('DOMContentLoaded', function() {
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };
            
            const observer = new IntersectionObserver(function(entries) {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, observerOptions);
            
            document.querySelectorAll('.fade-in-up').forEach(el => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(20px)';
                el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
                observer.observe(el);
            });
        });
        
        // Smooth scrolling para navegação
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
        
        // Função para mostrar detalhes das instâncias
        function showInstanceDetails(resourceId, resourceType) {
            let resource = null;
            let title = '';
            let content = '';
            
            // Buscar o recurso nos dados
            switch(resourceType) {
                case 'ec2':
                    resource = instancesData.ec2?.find(instance => instance.instance_id === resourceId);
                    title = `Detalhes da Instância EC2: ${resourceId}`;
                    if (resource) {
                        content = `
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Nome:</strong> ${resource.name || 'N/A'}</p>
                                    <p><strong>Tipo:</strong> ${resource.instance_type || 'N/A'}</p>
                                    <p><strong>Estado:</strong> ${resource.state || 'N/A'}</p>
                                    <p><strong>AZ:</strong> ${resource.availability_zone || 'N/A'}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Status Backup:</strong> ${resource.backup_status || 'N/A'}</p>
                                    <p><strong>Volumes:</strong> ${resource.volume_count || 0}</p>
                                    <p><strong>Score de Proteção:</strong> ${resource.backup_quality?.score || 0}%</p>
                                    <p><strong>Nível:</strong> ${resource.backup_quality?.level || 'N/A'}</p>
                                </div>
                            </div>
                        `;
                    }
                    break;
                    
                case 'rds':
                    resource = instancesData.rds?.find(db => db.db_instance_identifier === resourceId);
                    title = `Detalhes da Instância RDS: ${resourceId}`;
                    if (resource) {
                        content = `
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Engine:</strong> ${resource.engine || 'N/A'}</p>
                                    <p><strong>Versão:</strong> ${resource.engine_version || 'N/A'}</p>
                                    <p><strong>Classe:</strong> ${resource.db_instance_class || 'N/A'}</p>
                                    <p><strong>Status:</strong> ${resource.db_instance_status || 'N/A'}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Multi-AZ:</strong> ${resource.multi_az ? 'Sim' : 'Não'}</p>
                                    <p><strong>Backup Automático:</strong> ${resource.backup_retention_period > 0 ? 'Sim' : 'Não'}</p>
                                    <p><strong>Retenção:</strong> ${resource.backup_retention_period || 0} dias</p>
                                    <p><strong>Janela de Backup:</strong> ${resource.preferred_backup_window || 'N/A'}</p>
                                </div>
                            </div>
                        `;
                    }
                    break;
                    
                case 'ebs':
                    resource = instancesData.ebs?.find(volume => volume.volume_id === resourceId);
                    title = `Detalhes do Volume EBS: ${resourceId}`;
                    if (resource) {
                        // Usar attached_instance diretamente
                        let attachedInfo = resource.attached_instance || 'N/A';
                        
                        content = `
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>Tipo:</strong> ${resource.volume_type || 'N/A'}</p>
                                    <p><strong>Tamanho:</strong> ${resource.size_gb || resource.size || 0} GB</p>
                                    <p><strong>IOPS:</strong> ${resource.iops || 'N/A'}</p>
                                    <p><strong>Estado:</strong> ${resource.state || 'N/A'}</p>
                                    <p><strong>Zona:</strong> ${resource.availability_zone || 'N/A'}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Criptografado:</strong> ${resource.encrypted ? 'Sim' : 'Não'}</p>
                                    <p><strong>Anexado a:</strong> ${attachedInfo}</p>
                                    <p><strong>Device:</strong> ${resource.device_name || 'N/A'}</p>
                                    <p><strong>Snapshots:</strong> ${resource.snapshot_count || 0}</p>
                                    <p><strong>Status Backup:</strong> ${resource.backup_status || 'N/A'}</p>
                                </div>
                            </div>
                        `;
                    }
                    break;
                    
                case 'elastic_ip':
                    resource = instancesData.elastic_ips?.find(eip => eip.allocation_id === resourceId);
                    title = `Detalhes do Elastic IP: ${resourceId}`;
                    if (resource) {
                        content = `
                            <div class="row">
                                <div class="col-md-6">
                                    <p><strong>IP Público:</strong> ${resource.public_ip || 'N/A'}</p>
                                    <p><strong>Nome:</strong> ${resource.name || 'N/A'}</p>
                                    <p><strong>Status:</strong> ${resource.status || 'N/A'}</p>
                                    <p><strong>Domínio:</strong> ${resource.domain || 'N/A'}</p>
                                </div>
                                <div class="col-md-6">
                                    <p><strong>Instance ID:</strong> ${resource.instance_id || 'N/A'}</p>
                                    <p><strong>Interface de Rede:</strong> ${resource.network_interface_id || 'N/A'}</p>
                                    <p><strong>Association ID:</strong> ${resource.association_id || 'N/A'}</p>
                                    <p><strong>Em Uso:</strong> ${resource.in_use ? 'Sim' : 'Não'}</p>
                                </div>
                            </div>
                        `;
                    }
                    break;
            }
            
            if (!resource) {
                content = '<p class="text-muted">Detalhes não disponíveis para este recurso.</p>';
            }
            
            // Criar e mostrar modal
            const modalHtml = `
                <div class="modal fade" id="detailsModal" tabindex="-1" aria-labelledby="detailsModalLabel" aria-hidden="true">
                    <div class="modal-dialog modal-lg">
                        <div class="modal-content">
                            <div class="modal-header">
                                <h5 class="modal-title" id="detailsModalLabel">${title}</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                ${content}
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Fechar</button>
                            </div>
                        </div>
                    </div>
                </div>
            `;
            
            // Remover modal existente se houver
            const existingModal = document.getElementById('detailsModal');
            if (existingModal) {
                existingModal.remove();
            }
            
            // Adicionar novo modal ao DOM
            document.body.insertAdjacentHTML('beforeend', modalHtml);
            
            // Mostrar modal
            const modal = new bootstrap.Modal(document.getElementById('detailsModal'));
            modal.show();
            
            // Remover modal do DOM quando fechado
            document.getElementById('detailsModal').addEventListener('hidden.bs.modal', function () {
                this.remove();
            });
        }
    </script>
</body>
</html>

