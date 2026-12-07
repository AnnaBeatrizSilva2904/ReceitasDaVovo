$ErrorActionPreference = "Stop"
$base = "http://localhost:8080/api"
Write-Host "Consultando API $base ..."
$ingredientes = @(Invoke-RestMethod "$base/ingredientes")
$doces       = @(Invoke-RestMethod "$base/receitas?categoria=DOCE")
$salgados    = @(Invoke-RestMethod "$base/receitas?categoria=SALGADO")
$molhos      = @(Invoke-RestMethod "$base/receitas?categoria=MOLHO")
Write-Host "Ingredientes: $($ingredientes.Count) [esperado 127]"
Write-Host "Doces: $($doces.Count) [esperado 79]"
Write-Host "Salgados: $($salgados.Count) [esperado 38]"
Write-Host "Molhos: $($molhos.Count) [esperado 3]"
if ($ingredientes.Count -ne 127 -or $doces.Count -ne 79 -or $salgados.Count -ne 38 -or $molhos.Count -ne 3) {
    throw "As contagens diferem da base de demonstracao. Verifique o console do IntelliJ."
}
$corpo = @{ categoria="DOCE"; ingredienteIds=@(4,12,51,55,72,86,101); incluirIncompletas=$false } | ConvertTo-Json
$resposta = Invoke-RestMethod -Method Post -Uri "$base/laranjose/recomendar" -ContentType "application/json" -Body $corpo
Write-Host "Recomendacoes: $($resposta.totalPodePreparar) possiveis; $($resposta.totalQuaseLa) quase la"
Write-Host "OK: Banco de demonstracao carregado e API consultavel."
