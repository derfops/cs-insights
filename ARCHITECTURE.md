# ARCHITECTURE - CS Insights

Documentação técnica detalhada da arquitetura e funcionamento interno do CS Insights.

## Visão Geral da Arquitetura

CS Insights é uma aplicação Python que utiliza o padrão de arquitetura orientada a objetos com uma classe principal (`AWSBackupInsights`) que orquestra todo o processo de coleta, análise e geração de relatórios.

### Componentes Principais

```
┌─────────────────────────────────────────────────────────────┐
│                    CS Insights Architecture                 │
├─────────────────────────────────────────────────────────────┤
│  CLI Interface (argparse)                                   │
├─────────────────────────────────────────────────────────────┤
│  Main Class                                                 │
│  ├── AWS Session Management                                 │
│  ├── Data Collection Layer                                  │
│  ├── Analysis Engine                                        │
│  └── Report Generation                                      │
├─────────────────────────────────────────────────────────────┤
│  AWS APIs (boto3)                                           │
│  ├── EC2 Service                                            │
│  ├── RDS Service                                            │
│  ├── Backup Service                                         │
│  └── Cost Explorer (future)                                 │
├─────────────────────────────────────────────────────────────┤
│  Output Layer                                               │
│  ├── JSON Report                                            │
│  ├── HTML Dashboard                                         │
│  └── Structured Logging                                     │
└─────────────────────────────────────────────────────────────┘
```

## Estrutura de Classes e Métodos

### Classe Principal: AWSBackupInsights

```python
class AWSBackupInsights:
    def __init__(self, region, profile=None, debug=False)
    def _initialize_clients(self)
    def validate_region(self)

    # Data Collection Methods
    def get_all_ec2_instances(self)
    def get_all_rds_instances(self)
    def get_ebs_volumes_with_snapshots(self)
    def get_elastic_ips_analysis(self)

    # Analysis Methods
    def analyze_snapshots_lifecycle(self, snapshots)
    def analyze_ebs_types(self, volumes)
    def analyze_backup_coverage(self)

    # Report Generation
    def generate_report(self)
    def create_html_report(self, data)
    def _generate_html_content(self, data)
```

### Funções Auxiliares

```python
# Logging Functions
def log_step_start(step_name, details=None)
def log_step_progress(step_name, current, total, details=None)
def log_step_success(step_name, details=None)
def log_step_warning(step_name, message)
def log_step_error(step_name, error)
def log_debug_data(data_type, data)
def log_checklist_header(title)
def log_checklist_item(item, status, details=None)
def log_execution_summary(start_time, end_time, success=True)

# Retry Decorator
@retry_aws_call(max_retries=3, base_delay=1.0)
def aws_api_call_wrapper(func, *args, **kwargs)
```

## Fluxo de Execução Detalhado

### 1. Inicialização

```python
# 1.1 Parse de argumentos CLI
parser = argparse.ArgumentParser()
args = parser.parse_args()

# 1.2 Configuração de logging
logging.basicConfig(level=logging.DEBUG if args.debug else logging.INFO)

# 1.3 Instanciação da classe principal
insights = AWSBackupInsights(args.region, args.profile, args.debug)

# 1.4 Validação de conectividade
insights.validate_region()
```

### 2. Coleta de Dados

#### 2.1 Instâncias EC2

```python
def get_all_ec2_instances(self):
    """
    Coleta todas as instâncias EC2 na região especificada.

    Returns:
        list: Lista de dicionários com dados das instâncias

    Dados coletados:
    - instance_id, name, instance_type, state
    - availability_zone, launch_time
    - volumes anexados
    - tags
    """
    instances = []
    paginator = self.ec2_client.get_paginator('describe_instances')

    for page in paginator.paginate():
        for reservation in page['Reservations']:
            for instance in reservation['Instances']:
                # Processamento e extração de dados
                instance_data = self._extract_instance_data(instance)
                instances.append(instance_data)

    return instances
```

#### 2.2 Instâncias RDS

