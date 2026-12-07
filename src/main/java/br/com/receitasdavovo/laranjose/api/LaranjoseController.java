package br.com.receitasdavovo.laranjose.api;

import br.com.receitasdavovo.laranjose.api.Contratos.*;
import br.com.receitasdavovo.laranjose.servico.LaranjoseServico;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class LaranjoseController {
    private final LaranjoseServico servico;

    public LaranjoseController(LaranjoseServico servico) {
        this.servico = servico;
    }

    @GetMapping("/ingredientes")
    public List<IngredienteDTO> ingredientes(
            @RequestParam(defaultValue = "TANTO_FAZ") String categoria) {
        return servico.listarIngredientes(categoria);
    }

    @GetMapping("/categorias")
    public List<CategoriaDTO> categorias() {
        return servico.listarCategorias();
    }

    @GetMapping("/receitas/{id}")
    public ReceitaDetalhe receita(@PathVariable int id) {
        return servico.detalhar(id);
    }

    @PostMapping("/laranjose/recomendar")
    public ResultadoBusca recomendar(@RequestBody RecomendarRequest request) {
        return servico.recomendar(request);
    }
}
