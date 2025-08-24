"""
Paleta de Cores Corporativa - CS Insights
Design profissional e business-oriented
"""

# Cores Primárias Corporativas
PRIMARY_COLORS = {
    'navy_blue': '#1e3a8a',      # Azul corporativo principal
    'steel_blue': '#334155',     # Azul aço para contraste
    'slate_gray': '#475569',     # Cinza ardósia
    'emerald': '#059669',        # Verde esmeralda para sucesso
    'white': '#ffffff'           # Branco puro
}

# Cores de Status e Alertas
STATUS_COLORS = {
    'success': '#10b981',        # Verde sucesso
    'warning': '#f59e0b',        # Âmbar para avisos
    'danger': '#dc2626',         # Vermelho para erros
    'info': '#3b82f6',          # Azul para informações
    'neutral': '#6b7280'         # Cinza neutro
}

# Cores de Fundo
BACKGROUND_COLORS = {
    'primary': '#f8fafc',        # Fundo principal claro
    'secondary': '#f1f5f9',      # Fundo secundário
    'dark': '#0f172a',          # Fundo escuro
    'card': '#ffffff',          # Fundo de cards
    'muted': '#f8fafc'          # Fundo suave
}

# Paleta para Gráficos
CHART_COLORS = [
    '#1e3a8a',  # Navy blue
    '#059669',  # Emerald
    '#f59e0b',  # Amber
    '#dc2626',  # Red
    '#3b82f6',  # Blue
    '#8b5cf6',  # Purple
    '#06b6d4',  # Cyan
    '#84cc16',  # Lime
    '#f97316',  # Orange
    '#ec4899'   # Pink
]

# Gradientes Corporativos
GRADIENTS = {
    'primary': 'linear-gradient(135deg, #1e3a8a 0%, #334155 100%)',
    'success': 'linear-gradient(135deg, #059669 0%, #10b981 100%)',
    'header': 'linear-gradient(135deg, #0f172a 0%, #1e3a8a 100%)'
}

# Mapeamento de Severidade
SEVERITY_MAPPING = {
    'critical': {
        'color': STATUS_COLORS['danger'],
        'background': '#fef2f2',
        'border': STATUS_COLORS['danger'],
        'text': '#7f1d1d'
    },
    'high': {
        'color': STATUS_COLORS['warning'],
        'background': '#fffbeb',
        'border': STATUS_COLORS['warning'],
        'text': '#92400e'
    },
    'medium': {
        'color': STATUS_COLORS['info'],
        'background': '#eff6ff',
        'border': STATUS_COLORS['info'],
        'text': '#1e40af'
    },
    'low': {
        'color': STATUS_COLORS['success'],
        'background': '#f0fdf4',
        'border': STATUS_COLORS['success'],
        'text': '#166534'
    },
    'unknown': {
        'color': STATUS_COLORS['neutral'],
        'background': '#f9fafb',
        'border': STATUS_COLORS['neutral'],
        'text': '#374151'
    }
}

# Funções utilitárias
def get_primary_color():
    """Retorna a cor primária principal"""
    return PRIMARY_COLORS['navy_blue']

def get_chart_colors():
    """Retorna a paleta de cores para gráficos"""
    return CHART_COLORS

def get_background_colors():
    """Retorna as cores de fundo"""
    return BACKGROUND_COLORS

def get_status_color(status):
    """Retorna cor baseada no status"""
    return STATUS_COLORS.get(status, STATUS_COLORS['neutral'])

def get_gradient(type='primary'):
    """Retorna gradiente baseado no tipo"""
    return GRADIENTS.get(type, GRADIENTS['primary'])