```python
def get_all_rds_instances(self):
    """
    Coleta todas as instâncias RDS na região especificada.

    Returns:
        list: Lista de dicionários com dados das instâncias RDS

    Dados coletados:
    - db_instance_identifier, engine, engine_version
    - db_instance_class, db_instance_status
    - configurações de backup
    - multi_az, availability_zone
    """
    db_instances = []
    paginator = self.rds_client.get_paginator('describe_db_instances')

    for page in paginator.paginate():
        for db_instance in page['DBInstances']:
            # Processamento e extração de dados
            db_data = self._extract_rds_data(db_instance)
            db_instances.append(db_data)

    return db_instances
```

#### 2.3 Volumes EBS e Snapshots

```python
def get_ebs_volumes_with_snapshots(self):
    """
    Coleta volumes EBS e seus snapshots associados.

    Returns:
        tuple: (volumes_list, snapshots_list)

    Processo:
    1. Coleta todos os volumes EBS
    2. Para cada volume, coleta snapshots associados
    3. Analisa status de anexação e criptografia
    4. Calcula métricas de backup
    """
    volumes = []
    all_snapshots = []

    # Coleta volumes
    paginator = self.ec2_client.get_paginator('describe_volumes')
    for page in paginator.paginate():
        for volume in page['Volumes']:
            volume_data = self._extract_volume_data(volume)
            volumes.append(volume_data)

    # Coleta snapshots
    snapshot_paginator = self.ec2_client.get_paginator('describe_snapshots')
    for page in snapshot_paginator.paginate(OwnerIds=['self']):
        for snapshot in page['Snapshots']:
            snapshot_data = self._extract_snapshot_data(snapshot)
            all_snapshots.append(snapshot_data)

    return volumes, all_snapshots
```

### 3. Análise de Dados

#### 3.1 Análise de Cobertura de Backup

```python
def analyze_backup_coverage(self):
    """
    Analisa a cobertura de backup para todos os recursos.

    Processo:
    1. Coleta jobs de backup do AWS Backup
    2. Identifica recursos protegidos
    3. Calcula scores de qualidade
    4. Identifica recursos órfãos

    Returns:
        dict: Análise completa de cobertura
    """
    # Coleta dados do AWS Backup
    backup_jobs = self._get_backup_jobs()
    backup_plans = self._get_backup_plans()
    protected_resources = self._get_protected_resources()

    # Análise de cobertura por tipo
    coverage_analysis = {
        'ec2': self._analyze_ec2_coverage(),
        'rds': self._analyze_rds_coverage(),
        'ebs': self._analyze_ebs_coverage()
    }

    return coverage_analysis
```

#### 3.2 Análise de Tipos EBS

```python
def analyze_ebs_types(self, volumes):
    """
    Analisa distribuição e características dos volumes EBS.

    Args:
        volumes (list): Lista de volumes EBS

    Returns:
        dict: Análise detalhada por tipo de volume

    Métricas calculadas:
    - Distribuição por tipo (gp2, gp3, io1, io2, st1, sc1)
    - Tamanho total por tipo
    - IOPS médio por tipo
    - Status de criptografia
    - Cobertura de backup por tipo
    """
    type_analysis = {}

    for volume in volumes:
        vol_type = volume.get('volume_type', 'unknown')

        if vol_type not in type_analysis:
            type_analysis[vol_type] = {
                'count': 0,
                'total_size_gb': 0,
                'total_iops': 0,
                'encrypted_count': 0,
                'backup_protected_count': 0
            }

        # Agregação de métricas
        type_analysis[vol_type]['count'] += 1
        type_analysis[vol_type]['total_size_gb'] += volume.get('size_gb', 0)
        # ... outras métricas

    return type_analysis
```

### 4. Geração de Relatórios

#### 4.1 Relatório JSON

