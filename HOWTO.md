# HOWTO - CS Insights

Guia passo a passo para utilização da ferramenta CS Insights para análise de recursos AWS e cobertura de backup.

## Pré-requisitos

### 1. Dependências do Sistema
- Python 3.7 ou superior
- pip (gerenciador de pacotes Python)
- Acesso à internet para instalação de dependências

### 2. Credenciais AWS
- Conta AWS ativa
- Usuário IAM com permissões adequadas (veja seção de Permissões)
- AWS CLI configurado OU variáveis de ambiente configuradas

### 3. Permissões AWS Necessárias
O usuário IAM deve ter as seguintes permissões:

```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "ec2:DescribeInstances",
                "ec2:DescribeVolumes",
                "ec2:DescribeSnapshots",
                "ec2:DescribeAddresses",
                "rds:DescribeDBInstances",
                "rds:DescribeDBSnapshots",
                "backup:ListBackupJobs",
                "backup:ListBackupPlans",
                "backup:ListBackupVaults",
                "backup:GetBackupPlan",
                "backup:ListProtectedResources"
            ],
            "Resource": "*"
        }
    ]
}
```

## Instalação

### 1. Instalar Dependências Python
```bash
pip install -r requirements.txt
```

### 2. Verificar Instalação
```bash
python3 cs-insights --help
```

## Configuração de Credenciais AWS

### Opção 1: AWS CLI (Recomendado)
```bash
aws configure
```
Insira:
- AWS Access Key ID
- AWS Secret Access Key
- Default region (ex: us-east-1)
- Default output format (json)

### Opção 2: Variáveis de Ambiente
```bash
export AWS_ACCESS_KEY_ID="sua-access-key"
export AWS_SECRET_ACCESS_KEY="sua-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```

### Opção 3: Perfis AWS
```bash
# Configurar perfil específico
aws configure --profile meu-perfil

# Usar perfil na execução
python3 cs-insights --profile meu-perfil --region us-east-1
```

## Uso Básico

### 1. Execução Simples
```bash
python3 cs-insights --region us-east-1
```

### 2. Especificar Região
```bash
python3 cs-insights --region sa-east-1
```

### 3. Usar Perfil AWS Específico
```bash
python3 cs-insights --profile producao --region us-west-2
```

### 4. Modo Debug
```bash
python3 cs-insights --region us-east-1 --debug
```

## Parâmetros de Execução

| Parâmetro | Obrigatório | Descrição | Exemplo |
|-----------|-------------|-----------|----------|
| `--region` | Sim | Região AWS para análise | `--region us-east-1` |
| `--profile` | Não | Perfil AWS a ser usado | `--profile producao` |
| `--debug` | Não | Ativa modo debug detalhado | `--debug` |
| `--help` | Não | Exibe ajuda dos parâmetros | `--help` |

## Processo de Execução

### 1. Inicialização
- Validação de credenciais AWS
- Verificação de conectividade
- Validação da região especificada

### 2. Coleta de Dados
O script coleta informações sobre:
- **Instâncias EC2**: Estado, tipo, zona de disponibilidade, volumes anexados
- **Instâncias RDS**: Engine, versão, classe, configurações de backup
- **Volumes EBS**: Tipo, tamanho, IOPS, snapshots, status de criptografia
- **Snapshots**: Idade, tamanho, ciclo de vida
- **Elastic IPs**: Status de uso, custos estimados
- **Jobs de Backup**: Planos, vaults, recursos protegidos

### 3. Análise e Processamento
- Análise de cobertura de backup
- Categorização de recursos por status de proteção
- Cálculo de métricas de qualidade
- Identificação de recursos órfãos

### 4. Geração de Relatórios
- Relatório JSON detalhado
- Relatório HTML interativo
- Dashboard com métricas visuais

## Interpretação dos Resultados

### Arquivos Gerados

1. **`backup-insights-YYYYMMDD-HHMMSS.json`**
   - Dados brutos em formato JSON
   - Contém todos os recursos coletados
   - Útil para integração com outras ferramentas

2. **`backup-insights-YYYYMMDD-HHMMSS.html`**
   - Relatório visual interativo
   - Dashboard com gráficos e métricas
   - Tabelas detalhadas por tipo de recurso

### Dashboard Principal

#### Métricas de Cobertura
- **Total de Recursos**: Número total de recursos analisados
- **Recursos Protegidos**: Recursos com backup configurado
- **Recursos Desprotegidos**: Recursos sem backup
- **Taxa de Cobertura**: Percentual de recursos protegidos

#### Análise por Tipo de Recurso

**EC2 Instances**
- Estado das instâncias (running, stopped, etc.)
- Cobertura de backup por instância
- Score de qualidade de backup (0-100%)
- Volumes anexados e seu status de backup

