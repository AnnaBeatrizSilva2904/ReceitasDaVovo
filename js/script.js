
const API_URL = "http://localhost:8080/api";

let tipoSelecionado = "";
let ingredientesEscolhidos = [];
let todosIngredientes = [];

// Busca os ingredientes associados às receitas da categoria selecionada.
// Um ingrediente presente em doces e salgados aparece nas duas listas.
let requisicaoIngredientes = 0;
async function carregarIngredientes(categoria = "TANTO_FAZ") {
    const requisicaoAtual = ++requisicaoIngredientes;
    const resposta = await fetch(
        `${API_URL}/ingredientes?categoria=${encodeURIComponent(categoria)}`
    );
    if (!resposta.ok) {
        throw new Error(`Erro ao buscar ingredientes: HTTP ${resposta.status}`);
    }
    const dados = await resposta.json();
    // Ignora resultados antigos se o usuário trocou de categoria.
    if (requisicaoAtual !== requisicaoIngredientes) return false;
    todosIngredientes = dados;
    return true;
}

function adicionarMensagem(texto, remetente) {
    const chatBox = document.getElementById("chatBox");
    const msgDiv = document.createElement("div");

    msgDiv.className = `message ${remetente}-message`;
    msgDiv.innerHTML = texto;

    chatBox.appendChild(msgDiv);
    chatBox.scrollTop = chatBox.scrollHeight;
}

// Seleciona o tipo de receita
async function selecionarTipo(tipo) {
    tipoSelecionado = tipo;
    ingredientesEscolhidos = [];

    const textos = {
        doce: "Quero receitas doces! 🍰",
        salgado: "Quero receitas salgadas! 🍔",
        tanto_faz: "Tanto faz, me mostre opções! 🔄"
    };
    const categorias = {
        doce: "DOCE",
        salgado: "SALGADO",
        tanto_faz: "TANTO_FAZ"
    };

    adicionarMensagem(textos[tipo], "user");
    const grid = document.getElementById("ingredientsGrid");
    if (grid) grid.textContent = "Carregando ingredientes...";
    mudarPasso("stepIngredientes");

    try {
        const atual = await carregarIngredientes(categorias[tipo]);
        if (!atual || tipoSelecionado !== tipo) return;
        adicionarMensagem(
            "Excelente! Agora me diga: quais destes ingredientes você tem em mãos?",
            "bot"
        );
        renderizarIngredientes();
    } catch (erro) {
        console.error("Erro ao carregar ingredientes:", erro);
        if (tipoSelecionado !== tipo) return;
        if (grid) grid.textContent = "Não consegui carregar os ingredientes. Verifique a API Java.";
        adicionarMensagem("Não consegui acessar os ingredientes. Verifique se o Java está ligado.", "bot");
    }
}

// Exibe os ingredientes recebidos do backend
function renderizarIngredientes() {
    const grid = document.getElementById("ingredientsGrid");
    grid.innerHTML = "";

    if (todosIngredientes.length === 0) {
        grid.innerHTML = "<p>Nenhum ingrediente encontrado.</p>";
        return;
    }

    const ingredientesOrdenados = [...todosIngredientes].sort(
        (a, b) => a.nome.localeCompare(b.nome, "pt-BR")
    );

    ingredientesOrdenados.forEach(ing => {
        const label = document.createElement("label");
        label.className = "ing-label";

        const checkbox = document.createElement("input");
        checkbox.type = "checkbox";
        checkbox.value = ing.id;
        checkbox.onchange = function () {
            toggleIngrediente(this);
        };

        label.appendChild(checkbox);
        label.appendChild(document.createTextNode(" " + ing.nome));

        grid.appendChild(label);
    });
}

function toggleIngrediente(checkbox) {
    if (checkbox.checked) {
        checkbox.parentElement.classList.add("selected");
    } else {
        checkbox.parentElement.classList.remove("selected");
    }
}

