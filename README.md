# CS Insights

![CS Insights](https://img.shields.io/badge/CS%20Insights-orange)
![Python](https://img.shields.io/badge/Python-3.7%2B-blue)
![License](https://img.shields.io/badge/License-MIT-green)

CS Insights é uma ferramenta avançada de análise de cobertura de backup para recursos AWS. Ela fornece insights detalhados sobre o status de proteção dos seus recursos na nuvem, identificando lacunas de backup e oportunidades de otimização.

## 🚀 Funcionalidades Principais

### Análise Abrangente de Recursos

- **Instâncias EC2**: Estado, tipo, volumes anexados e cobertura de backup
- **Instâncias RDS**: Configurações de backup automático e retenção
- **Volumes EBS**: Tipos, tamanhos, criptografia e snapshots
- **Snapshots**: Análise de ciclo de vida e identificação de órfãos
- **Elastic IPs**: Status de uso e estimativa de custos
- **AWS Backup**: Jobs, planos e recursos protegidos

### Relatórios Interativos

- **Dashboard HTML**: Interface visual com gráficos e métricas
- **Dados JSON**: Formato estruturado para integração
- **Métricas de Qualidade**: Score de proteção por recurso
- **Análise de Custos**: Identificação de recursos não utilizados

### Recursos Avançados

- **Retry Automático**: Tratamento inteligente de falhas de API
- **Logging Estruturado**: Rastreamento detalhado de execução
- **Validação de Região**: Verificação automática de conectividade
- **Suporte a Perfis**: Múltiplas contas e ambientes AWS

## 📋 Quick Start

### 1. Pré-requisitos

```bash
# Python 3.7 ou superior
python3 --version

# AWS CLI configurado
aws configure list
```

### 2. Instalação

```bash
# Instalar dependências
pip install -r requirements.txt

# Verificar instalação
python3 cs-insights --help
```

### 3. Execução Básica

```bash
# Análise simples
python3 cs-insights --region us-east-1

# Com perfil específico
python3 cs-insights --profile producao --region sa-east-1

# Modo debug
python3 cs-insights --region us-east-1 --debug
```

### 4. Visualizar Resultados

Após a execução, abra o arquivo HTML gerado:

```bash
# Exemplo de arquivo gerado
open backup-insights-20240115-143022.html
```

## 📊 Estrutura do Projeto

```
backup-analyses/
├── cs-insights              # Script principal
├── template.tpl             # Template HTML do relatório
├── brand_colors.py          # Configurações de cores corporativas
├── requirements.txt         # Dependências Python
├── HOWTO.md                # Guia detalhado de uso
├── README.md               # Este arquivo
├── ARCHITECTURE.md         # Documentação técnica
└── backup-insights-*.html  # Relatórios gerados
```

## 🔧 Configuração

### Credenciais AWS

```bash
# Opção 1: AWS CLI
aws configure

# Opção 2: Variáveis de ambiente
export AWS_ACCESS_KEY_ID="sua-access-key"
export AWS_SECRET_ACCESS_KEY="sua-secret-key"
export AWS_DEFAULT_REGION="us-east-1"
```

### Permissões Necessárias

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "ec2:Describe*",
        "rds:Describe*",
        "backup:List*",
        "backup:Get*"
      ],
      "Resource": "*"
    }
  ]
}
```

## 📈 Interpretação dos Resultados

### Dashboard Principal

- **Taxa de Cobertura**: Percentual de recursos com backup
- **Recursos Críticos**: Instâncias sem proteção
- **Distribuição por Tipo**: Análise por categoria de recurso
- **Tendências**: Evolução da cobertura ao longo do tempo

### Níveis de Qualidade

- 🟢 **Excelente (90-100%)**: Backup diário com retenção adequada
- 🟡 **Bom (70-89%)**: Backup regular com pequenas lacunas
- 🟠 **Regular (50-69%)**: Configuração de backup inadequada
- 🔴 **Ruim (0-49%)**: Sem backup ou configuração deficiente

## 📋 Modelo de Dados JSON

O relatório JSON gerado segue esta estrutura:

```json
{
  "metadata": {
    "generated_at": "2024-01-15T14:30:22Z",
    "region": "us-east-1",
    "profile": "default",
    "execution_time": "45.2s",
    "version": "2.1.0"
  },
  "summary": {
    "total_resources": 156,
    "protected_resources": 124,
    "unprotected_resources": 32,
    "backup_coverage_percentage": 79.5,
    "total_ec2_instances": 45,
    "total_rds_instances": 12,
    "total_ebs_volumes": 78,
    "total_snapshots": 234,
    "total_elastic_ips": 8,
    "estimated_monthly_cost_unused_eips": 24.0
  },
  "ec2_instances": [
    {
      "instance_id": "i-1234567890abcdef0",
      "name": "web-server-prod",
      "instance_type": "t3.medium",
      "state": "running",
      "availability_zone": "us-east-1a",
      "launch_time": "2024-01-10T10:30:00Z",
      "backup_status": "protected",
      "backup_quality": {
        "score": 95,
        "level": "Excelente",
        "details": "Backup diário com retenção de 30 dias"
      },
      "volume_count": 2,
      "volumes": [
        {
          "volume_id": "vol-1234567890abcdef0",
          "size_gb": 20,
          "volume_type": "gp3",
          "encrypted": true,
          "backup_status": "protected"
        }
      ],
      "tags": {
        "Environment": "production",
        "Team": "backend"
      }
    }
  ],
  "rds_instances": [
    {
      "db_instance_identifier": "prod-database",
      "engine": "mysql",
      "engine_version": "8.0.35",
      "db_instance_class": "db.t3.medium",
      "db_instance_status": "available",
      "availability_zone": "us-east-1a",
      "multi_az": true,
      "backup_retention_period": 7,
      "preferred_backup_window": "03:00-04:00",
      "backup_status": "protected",
      "automated_backup_enabled": true,
      "tags": {
        "Environment": "production"
      }
    }
  ],
  "ebs_volumes": [
    {
      "volume_id": "vol-1234567890abcdef0",
      "size_gb": 100,
      "volume_type": "gp3",
      "iops": 3000,
      "state": "in-use",
      "availability_zone": "us-east-1a",
      "encrypted": true,
      "attached_instance": "i-1234567890abcdef0",
      "device_name": "/dev/sda1",
      "snapshot_count": 15,
      "backup_status": "protected",
      "tags": {
        "Name": "web-server-root"
      }
    }
  ],
  "snapshots": [
    {
      "snapshot_id": "snap-1234567890abcdef0",
      "volume_id": "vol-1234567890abcdef0",
      "size_gb": 8,
      "start_time": "2024-01-15T02:00:00Z",
      "state": "completed",
      "progress": "100%",
      "age_days": 1,
      "category": "recent",
      "encrypted": true,
      "tags": {
        "CreatedBy": "AWS Backup"
      }
    }
  ],
  "elastic_ips": [
    {
      "allocation_id": "eipalloc-1234567890abcdef0",
      "public_ip": "203.0.113.1",
      "name": "web-server-ip",
      "status": "in-use",
      "domain": "vpc",
      "instance_id": "i-1234567890abcdef0",
      "network_interface_id": "eni-1234567890abcdef0",
      "association_id": "eipassoc-1234567890abcdef0",
      "in_use": true,
      "estimated_monthly_cost": 0.0
    }
  ],
  "backup_analysis": {
    "coverage_by_type": {
      "ec2": {
        "total": 45,
        "protected": 38,
        "unprotected": 7,
        "coverage_percentage": 84.4
      },
      "rds": {
        "total": 12,
        "protected": 12,
        "unprotected": 0,
        "coverage_percentage": 100.0
      },
      "ebs": {
        "total": 78,
        "protected": 65,
        "unprotected": 13,
        "coverage_percentage": 83.3
      }
    },
    "backup_jobs": {
      "total_jobs": 156,
      "successful_jobs": 148,
      "failed_jobs": 8,
      "success_rate": 94.9
    },
    "orphaned_resources": {
      "snapshots": 12,
      "volumes": 3
    }
  },
  "cost_analysis": {
    "unused_elastic_ips": {
      "count": 2,
      "estimated_monthly_cost": 7.2
    },
    "old_snapshots": {
      "count": 45,
      "total_size_gb": 890,
      "estimated_monthly_cost": 44.5
    }
  }
}
```

## 🔗 Links Úteis

- **[HOWTO.md](./HOWTO.md)** - Guia detalhado passo a passo
- **[ARCHITECTURE.md](./ARCHITECTURE.md)** - Documentação técnica completa
- **[AWS Backup Documentation](https://docs.aws.amazon.com/backup/)** - Documentação oficial AWS
- **[Boto3 Documentation](https://boto3.amazonaws.com/v1/documentation/api/latest/index.html)** - SDK Python para AWS

## 🤝 Contribuição

### Reportar Problemas

1. Verificar logs de debug (`--debug`)
2. Consultar seção de troubleshooting no HOWTO.md
3. Verificar permissões AWS necessárias

### Melhorias Sugeridas

- Suporte a múltiplas regiões em uma execução
- Integração com AWS Cost Explorer
- Alertas automáticos por email/Slack
- Análise de tendências históricas
- Suporte a AWS Organizations

## 📝 Changelog

### v2.1.0 (2024-01-15)

- ✅ Correção de bugs no dashboard HTML
- ✅ Melhoria na análise de volumes EBS
- ✅ Adição de métricas de custo para Elastic IPs
- ✅ Otimização de performance para contas grandes

### v2.0.0 (2024-01-10)

- ✅ Refatoração completa da arquitetura
- ✅ Novo dashboard HTML interativo
- ✅ Análise de qualidade de backup
- ✅ Suporte a retry automático
- ✅ Logging estruturado

## 📄 Licença

Este projeto está licenciado sob a Licença MIT - veja o arquivo LICENSE para detalhes.

## 🆘 Suporte

Para suporte técnico:

1. Consulte o [HOWTO.md](./HOWTO.md) para problemas comuns
2. Verifique a [documentação técnica](./ARCHITECTURE.md)
3. Execute com `--debug` para logs detalhados
4. Verifique status dos serviços AWS na região

---

**CS Insights** - Transformando dados AWS em insights acionáveis para melhor proteção dos seus recursos na nuvem.
