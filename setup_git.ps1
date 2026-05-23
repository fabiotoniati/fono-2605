# Script de Integração Git e Push para o GitHub
# Projeto: Sfarah Odontologia Premium
# Repositório de Destino: https://github.com/fabiotoniati/fono-2605.git

Write-Host "Iniciando a vinculacao com o repositorio remoto..." -ForegroundColor Cyan

# 1. Verificar se o remote 'origin' ja existe, se sim, remover para evitar conflitos
$existingRemote = git remote get-url origin 2>$null
if ($existingRemote) {
    Write-Host "Removendo origin existente ($existingRemote)..." -ForegroundColor Yellow
    git remote remove origin
}

# 2. Adicionar o novo remote origin do GitHub
Write-Host "Adicionando o repositorio remoto: https://github.com/fabiotoniati/fono-2605.git" -ForegroundColor Green
git remote add origin https://github.com/fabiotoniati/fono-2605.git

# 3. Garantir branch padrão como main
Write-Host "Configurando a branch padrao como 'main'..." -ForegroundColor Green
git branch -M main

# 4. Instrucoes de autenticacao e push
Write-Host "`nPronto! Para enviar seus arquivos ao GitHub com seguranca, execute o seguinte comando no terminal:" -ForegroundColor Yellow
Write-Host "git push -u origin main" -ForegroundColor Cyan
Write-Host "`nCaso queira tentar enviar automaticamente agora por este script, pressione S ou ENTER. Pressione N para apenas salvar a configuracao e sair." -ForegroundColor White

$input = Read-Host "Deseja fazer o push agora? (S/N)"
if ($input -eq "S" -or $input -eq "s" -or $input -eq "") {
    Write-Host "Executando: git push -u origin main..." -ForegroundColor Cyan
    git push -u origin main
} else {
    Write-Host "Configuracoes concluidas localmente com sucesso! Execute 'git push -u origin main' manualmente quando estiver pronto." -ForegroundColor Green
}
