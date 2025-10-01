# Script para configurar e executar os testes Robot Framework
# Execute este script no PowerShell como administrador

Write-Host "=== Configurando ambiente Robot Framework ===" -ForegroundColor Green

# Verificar se Python está instalado
try {
    $pythonVersion = py --version 2>&1
    Write-Host "Python encontrado: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "ERRO: Python não encontrado!" -ForegroundColor Red
    Write-Host "Por favor, instale o Python em: https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "Certifique-se de marcar 'Add Python to PATH' durante a instalação" -ForegroundColor Yellow
    exit 1
}

# Verificar se pip está disponível
Write-Host "Verificando pip..." -ForegroundColor Yellow
$pipOutput = py -m pip --version 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Pip encontrado: $pipOutput" -ForegroundColor Green
} else {
    Write-Host "AVISO: Problema com pip detectado!" -ForegroundColor Yellow
    Write-Host "Saída: $pipOutput" -ForegroundColor Red
    Write-Host "Tentando instalar/reparar pip..." -ForegroundColor Yellow
    
    # Tentar baixar e instalar get-pip.py
    try {
        Invoke-WebRequest -Uri "https://bootstrap.pypa.io/get-pip.py" -OutFile "get-pip.py"
        py get-pip.py
        Remove-Item "get-pip.py"
        Write-Host "Pip instalado com sucesso!" -ForegroundColor Green
    } catch {
        Write-Host "ERRO: Não foi possível instalar pip automaticamente!" -ForegroundColor Red
        Write-Host "Por favor, reinstale o Python com pip habilitado ou instale pip manualmente" -ForegroundColor Yellow
        Write-Host "Instruções: https://pip.pypa.io/en/stable/installation/" -ForegroundColor Cyan
        exit 1
    }
}

# Instalar dependências
Write-Host "Instalando dependências Robot Framework..." -ForegroundColor Yellow
py -m pip install -r requirements.txt

if ($LASTEXITCODE -eq 0) {
    Write-Host "Dependências instaladas com sucesso!" -ForegroundColor Green
} else {
    Write-Host "ERRO ao instalar dependências!" -ForegroundColor Red
    exit 1
}

# Verificar instalação do Robot Framework
try {
    $robotVersion = py -m robot --version 2>&1
    Write-Host "Robot Framework instalado: $robotVersion" -ForegroundColor Green
} catch {
    Write-Host "ERRO: Robot Framework não foi instalado corretamente!" -ForegroundColor Red
    Write-Host "Tentando usar comando robot diretamente..." -ForegroundColor Yellow
    try {
        $robotVersion = robot --version 2>&1
        Write-Host "Robot Framework instalado: $robotVersion" -ForegroundColor Green
    } catch {
        Write-Host "ERRO: Robot Framework não acessível!" -ForegroundColor Red
        exit 1
    }
}

Write-Host "=== Ambiente configurado com sucesso! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Para executar os testes, use um dos comandos:" -ForegroundColor Cyan
Write-Host "  robot tests/                              # Executar todos os testes" -ForegroundColor White
Write-Host "  robot tests/suite_completa_login.robot    # Executar suite completa" -ForegroundColor White
Write-Host "  robot --include positivo tests/           # Apenas testes positivos" -ForegroundColor White
Write-Host "  robot --include negativo tests/           # Apenas testes negativos" -ForegroundColor White
Write-Host ""
Write-Host "Verifique o arquivo 'comandos_execucao.txt' para mais opções" -ForegroundColor Cyan