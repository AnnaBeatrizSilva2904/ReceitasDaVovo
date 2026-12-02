const louro = document.getElementById('laranjose');

function animacaoLaranjose(tipo) {
    if (!louro) return;

    let novaImagem = "/img/louro.png";
    let imagemAlt = "Personagem Laranjosé";

    if (tipo == 'doce') {
        novaImagem = `/img/cupcake.png`;
        imagemAlt = "Personagem segurando um cupcake";
    } else if (tipo == 'salgado') {
        novaImagem = `/img/coxinha.png`;
        imagemAlt = "Personagem segurando uma coxinha";
    } else if (tipo == 'tanto_faz') {
        novaImagem = `/img/panela.png`;
        imagemAlt = "Personagem segurando uma panela";
    }

    // Reinicia e aplica a animação
    louro.classList.remove("animar-laranjose");
    void louro.offsetWidth;

    // Aplica a nova imagem e o texto alternativo na tag <img>
    louro.src = novaImagem;
    louro.alt = imagemAlt;
    louro.classList.add("animar-laranjose");
}

document.addEventListener("DOMContentLoaded", () => {
    const chatBox = document.getElementById("chatBox");
    const stepReiniciar = document.getElementById("stepReiniciar");
    const btnVoltar = document.getElementById("voltar");

    if (chatBox) {
        chatBox.addEventListener("click", (event) => {
            const botao = event.target.closest("button");
            if (!botao) return;

            const acao = botao.getAttribute("onclick") || "";

            if (acao.includes("'doce'")) {
                animacaoLaranjose("doce");
            } else if (acao.includes("'salgado'")) {
                animacaoLaranjose("salgado");
            } else if (acao.includes("'tanto_faz'")) {
                animacaoLaranjose("tanto_faz");
            }
        });
    }

    if (btnVoltar) {
        btnVoltar.addEventListener("click", () => {
            animacaoLaranjose("padrao");
        });
    }

    if (stepReiniciar) {
        stepReiniciar.addEventListener("click", () => {
            animacaoLaranjose("padrao");
        });
    }
});