function voltarPasso1() {
    tipoSelecionado = "";
    ingredientesEscolhidos = [];

    const checkboxes = document.querySelectorAll("#ingredientsGrid input[type='checkbox']");
    checkboxes.forEach(cb => {
        cb.checked = false;
        if (cb.parentElement) {
            cb.parentElement.classList.remove("selected");
        }
    });

    const chatBox = document.getElementById("chatBox");
    if (chatBox) {
        chatBox.innerHTML = `
            <div class="message bot-message">
                Olá! Que tipo de receita você está procurando hoje?
            </div>
            <div id="stepTipo" class="control-step active" style="display: flex; gap: 8px; flex-wrap: wrap;">
                <button onclick="selecionarTipo('doce')">
                    <iconify-icon icon="streamline-plump:cake-slice-solid"></iconify-icon>
                    Doces
                </button>
                <button onclick="selecionarTipo('salgado')">
                    <iconify-icon icon="streamline-plump:burger-solid"></iconify-icon>
                    Salgadas
                </button>
                <button onclick="selecionarTipo('tanto_faz')">
                    <iconify-icon icon="streamline-plump:chef-toque-hat-solid"></iconify-icon>
                    Tanto Faz
                </button>
            </div>
        `;
    }

    if (typeof mudarPasso === "function") {
        mudarPasso("stepTipo");
    }

    const stepTipo = document.getElementById("stepTipo");
    if (stepTipo) {
        stepTipo.classList.add("active");
        stepTipo.style.display = "flex";
    }
}

// Envia os ingredientes selecionados para o Spring Boot
async function processarReceitas() {
    const checkboxes = document.querySelectorAll(
        "#ingredientsGrid input:checked"
    );

    ingredientesEscolhidos = Array.from(checkboxes).map(
        checkbox => Number(checkbox.value)
    );

    if (ingredientesEscolhidos.length === 0) {
        adicionarMensagem("Não marquei nenhum ingrediente.", "user");

        setTimeout(() => {
            adicionarMensagem(
                "Você precisa marcar pelo menos um ingrediente para eu analisar! 🧐",
                "bot"
            );
        }, 500);

        return;
    }

    const nomesSelecionados = ingredientesEscolhidos.map(id => {
        const ingrediente = todosIngredientes.find(item => item.id === id);
        return ingrediente ? ingrediente.nome : "";
    });

    adicionarMensagem(
        `Tenho em mãos: <strong>${nomesSelecionados.join(", ")}</strong>.`,
        "user"
    );

    adicionarMensagem("Estou analisando suas possibilidades... 🍊", "bot");

    const categorias = {
        doce: "DOCE",
        salgado: "SALGADO",
        tanto_faz: "TANTO_FAZ"
    };

    try {
        const resposta = await fetch(`${API_URL}/laranjose/recomendar`, {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                categoria: categorias[tipoSelecionado],
                ingredienteIds: ingredientesEscolhidos,
                incluirIncompletas: true
            })
        });

        if (!resposta.ok) {
            throw new Error(`Erro na API: ${resposta.status}`);
        }

        const resultado = await resposta.json();

        exibirResultados(resultado);

        mudarPasso("stepReiniciar");

    } catch (erro) {
        console.error("Erro ao buscar receitas:", erro);

        adicionarMensagem(
            "Tive um problema ao consultar as receitas. Verifique se o backend continua ligado.",
            "bot"
        );

        mudarPasso("stepReiniciar");
    }
}

// Mostra os resultados recebidos do backend
function exibirResultados(resultado) {
    const total =
        resultado.totalPodePreparar +
        resultado.totalQuaseLa +
        resultado.totalIncompletas;

    if (total === 0) {
        adicionarMensagem(
            "Não encontrei receitas compatíveis com os ingredientes selecionados. 😕",
            "bot"
        );
        return;
    }

    adicionarMensagem(
        `Encontrei ${total} receita(s) para você! 🍽️`,
        "bot"
    );

    resultado.podePreparar.forEach(receita => {
        criarCardResposta(
            receita,
            "possivel",
            "Você tem todos os ingredientes obrigatórios!"
        );
    });

    resultado.quaseLa.forEach(receita => {
        criarCardResposta(
            receita,
            "quase",
            "Essa receita está quase pronta!"
        );
    });

    resultado.incompletas.forEach(receita => {
        criarCardResposta(
            receita,
            "incompleta",
            "Ainda faltam alguns ingredientes obrigatórios."
        );
    });
}

