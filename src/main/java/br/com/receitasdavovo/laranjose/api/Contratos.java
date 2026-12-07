package br.com.receitasdavovo.laranjose.api;

import java.util.List;
import br.com.receitasdavovo.laranjose.motor.MotorLaranjose.Avaliacao;

public final class Contratos {
    private Contratos() {}

    public record IngredienteDTO(int id, String nome) {}
    public record CategoriaDTO(String codigo, String descricao) {}

    /** IDs são obtidos antes em GET /api/ingredientes. */
    public record RecomendarRequest(String categoria, List<Integer> ingredienteIds,
                                    Boolean incluirIncompletas) {}

    public record ResultadoBusca(
            String categoria,
            int receitasAvaliadas,
            int receitasSemObrigatorios,
            int totalPodePreparar,
            int totalQuaseLa,
            int totalIncompletas,
            List<Avaliacao> podePreparar,
            List<Avaliacao> quaseLa,
            List<Avaliacao> incompletas,
            String mensagem) {}

    public record ItemDetalhe(int id, String nome, List<String> descricoesOriginais) {}

    public record ReceitaDetalhe(
            int id, String nome, String categoria, String imagem,
            String modoPreparo,
            List<ItemDetalhe> ingredientesObrigatorios,
            List<ItemDetalhe> ingredientesOpcionais) {}
}