**RDS Instances**
- Configurações de backup automático
- Período de retenção
- Janelas de backup
- Status Multi-AZ

**EBS Volumes**
- Tipos de volume (gp2, gp3, io1, etc.)
- Tamanhos e utilização
- Status de criptografia
- Frequência de snapshots

**Snapshots**
- Distribuição por idade
- Tamanho total ocupado
- Snapshots órfãos (sem volume origem)

**Elastic IPs**
- IPs em uso vs. não utilizados
- Estimativa de custos para IPs não utilizados

### Níveis de Qualidade de Backup

- **Excelente (90-100%)**: Backup diário com retenção adequada
- **Bom (70-89%)**: Backup regular com algumas lacunas
- **Regular (50-69%)**: Backup esporádico ou configuração inadequada
- **Ruim (0-49%)**: Sem backup ou configuração muito deficiente

## Troubleshooting

### Problemas Comuns

#### 1. Erro de Credenciais
```
ERROR: Unable to locate credentials
```
**Solução**: Verificar configuração do AWS CLI ou variáveis de ambiente

#### 2. Erro de Permissões
```
ERROR: User is not authorized to perform: ec2:DescribeInstances
```
**Solução**: Verificar se o usuário IAM tem as permissões necessárias

#### 3. Região Inválida
```
ERROR: Invalid region specified
```
**Solução**: Usar uma região AWS válida (ex: us-east-1, sa-east-1)

#### 4. Timeout de Conexão
```
ERROR: Connection timeout
```
**Solução**: Verificar conectividade com internet e configurações de proxy

#### 5. Erro de Dependências
```
ModuleNotFoundError: No module named 'boto3'
```
**Solução**: Instalar dependências com `pip install -r requirements.txt`

### Logs de Debug

Para diagnóstico detalhado, use o modo debug:
```bash
python3 cs-insights --region us-east-1 --debug
```

Os logs incluem:
- Detalhes de cada chamada à API AWS
- Tempo de execução de cada etapa
- Contadores de recursos processados
- Erros detalhados com stack trace

### Limitações Conhecidas

1. **Rate Limiting**: Para contas com muitos recursos, pode haver throttling da API AWS
2. **Regiões**: Análise limitada a uma região por execução
3. **Recursos Cross-Region**: Snapshots e backups cross-region podem não ser detectados
4. **Permissões**: Recursos inacessíveis devido a permissões não aparecem no relatório

## Exemplos Práticos

### Análise de Produção
```bash
# Análise completa do ambiente de produção
python3 cs-insights --profile producao --region us-east-1
```

### Análise de Desenvolvimento
```bash
# Análise rápida do ambiente de desenvolvimento
python3 cs-insights --profile dev --region us-west-2 --debug
```

### Análise Multi-Região (executar separadamente)
```bash
# Região principal
python3 cs-insights --region us-east-1

# Região secundária
python3 cs-insights --region us-west-2

# Região Brasil
python3 cs-insights --region sa-east-1
```

## Automatização

### Script de Execução Diária
```bash
#!/bin/bash
# backup-analysis.sh

DATE=$(date +%Y%m%d)
REGION="us-east-1"
PROFILE="producao"

echo "Iniciando análise de backup - $DATE"
python3 /path/to/cs-insights --profile $PROFILE --region $REGION

if [ $? -eq 0 ]; then
    echo "Análise concluída com sucesso"
    # Enviar relatório por email ou upload para S3
else
    echo "Erro na análise de backup"
    exit 1
fi
```

### Cron Job
```bash
# Executar diariamente às 6:00 AM
0 6 * * * /path/to/backup-analysis.sh >> /var/log/backup-analysis.log 2>&1
```

## Integração com Outras Ferramentas

### Parsing do JSON
```python
import json

# Carregar dados do relatório
with open('backup-insights-20240115-143022.json', 'r') as f:
    data = json.load(f)

# Acessar métricas
print(f"Total de instâncias EC2: {data['summary']['total_ec2_instances']}")
print(f"Taxa de cobertura: {data['summary']['backup_coverage_percentage']}%")
```

### Alertas Baseados em Métricas
```bash
# Verificar taxa de cobertura e alertar se < 80%
COVERAGE=$(python3 -c "import json; data=json.load(open('backup-insights-latest.json')); print(data['summary']['backup_coverage_percentage'])")

if [ "$COVERAGE" -lt 80 ]; then
    echo "ALERTA: Taxa de cobertura de backup baixa: $COVERAGE%"
    # Enviar alerta
fi
```

## Suporte

Para problemas não cobertos neste guia:
1. Verificar logs de debug
2. Consultar documentação da AWS sobre as APIs utilizadas
3. Verificar status dos serviços AWS na região
4. Revisar configurações de rede e proxy se aplicável