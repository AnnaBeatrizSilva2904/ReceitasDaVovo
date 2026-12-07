package br.com.receitasdavovo.laranjose.servico;

import br.com.receitasdavovo.laranjose.api.Contratos;
import br.com.receitasdavovo.laranjose.api.Contratos.*;
import br.com.receitasdavovo.laranjose.motor.MotorLaranjose;
import br.com.receitasdavovo.laranjose.motor.MotorLaranjose.*;
import br.com.receitasdavovo.laranjose.persistencia.*;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class LaranjoseServico {
    private final ReceitaRepository receitas;
    private final IngredienteRepository ingredientes;
    private final ReceitaIngredienteRepository vinculos;
    private final MotorLaranjose motor = new MotorLaranjose();

    public LaranjoseServico(ReceitaRepository receitas, IngredienteRepository ingredientes,
                           ReceitaIngredienteRepository vinculos) {
        this.receitas = receitas;
        this.ingredientes = ingredientes;
        this.vinculos = vinculos;
    }

    @Transactional(readOnly = true)
    public List<IngredienteDTO> listarIngredientes(String categoriaInformada) {
        String categoria = validarCategoria(categoriaInformada);
        List<IngredienteEntity> encontrados = "TANTO_FAZ".equals(categoria)
                ? ingredientes.findAllByOrderByNomeAsc()
                : ingredientes.buscarPorCategoria(categoria);
        return encontrados.stream()
                .map(i -> new IngredienteDTO(i.getId(), i.getNome()))
                .toList();
    }

    public List<CategoriaDTO> listarCategorias() {
        return List.of(new CategoriaDTO("DOCE", "Doces"),
                new CategoriaDTO("SALGADO", "Salgados"),
                new CategoriaDTO("MOLHO", "Molhos e temperos"),
                new CategoriaDTO("TANTO_FAZ", "Todas as categorias"));
    }

    @Transactional(readOnly = true)
    public ResultadoBusca recomendar(RecomendarRequest requisicao) {
        if (requisicao == null) {
            throw erro("Envie uma categoria e os IDs de ingredientes disponíveis.");
        }
        String categoria = validarCategoria(requisicao.categoria());
        Set<Integer> disponiveis = validarIngredientes(requisicao.ingredienteIds());

        List<ReceitaEntity> filtradas = "TANTO_FAZ".equals(categoria)
                ? receitas.findAllByOrderByIdAsc()
                : receitas.findByCategoriaOrderByIdAsc(categoria);
        List<Receita> base = montarReceitas(filtradas);

        List<Avaliacao> prontas = new ArrayList<>();
        List<Avaliacao> quaseLa = new ArrayList<>();
        List<Avaliacao> incompletas = new ArrayList<>();
        int semObrigatorios = 0;

        for (Receita receita : base) {
            Avaliacao avaliada = motor.avaliar(receita, disponiveis);
            switch (avaliada.situacao()) {
                case PODE_PREPARAR -> prontas.add(avaliada);
                case QUASE_LA -> quaseLa.add(avaliada);
                case INCOMPLETA -> incompletas.add(avaliada);
                case SEM_OBRIGATORIOS -> semObrigatorios++;
            }
        }
        Comparator<Avaliacao> porPresenca = Comparator
                .comparingInt(Avaliacao::obrigatoriosDisponiveis).reversed()
                .thenComparing(Comparator.comparingInt(Avaliacao::opcionaisDisponiveis).reversed())
                .thenComparing(Avaliacao::nome, String.CASE_INSENSITIVE_ORDER)
                .thenComparingInt(Avaliacao::id);
        prontas.sort(porPresenca);
        quaseLa.sort(porPresenca);
        incompletas.sort(Comparator
                .comparingInt((Avaliacao a) -> a.totalObrigatorios() - a.obrigatoriosDisponiveis())
                .thenComparing(porPresenca));
        boolean incluirIncompletas = Boolean.TRUE.equals(requisicao.incluirIncompletas());
        String mensagem = !prontas.isEmpty() ? "Você já consegue preparar receitas!"
                : !quaseLa.isEmpty() ? "Quase lá! Falta um ingrediente em algumas receitas."
                : "Nenhuma receita pronta ou quase lá com os ingredientes informados.";

        return new ResultadoBusca(categoria, base.size() - semObrigatorios, semObrigatorios,
                prontas.size(), quaseLa.size(), incompletas.size(),
                List.copyOf(prontas), List.copyOf(quaseLa),
                incluirIncompletas ? List.copyOf(incompletas) : List.of(), mensagem);
    }

    @Transactional(readOnly = true)
    public ReceitaDetalhe detalhar(int id) {
        var entidade = receitas.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND,
                        "Receita não encontrada: " + id));
        Receita receita = montarReceitas(List.of(entidade)).getFirst();
        Avaliacao avaliacao = motor.avaliar(receita, Set.of());
        return new ReceitaDetalhe(receita.id(), receita.nome(), receita.categoria(),
                receita.imagem(), receita.modoPreparo(),
                avaliacao.obrigatorios().stream().map(this::itemDetalhe).toList(),
                avaliacao.opcionais().stream().map(this::itemDetalhe).toList());
    }

    private ItemDetalhe itemDetalhe(IngredienteAvaliado i) {
        return new ItemDetalhe(i.id(), i.nome(), i.descricoesOriginais());
    }

    private List<Receita> montarReceitas(List<ReceitaEntity> registros) {
        if (registros.isEmpty()) return List.of();
        List<Integer> ids = registros.stream().map(ReceitaEntity::getId).toList();
        Map<Integer, List<Vinculo>> porReceita = new HashMap<>();
        for (ReceitaIngredienteEntity ri : vinculos.buscarPorReceitas(ids)) {
            porReceita.computeIfAbsent(ri.getReceita().getId(), id -> new ArrayList<>())
                    .add(new Vinculo(ri.getIngrediente().getId(),
                            ri.getIngrediente().getNome(),
                            ri.getQuantidadeOriginal(), ri.isObrigatorio()));
        }
        return registros.stream()
                .map(r -> new Receita(r.getId(), r.getNome(), r.getCategoria(),
                        r.getImagem(), r.getModoPreparo(),
                        List.copyOf(porReceita.getOrDefault(r.getId(), List.of()))))
                .toList();
    }

    private String validarCategoria(String informada) {
        String categoria = informada == null || informada.isBlank()
                ? "TANTO_FAZ" : informada.trim().toUpperCase(Locale.ROOT);
        if (!Set.of("DOCE", "SALGADO", "MOLHO", "TANTO_FAZ").contains(categoria)) {
            throw erro("Categoria inválida. Use DOCE, SALGADO, MOLHO ou TANTO_FAZ.");
        }
        return categoria;
    }

    private Set<Integer> validarIngredientes(List<Integer> ids) {
        if (ids == null || ids.isEmpty()) {
            throw erro("Informe ao menos um ingrediente através do campo ingredienteIds.");
        }
        if (ids.stream().anyMatch(i -> i == null || i <= 0)) {
            throw erro("Os IDs de ingredientes devem ser números inteiros positivos.");
        }
        Set<Integer> unicos = new LinkedHashSet<>(ids);
        Set<Integer> encontrados = new HashSet<>();
        ingredientes.findAllById(unicos).forEach(i -> encontrados.add(i.getId()));
        Set<Integer> inexistentes = new LinkedHashSet<>(unicos);
        inexistentes.removeAll(encontrados);
        if (!inexistentes.isEmpty()) {
            throw erro("Ingredientes inexistentes no banco: " + inexistentes);
        }
        return Set.copyOf(unicos);
    }

    private ResponseStatusException erro(String mensagem) {
        return new ResponseStatusException(HttpStatus.BAD_REQUEST, mensagem);
    }
}