```python
def generate_report(self):
    """
    Gera relatório completo em formato JSON.

    Estrutura do relatório:
    - metadata: informações de execução
    - summary: métricas resumidas
    - ec2_instances: dados detalhados EC2
    - rds_instances: dados detalhados RDS
    - ebs_volumes: dados detalhados EBS
    - snapshots: análise de snapshots
    - elastic_ips: análise de Elastic IPs
    - backup_analysis: cobertura de backup
    - cost_analysis: análise de custos
    """
    report_data = {
        'metadata': self._generate_metadata(),
        'summary': self._generate_summary(),
        'ec2_instances': self.ec2_instances,
        'rds_instances': self.rds_instances,
        'ebs_volumes': self.ebs_volumes,
        'snapshots': self.snapshots,
        'elastic_ips': self.elastic_ips,
        'backup_analysis': self.backup_coverage,
        'cost_analysis': self._generate_cost_analysis()
    }

    return report_data
```

#### 4.2 Relatório HTML

```python
def create_html_report(self, data):
    """
    Gera relatório HTML interativo usando template.

    Args:
        data (dict): Dados do relatório JSON

    Processo:
    1. Carrega template HTML
    2. Prepara dados para gráficos (Chart.js)
    3. Substitui placeholders no template
    4. Gera tabelas HTML dinâmicas
    5. Salva arquivo HTML final
    """
    # Carrega template
    with open('template.tpl', 'r', encoding='utf-8') as f:
        template_content = f.read()

    # Prepara dados para o frontend
    chart_data = self._prepare_chart_data(data)
    instances_data = self._prepare_instances_data(data)

    # Substitui placeholders
    html_content = self._substitute_placeholders(
        template_content, data, chart_data, instances_data
    )

    return html_content
```

## APIs AWS Utilizadas

### EC2 Service

```python
# Clientes boto3
self.ec2_client = session.client('ec2')

# APIs utilizadas:
- describe_instances()          # Listar instâncias EC2
- describe_volumes()            # Listar volumes EBS
- describe_snapshots()          # Listar snapshots
- describe_addresses()          # Listar Elastic IPs
- describe_availability_zones() # Validar região
```

### RDS Service

```python
self.rds_client = session.client('rds')

# APIs utilizadas:
- describe_db_instances()       # Listar instâncias RDS
- describe_db_snapshots()       # Listar snapshots RDS
```

### AWS Backup Service

```python
self.backup_client = session.client('backup')

# APIs utilizadas:
- list_backup_jobs()            # Listar jobs de backup
- list_backup_plans()           # Listar planos de backup
- list_backup_vaults()          # Listar vaults de backup
- list_protected_resources()    # Listar recursos protegidos
- get_backup_plan()             # Detalhes do plano
```

## Tratamento de Erros e Retry

### Decorator de Retry

```python
def retry_aws_call(max_retries=3, base_delay=1.0, max_delay=60.0, backoff_factor=2.0):
    """
    Decorator para retry automático de chamadas AWS com backoff exponencial.

    Args:
        max_retries (int): Número máximo de tentativas
        base_delay (float): Delay inicial em segundos
        max_delay (float): Delay máximo em segundos
        backoff_factor (float): Fator de multiplicação do delay

    Erros tratados:
    - Throttling (TooManyRequestsException)
    - Rate limiting (RequestLimitExceeded)
    - Timeouts temporários
    - Erros de conectividade
    """
    def decorator(func):
        @functools.wraps(func)
        def wrapper(*args, **kwargs):
            last_exception = None
            delay = base_delay

            for attempt in range(max_retries + 1):
                try:
                    return func(*args, **kwargs)
                except Exception as e:
                    last_exception = e
                    if attempt < max_retries:
                        time.sleep(min(delay, max_delay))
                        delay *= backoff_factor
                    else:
                        raise last_exception

        return wrapper
    return decorator
```

### Tratamento de Erros Específicos

```python
try:
    response = self.ec2_client.describe_instances()
except ClientError as e:
    error_code = e.response['Error']['Code']

    if error_code == 'UnauthorizedOperation':
        log_step_error('EC2 Collection', 'Permissões insuficientes')
    elif error_code == 'InvalidRegion':
        log_step_error('EC2 Collection', 'Região inválida')
    elif error_code == 'RequestLimitExceeded':
        log_step_warning('EC2 Collection', 'Rate limit atingido, tentando novamente')
    else:
        log_step_error('EC2 Collection', f'Erro inesperado: {str(e)}')
        raise
except Exception as e:
    log_step_error('EC2 Collection', f'Erro geral: {str(e)}')
    raise
```

