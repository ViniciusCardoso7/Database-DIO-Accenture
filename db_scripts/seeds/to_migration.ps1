#pegar o diretorio atual
$scriptDirectory = -Path $MyInvocation.MyCommand.Definition -Parent 

#Arquivo saida com todos os Sql
$outputFile = Join-path -Path $scriptDirectory -ChildPath "migration.sql"

#Verifica se arquivo ja existe se existe, deleta o arquivo
if (Teste-Path $outputFile){
    Remove-Item $outputFile
}

#Pega Conteudo dos Arquivos
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter *.sql | Sort-Object Name

#Concatena Arquivos
foreach($file in $sqlFiles){
    Get-Content $file.FullName | Out-File -Append -FilePath $outputFile "GO" | Out-File -Append -FilePath $outputFile
}

Write-Host "Todos os arquivos SQL foram concatenados em $outputFile"