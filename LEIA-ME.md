# Laranjosé 2.0 — Java / Spring Boot / PostgreSQL

Backend REST **sem front-end**, preparado para consumir as três tabelas existentes
do projeto Receitas da Vovó 2.0:
`receitas`, `ingredientes`, `receita_ingredientes`.

## O que o código faz

- Busca a categoria `DOCE`, `SALGADO`, `MOLHO` ou `TANTO_FAZ`.
- Recebe os **IDs** dos ingredientes da cozinha (o catálogo vem do banco).
- `PODE_PREPARAR`: todos os IDs obrigatórios distintos estão disponíveis.
- `QUASE_LA`: falta **um único** ID obrigatório distinto.
- `INCOMPLETA`: faltam dois ou mais IDs obrigatórios distintos.
- Ingredientes opcionais **nunca bloqueiam** a receita.
- Ingredientes repetidos em massa e cobertura contam uma vez para disponibilidade,
  mas todas as descrições originais continuam salvas no resultado.
- Registros sem ingredientes obrigatórios (exemplo real: ID 101, apenas montagem)
  ficam fora das sugestões automáticas. Ainda podem ser abertos pelo ID.
- O `modo_preparo` vem como **uma String única**, do banco, sem dividir etapas.
- Nem o motor nem a API utilizam IA generativa.

## Pré-requisitos

- Java 21; Maven 3.6.3+; PostgreSQL 12+.
- PostgreSQL com as tabelas criadas e populadas. Execute **ou** o SQL completo
  **ou** crie as tabelas via Code First e execute o seed, nunca ambos.
- O backend **não executa o seed** e **não altera tabelas** (`ddl-auto=validate`).

## Executar

1. Abra a pasta `laranjose-backend` no IntelliJ como projeto Maven.
2. Ajuste estas variáveis (ou edite `src/main/resources/application.properties`):
   `DB_URL=jdbc:postgresql://localhost:5432/receitas_da_vovo`,
   `DB_USER=postgres` e `DB_PASSWORD=...`.
3. Execute `mvn spring-boot:run`.
4. Teste `http://localhost:8080/api/ingredientes`.

## Endpoints

**GET `/api/ingredientes`** — retorna IDs e nomes padronizados para montar o seletor do front.

**GET `/api/categorias`** — fornece as quatro opções.

**POST `/api/laranjose/recomendar`** — corpo de exemplo:

```json
{
  "categoria": "DOCE",
  "ingredienteIds": [4, 12, 51, 55, 72, 86, 101],
  "incluirIncompletas": false
}
```

Na receita ID 001, a lista acima possui todos os obrigatórios exceto o chocolate
granulado (ID 38). Logo, ela aparece em `quaseLa`; se você adicionar 38,
passa para `podePreparar`. O coco (ID 41) é opcional e não bloqueia.

Retorno agrupado em `podePreparar`, `quaseLa` e `incompletas`; contagens totais
independentemente de `incluirIncompletas`. Cada receita inclui obrigatórios,
opcionais, quantidades originais e ingredientes faltantes.

**GET `/api/receitas/1`** — informações completas da receita ID 001,
incluindo `modoPreparo` como String e duas listas de ingredientes.

### Teste no PowerShell (Windows)

```powershell
$corpo = @{ categoria = "DOCE"; ingredienteIds = @(4,12,51,55,72,86,101); incluirIncompletas = $false } | ConvertTo-Json
Invoke-RestMethod -Uri "http://localhost:8080/api/laranjose/recomendar" -Method POST -ContentType "application/json" -Body $corpo
```

## Atenção: o que ainda NÃO é tratado

1. O motor verifica **presença**, não estoque/quantidade disponível; ter ovos não garante 8 unidades.
2. A seleção é por **ID exato**. Não tenta adivinhar que 'fermento em pó' e
   'fermento (tipo não especificado)' são intercambiáveis. Sinônimos e alternativas
   podem ser adicionados depois, com regras revisadas.
3. Algumas receitas no TXT são partes de outras (massa/recheio/montagem),
   ainda catalogadas separadamente; a aplicação preserva os 120 IDs.