## Sistema de Logging

### Estrutura de Logs

```python
# Configuração de logging
logging.basicConfig(
    level=logging.DEBUG if debug else logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.StreamHandler(),
        logging.FileHandler(f'cs-insights-{timestamp}.log')
    ]
)

# Tipos de log estruturado:
- log_step_start()     # Início de etapa
- log_step_progress()  # Progresso de etapa
- log_step_success()   # Sucesso de etapa
- log_step_warning()   # Avisos
- log_step_error()     # Erros
- log_debug_data()     # Dados de debug
```

### Exemplo de Saída de Log

```
2024-01-15 14:30:22 - INFO - 🚀 [INÍCIO] Inicializando CS Insights
2024-01-15 14:30:23 - INFO - ✅ [SUCESSO] Sessão AWS criada com sucesso
2024-01-15 14:30:24 - INFO - 🔄 [PROGRESSO] Coletando instâncias EC2: 15/45 processadas
2024-01-15 14:30:25 - WARNING - ⚠️ [AVISO] Rate limit detectado, aguardando 2s
2024-01-15 14:30:27 - INFO - ✅ [SUCESSO] Coleta EC2 concluída: 45 instâncias
2024-01-15 14:30:28 - DEBUG - 📊 [DEBUG] Dados coletados: {"ec2_count": 45, "rds_count": 12}
```

## Template HTML e Frontend

### Estrutura do Template

```html
<!-- template.tpl -->
<!DOCTYPE html>
<html>
  <head>
    <!-- CSS: Bootstrap 5, Font Awesome, Google Fonts -->
    <!-- JavaScript: Chart.js, Bootstrap JS -->
  </head>
  <body>
    <!-- Header com branding corporativo -->
    <!-- Navigation tabs -->
    <!-- Dashboard com métricas principais -->
    <!-- Seções por tipo de recurso -->
    <!-- Modais para detalhes -->
    <!-- JavaScript para interatividade -->
  </body>
</html>
```

### Placeholders Substituídos

```python
placeholders = {
    # Metadata
    '{{GENERATED_AT}}': data['metadata']['generated_at'],
    '{{REGION}}': data['metadata']['region'],
    '{{EXECUTION_TIME}}': data['metadata']['execution_time'],

    # Summary metrics
    '{{TOTAL_RESOURCES}}': data['summary']['total_resources'],
    '{{PROTECTED_RESOURCES}}': data['summary']['protected_resources'],
    '{{COVERAGE_PERCENTAGE}}': data['summary']['backup_coverage_percentage'],

    # Resource counts
    '{{TOTAL_EC2}}': data['summary']['total_ec2_instances'],
    '{{TOTAL_RDS}}': data['summary']['total_rds_instances'],
    '{{TOTAL_EBS}}': data['summary']['total_ebs_volumes'],

    # Chart data (JSON)
    '{{CHART_DATA}}': json.dumps(chart_data),
    '{{INSTANCES_DATA}}': json.dumps(instances_data),

    # HTML tables
    '{{EC2_TABLE_ROWS}}': generate_ec2_table_rows(data['ec2_instances']),
    '{{RDS_TABLE_ROWS}}': generate_rds_table_rows(data['rds_instances']),
    '{{EBS_TABLE_ROWS}}': generate_ebs_table_rows(data['ebs_volumes'])
}
```

### JavaScript Interativo

```javascript
// Função para mostrar detalhes dos recursos
function showInstanceDetails(resourceId, resourceType) {
  // Busca dados do recurso
  let resource = instancesData[resourceType].find((r) => r.id === resourceId);

  // Cria modal dinâmico
  const modalHtml = generateModalHtml(resource, resourceType);

  // Exibe modal
  showModal(modalHtml);
}

// Gráficos Chart.js
function createCharts(chartData) {
  // Gráfico de cobertura de backup
  new Chart(ctx, {
    type: "doughnut",
    data: chartData.coverage,
    options: {
      /* configurações */
    },
  });

  // Gráfico de distribuição por tipo
  new Chart(ctx2, {
    type: "bar",
    data: chartData.distribution,
    options: {
      /* configurações */
    },
  });
}
```

