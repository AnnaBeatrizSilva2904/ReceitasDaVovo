package br.com.receitasdavovo.laranjose.motor;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Motor 100% determinístico e independente de banco de dados, Spring e front-end.
 * Um ingrediente pode aparecer várias vezes na receita. Disponibilidade é avaliada
 * pelo ID distinto, mas todas as descrições/quantidades da fonte são preservadas.
 */
public final class MotorLaranjose {

    public enum Situacao { PODE_PREPARAR, QUASE_LA, INCOMPLETA, SEM_OBRIGATORIOS }

    public record Vinculo(int ingredienteId, String nomeIngrediente,
                          String quantidadeOriginal, boolean obrigatorio) {}

    public record Receita(int id, String nome, String categoria, String imagem,
                          String modoPreparo, List<Vinculo> vinculos) {}

    public record IngredienteAvaliado(int id, String nome,
                                      List<String> descricoesOriginais,
                                      boolean disponivel) {}

    public record Avaliacao(
            int id, String nome, String categoria, String imagem,
            Situacao situacao,
            int totalObrigatorios, int obrigatoriosDisponiveis,
            int totalOpcionais, int opcionaisDisponiveis,
            List<IngredienteAvaliado> obrigatorios,
            List<IngredienteAvaliado> opcionais,
            List<IngredienteAvaliado> faltantesObrigatorios) {}

    public Avaliacao avaliar(Receita receita, Set<Integer> ingredientesDisponiveis) {
        List<IngredienteAvaliado> obrigatorios = agrupar(receita.vinculos(), true, ingredientesDisponiveis);
        List<IngredienteAvaliado> opcionais = agrupar(receita.vinculos(), false, ingredientesDisponiveis);

        int presentesObrigatorios = (int) obrigatorios.stream().filter(IngredienteAvaliado::disponivel).count();
        int presentesOpcionais = (int) opcionais.stream().filter(IngredienteAvaliado::disponivel).count();
        List<IngredienteAvaliado> faltantes = obrigatorios.stream()
                .filter(i -> !i.disponivel()).toList();

        Situacao situacao;
        if (obrigatorios.isEmpty()) {
            // ID 101 não deve aparecer como receita pronta por ter zero obrigatórios.
            situacao = Situacao.SEM_OBRIGATORIOS;
        } else if (faltantes.isEmpty()) {
            situacao = Situacao.PODE_PREPARAR;
        } else if (faltantes.size() == 1) {
            situacao = Situacao.QUASE_LA;
        } else {
            situacao = Situacao.INCOMPLETA;
        }

        return new Avaliacao(receita.id(), receita.nome(), receita.categoria(),
                receita.imagem(), situacao,
                obrigatorios.size(), presentesObrigatorios,
                opcionais.size(), presentesOpcionais,
                obrigatorios, opcionais, faltantes);
    }

    private List<IngredienteAvaliado> agrupar(List<Vinculo> vinculos, boolean obrigatorio,
                                             Set<Integer> disponiveis) {
        Map<Integer, List<Vinculo>> porIngrediente = new LinkedHashMap<>();
        for (Vinculo vinculo : vinculos) {
            if (vinculo.obrigatorio() == obrigatorio) {
                porIngrediente.computeIfAbsent(vinculo.ingredienteId(), k -> new ArrayList<>())
                        .add(vinculo);
            }
        }
        List<IngredienteAvaliado> resultado = new ArrayList<>();
        for (var entry : porIngrediente.entrySet()) {
            var registros = entry.getValue();
            resultado.add(new IngredienteAvaliado(
                    entry.getKey(), registros.getFirst().nomeIngrediente(),
                    registros.stream().map(Vinculo::quantidadeOriginal).toList(),
                    disponiveis.contains(entry.getKey())));
        }
        resultado.sort(Comparator.comparing(IngredienteAvaliado::nome, String.CASE_INSENSITIVE_ORDER)
                .thenComparingInt(IngredienteAvaliado::id));
        return List.copyOf(resultado);
    }
}