// Cria os cards das receitas
function criarCardResposta(receita, status, subtexto) {
    const chatBox = document.getElementById("chatBox");
    const card = document.createElement("div");

    card.className = "recipe-card";

    const tag = document.createElement("span");

    if (status === "possivel") {
        tag.className = "status-tag status-possivel";
        tag.textContent = "PODE PREPARAR";
    } else if (status === "quase") {
        tag.className = "status-tag status-quase";
        tag.textContent = "QUASE LÁ";
    } else {
        tag.className = "status-tag";
        tag.textContent = "INCOMPLETA";
    }

    const nome = document.createElement("strong");
    nome.textContent = receita.nome;

    const descricao = document.createElement("p");
    descricao.style.fontSize = "12.5px";
    descricao.style.color = "#555";
    descricao.style.marginTop = "4px";
    descricao.textContent = subtexto;

    card.appendChild(tag);
    card.appendChild(document.createElement("br"));
    card.appendChild(nome);
    card.appendChild(descricao);

    card.onclick = () => abrirModal(receita.id);

    chatBox.appendChild(card);
    chatBox.scrollTop = chatBox.scrollHeight;
}

// Busca os detalhes completos da receita no backend
async function abrirModal(id) {
    try {
        const resposta = await fetch(`${API_URL}/receitas/${id}`);

        if (!resposta.ok) {
            throw new Error("Não foi possível carregar a receita.");
        }

        const receita = await resposta.json();

        document.getElementById("modalTitle").textContent = receita.nome;

        const ulObrigatorios = document.getElementById("modalObrigatorios");
        ulObrigatorios.innerHTML = "";

        receita.ingredientesObrigatorios.forEach(item => {
            const li = document.createElement("li");
            li.textContent = item.nome;
            ulObrigatorios.appendChild(li);
        });

        const ulOpcionais = document.getElementById("modalOpcionais");
        ulOpcionais.innerHTML = "";

        if (receita.ingredientesOpcionais.length > 0) {
            receita.ingredientesOpcionais.forEach(item => {
                const li = document.createElement("li");
                li.textContent = item.nome;
                ulOpcionais.appendChild(li);
            });
        } else {
            ulOpcionais.innerHTML =
                "<li>Nenhum ingrediente opcional cadastrado.</li>";
        }

        document.getElementById("modalPreparo").textContent =
            receita.modoPreparo || "Modo de preparo não cadastrado.";

        document.getElementById("recipeModal").classList.add("active");

    } catch (erro) {
        console.error("Erro ao abrir receita:", erro);
        adicionarMensagem(
            "Não consegui abrir os detalhes dessa receita.",
            "bot"
        );
    }
}

function fecharModal() {
    document.getElementById("recipeModal").classList.remove("active");
}

function mudarPasso(stepId) {
    document.querySelectorAll(".control-step").forEach(step => {
        step.classList.remove("active");
    });

    document.getElementById(stepId).classList.add("active");
}

function reiniciarBot() {
    requisicaoIngredientes++;
    todosIngredientes = [];
    tipoSelecionado = "";
    ingredientesEscolhidos = [];

    document.querySelectorAll("#ingredientsGrid input[type='checkbox']").forEach(cb => {
        cb.checked = false;
        cb.parentElement.classList.remove("selected");
    });

    const chatBox = document.getElementById("chatBox");
    if (chatBox) {
        chatBox.innerHTML = `
            <div class="message bot-message">
                Olá! Que tipo de receita você está procurando hoje?
            </div>
            <div id="stepTipo" class="control-step active">
                <button onclick="selecionarTipo('doce')">
                    <iconify-icon icon="streamline-plump:cake-slice-solid"></iconify-icon>
                    Doces
                </button>
                <button onclick="selecionarTipo('salgado')">
                    <iconify-icon icon="streamline-plump:burger-solid"></iconify-icon>
                    Salgadas
                </button>
                <button onclick="selecionarTipo('tanto_faz')">
                    <iconify-icon icon="streamline-plump:chef-toque-hat-solid"></iconify-icon>
                    Tanto Faz
                </button>
            </div>
        `;
    }
    document.getElementById("ingredientsGrid").innerHTML = "";
    fecharModal();
    mudarPasso("stepTipo");
}