## Performance e Otimizações

### Paginação de APIs

```python
# Uso de paginators para grandes volumes de dados
paginator = self.ec2_client.get_paginator('describe_instances')
for page in paginator.paginate():
    # Processa página por página
    process_page(page)
```

### Processamento Paralelo (Futuro)

```python
# Implementação futura com ThreadPoolExecutor
from concurrent.futures import ThreadPoolExecutor

def collect_all_data_parallel(self):
    with ThreadPoolExecutor(max_workers=4) as executor:
        futures = {
            executor.submit(self.get_all_ec2_instances): 'ec2',
            executor.submit(self.get_all_rds_instances): 'rds',
            executor.submit(self.get_ebs_volumes_with_snapshots): 'ebs'
        }

        results = {}
        for future in concurrent.futures.as_completed(futures):
            resource_type = futures[future]
            results[resource_type] = future.result()

        return results
```

### Cache de Dados (Futuro)

```python
# Sistema de cache para evitar reconsultas
import pickle
from datetime import datetime, timedelta

def get_cached_data(self, cache_key, max_age_minutes=30):
    cache_file = f'.cache/{cache_key}.pkl'

    if os.path.exists(cache_file):
        mod_time = datetime.fromtimestamp(os.path.getmtime(cache_file))
        if datetime.now() - mod_time < timedelta(minutes=max_age_minutes):
            with open(cache_file, 'rb') as f:
                return pickle.load(f)

    return None

def save_cached_data(self, cache_key, data):
    os.makedirs('.cache', exist_ok=True)
    with open(f'.cache/{cache_key}.pkl', 'wb') as f:
        pickle.dump(data, f)
```

## Extensibilidade

### Adição de Novos Recursos AWS

```python
# Template para novos coletores
def get_new_aws_service_data(self):
    """
    Template para adicionar novos serviços AWS.

    1. Criar cliente boto3
    2. Implementar coleta com paginação
    3. Adicionar tratamento de erros
    4. Implementar análise específica
    5. Integrar ao relatório
    """
    log_step_start('New Service Collection')

    try:
        # Cliente específico
        client = self.session.client('new-service')

        # Coleta com paginação
        resources = []
        paginator = client.get_paginator('describe_resources')

        for page in paginator.paginate():
            for resource in page['Resources']:
                resource_data = self._extract_resource_data(resource)
                resources.append(resource_data)

        log_step_success('New Service Collection', f'{len(resources)} recursos coletados')
        return resources

    except Exception as e:
        log_step_error('New Service Collection', str(e))
        return []
```

### Novos Formatos de Relatório

```python
# Template para novos formatos
def generate_csv_report(self, data):
    """Gera relatório em formato CSV."""
    import csv

    with open(f'backup-insights-{self.timestamp}.csv', 'w', newline='') as f:
        writer = csv.DictWriter(f, fieldnames=self._get_csv_headers())
        writer.writeheader()

        for instance in data['ec2_instances']:
            writer.writerow(self._flatten_instance_data(instance))

def generate_excel_report(self, data):
    """Gera relatório em formato Excel."""
    import pandas as pd

    with pd.ExcelWriter(f'backup-insights-{self.timestamp}.xlsx') as writer:
        # Múltiplas abas
        pd.DataFrame(data['ec2_instances']).to_excel(writer, sheet_name='EC2')
        pd.DataFrame(data['rds_instances']).to_excel(writer, sheet_name='RDS')
        pd.DataFrame(data['ebs_volumes']).to_excel(writer, sheet_name='EBS')
```

## Configuração e Customização

### Arquivo de Configuração (Futuro)

