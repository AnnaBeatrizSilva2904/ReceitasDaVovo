package br.com.receitasdavovo.laranjose.api;

import br.com.receitasdavovo.laranjose.persistencia.ReceitaEntity;
import br.com.receitasdavovo.laranjose.persistencia.ReceitaRepository;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

/**
 * Catálogo da Home: retorna os dados necessários para exibir os cards das receitas.
 * Os caminhos em "imagem" são lidos do banco; este endpoint não serve arquivos de imagem.
 *
 * Exemplos:
 * GET /api/receitas                   -> todas
 * GET /api/receitas?categoria=DOCE   -> apenas doces
 * GET /api/receitas?categoria=SALGADO
 * GET /api/receitas?categoria=MOLHO
 */
@RestController
@RequestMapping("/api/receitas")
public class CatalogoReceitasController {
    private static final Set<String> CATEGORIAS = Set.of("DOCE", "SALGADO", "MOLHO", "TANTO_FAZ");
    private final ReceitaRepository receitas;

    public CatalogoReceitasController(ReceitaRepository receitas) {
        this.receitas = receitas;
    }

    @GetMapping
    public List<ReceitaResumo> listar(@RequestParam(defaultValue = "TANTO_FAZ") String categoria) {
        String tipo = categoria == null || categoria.isBlank()
                ? "TANTO_FAZ" : categoria.trim().toUpperCase(Locale.ROOT);

        if (!CATEGORIAS.contains(tipo)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Categoria inválida. Use DOCE, SALGADO, MOLHO ou TANTO_FAZ.");
        }

        List<ReceitaEntity> registros = "TANTO_FAZ".equals(tipo)
                ? receitas.findAllByOrderByIdAsc()
                : receitas.findByCategoriaOrderByIdAsc(tipo);

        return registros.stream()
                .map(r -> new ReceitaResumo(r.getId(), r.getNome(), r.getCategoria(), r.getImagem()))
                .toList();
    }

    /** O campo "imagem" é apenas o caminho salvo no banco. */
    public record ReceitaResumo(Integer id, String nome, String categoria, String imagem) {}
}