4. A equipe deve verificar o significado dos 127 ingredientes cadastrados
   antes da entrega final, em especial registros de alternativas e itens ambíguos.
5. A configuração CORS atende portas de desenvolvimento locais; atualizar após definir o domínio do front.

## Para quem faz o banco

O mapeamento JPA exige os nomes de colunas e tipos usados no SQL anterior.
Se o colega mudou nomes/colunas, ajustem as entidades Java antes de iniciar.
**Não** rodar `ddl-auto=create` ou `update` sobre banco preenchido sem planejamento.

## Testes

- `mvn test`: roda testes unitários do algoritmo (sem precisar de PostgreSQL).
- `mvn spring-boot:run`: requer PostgreSQL acessível.
- Para testar via interface gráfica, use Postman ou Insomnia; o front HTML/CSS/JS fica para a próxima etapa.

## Teste rápido sem Maven e sem banco (somente lógica)

Na raiz do projeto, com Java 21 instalado:

```bash
mkdir -p build/test-classes
javac -encoding UTF-8 -d build/test-classes src/main/java/br/com/receitasdavovo/laranjose/motor/MotorLaranjose.java src/test-tools/SmokeMotor.java
java -cp build/test-classes SmokeMotor
```

Esse teste verifica o motor puro, mas **não** prova a conexão ao PostgreSQL nem o funcionamento HTTP.

## NOVO — Catálogo de receitas para a Home (Doce / Salgado / Molho)

Arquivo adicionado: `src/main/java/br/com/receitasdavovo/laranjose/api/CatalogoReceitasController.java`.
Utiliza o `ReceitaRepository` que já existia e **não altera** o motor do Laranjosé.

**GET `/api/receitas`** — lista todas as receitas, ordenadas por ID.

**GET `/api/receitas?categoria=DOCE`** — lista somente as receitas doces.

**GET `/api/receitas?categoria=SALGADO`** — lista somente as receitas salgadas.

**GET `/api/receitas?categoria=MOLHO`** — lista somente molhos/temperos.

**GET `/api/receitas?categoria=TANTO_FAZ`** — lista todas as receitas.

A categoria não diferencia maiúsculas e minúsculas; valores inválidos retornam HTTP 400.
Uma resposta de catálogo possui a estrutura:

```json
[
  { "id": 1, "nome": "Bolo formigueiro", "categoria": "DOCE", "imagem": "13(1).png" }
]
```

- Os dados são consultados no PostgreSQL; nenhuma receita ou imagem foi embutida no Java.
- O campo `imagem` retorna **somente o texto do caminho** que foi salvo no banco.
  O frontend precisa resolver esse caminho para uma URL pública válida e disponibilizar
  os arquivos de imagem (ex.: em uma pasta pública do site ou serviço de arquivos).
- `GET /api/receitas/{id}` continua funcionando para exibir ingredientes e modo de preparo.
- O recurso **não cria nem popula** o banco: depende do Code First e do seed combinados.
- Compatível com as colunas já mapeadas em `ReceitaEntity`: `id`, `nome`,
  `categoria`, `imagem` e `modo_preparo`.
- A rota de catálogo retorna **dados de cards**, sem transferir desnecessariamente
  ingredientes e modo de preparo de todas as receitas.

### Exemplo de integração (JavaScript do front-end)

```javascript
async function buscarReceitas(categoria) {
  const url = `http://localhost:8080/api/receitas?categoria=${encodeURIComponent(categoria)}`;
  const resposta = await fetch(url);
  if (!resposta.ok) throw new Error(`Falha ao listar receitas: ${resposta.status}`);
  return resposta.json();
}

// Na página de doces:
buscarReceitas("DOCE").then(receitas => console.log(receitas));
```

O endereço do backend e a forma de servir as imagens devem ser ajustados
quando o site for publicado. O código acima apenas demonstra o consumo da API.

### Testes adicionados

`src/test/java/br/com/receitasdavovo/laranjose/api/CatalogoReceitasControllerTest.java`:
confere categoria, retorno do caminho da imagem, categoria vazia e HTTP 400.
Execute `mvn test` com Maven instalado; estes são testes unitários, sem conexão com o banco.