```yaml
# config.yaml
aws:
  default_region: us-east-1
  retry_config:
    max_retries: 3
    base_delay: 1.0
    max_delay: 60.0

reporting:
  formats: [json, html, csv]
  include_debug_info: false
  chart_colors:
    primary: "#007bff"
    success: "#28a745"
    warning: "#ffc107"
    danger: "#dc3545"

analysis:
  backup_quality_thresholds:
    excellent: 90
    good: 70
    fair: 50
  snapshot_age_categories:
    recent: 7
    medium: 30
    old: 90
```

### Customização de Cores

```python
# brand_colors.py
BRAND_COLORS = {
    'primary': '#1e3a8a',      # Azul corporativo
    'secondary': '#64748b',     # Cinza
    'success': '#059669',       # Verde
    'warning': '#d97706',       # Laranja
    'danger': '#dc2626',        # Vermelho
    'info': '#0284c7',          # Azul claro
    'light': '#f8fafc',         # Cinza muito claro
    'dark': '#1e293b'           # Cinza escuro
}

# Gradientes para gráficos
CHART_GRADIENTS = {
    'coverage': ['#059669', '#34d399'],
    'distribution': ['#1e3a8a', '#3b82f6'],
    'timeline': ['#d97706', '#fbbf24']
}
```

## Segurança

### Boas Práticas Implementadas

1. **Credenciais**: Nunca hardcoded, sempre via AWS SDK
2. **Permissões**: Princípio do menor privilégio
3. **Logs**: Não exposição de dados sensíveis
4. **Validação**: Entrada de parâmetros validada
5. **Erro Handling**: Não exposição de stack traces em produção

### Recomendações de Deployment

```bash
# Variáveis de ambiente para produção
export AWS_ACCESS_KEY_ID="..."
export AWS_SECRET_ACCESS_KEY="..."
export AWS_DEFAULT_REGION="us-east-1"

# Execução com usuário limitado
sudo -u backup-user python3 cs-insights --region us-east-1

# Logs seguros
python3 cs-insights --region us-east-1 2>&1 | tee -a /var/log/backup-analysis.log
```

## Monitoramento e Métricas

### Métricas de Execução

```python
# Métricas coletadas automaticamente
execution_metrics = {
    'start_time': datetime.now(),
    'end_time': None,
    'duration_seconds': 0,
    'resources_processed': {
        'ec2_instances': 0,
        'rds_instances': 0,
        'ebs_volumes': 0,
        'snapshots': 0
    },
    'api_calls': {
        'total': 0,
        'successful': 0,
        'failed': 0,
        'retried': 0
    },
    'errors': [],
    'warnings': []
}
```

### Integração com Monitoramento (Futuro)

```python
# CloudWatch Metrics
def send_cloudwatch_metrics(self, metrics):
    cloudwatch = self.session.client('cloudwatch')

    cloudwatch.put_metric_data(
        Namespace='CSInsights',
        MetricData=[
            {
                'MetricName': 'ExecutionDuration',
                'Value': metrics['duration_seconds'],
                'Unit': 'Seconds'
            },
            {
                'MetricName': 'ResourcesProcessed',
                'Value': sum(metrics['resources_processed'].values()),
                'Unit': 'Count'
            }
        ]
    )
```

## Troubleshooting Técnico

### Debug de Performance

```python
# Profiling de performance
import cProfile
import pstats

def profile_execution():
    profiler = cProfile.Profile()
    profiler.enable()

    # Execução principal
    insights.generate_report()

    profiler.disable()
    stats = pstats.Stats(profiler)
    stats.sort_stats('cumulative')
    stats.print_stats(20)  # Top 20 funções mais lentas
```

### Análise de Memória

```python
# Monitoramento de memória
import psutil
import os

def log_memory_usage(step_name):
    process = psutil.Process(os.getpid())
    memory_mb = process.memory_info().rss / 1024 / 1024
    log_debug_data(f'Memory Usage - {step_name}', f'{memory_mb:.2f} MB')
```

---

**CS Insights Architecture** - Documentação técnica completa para desenvolvedores e administradores de sistema.
