package br.com.receitasdavovo.laranjose.api;

import br.com.receitasdavovo.laranjose.persistencia.ReceitaEntity;
import br.com.receitasdavovo.laranjose.persistencia.ReceitaRepository;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class CatalogoReceitasControllerTest {

    @Test
    void listaSomenteReceitasDaCategoriaEIncluiImagemDoBanco() {
        ReceitaRepository repository = mock(ReceitaRepository.class);
        ReceitaEntity bolo = mock(ReceitaEntity.class);
        when(bolo.getId()).thenReturn(1);
        when(bolo.getNome()).thenReturn("Bolo formigueiro");
        when(bolo.getCategoria()).thenReturn("DOCE");
        when(bolo.getImagem()).thenReturn("13(1).png");
        when(repository.findByCategoriaOrderByIdAsc("DOCE")).thenReturn(List.of(bolo));

        var resultado = new CatalogoReceitasController(repository).listar("doce");

        assertEquals(1, resultado.size());
        assertEquals(1, resultado.getFirst().id());
        assertEquals("DOCE", resultado.getFirst().categoria());
        assertEquals("13(1).png", resultado.getFirst().imagem());
        verify(repository).findByCategoriaOrderByIdAsc("DOCE");
        verify(repository, never()).findAllByOrderByIdAsc();
    }

    @Test
    void tantoFazConsultaTodasAsReceitas() {
        ReceitaRepository repository = mock(ReceitaRepository.class);
        when(repository.findAllByOrderByIdAsc()).thenReturn(List.of());

        var resultado = new CatalogoReceitasController(repository).listar("TANTO_FAZ");

        assertTrue(resultado.isEmpty());
        verify(repository).findAllByOrderByIdAsc();
        verify(repository, never()).findByCategoriaOrderByIdAsc(anyString());
    }

    @Test
    void aceitaCategoriaVaziaComoTodas() {
        ReceitaRepository repository = mock(ReceitaRepository.class);
        when(repository.findAllByOrderByIdAsc()).thenReturn(List.of());

        assertTrue(new CatalogoReceitasController(repository).listar("  ").isEmpty());
        verify(repository).findAllByOrderByIdAsc();
    }

    @Test
    void rejeitaCategoriaInvalidaSemConsultarBanco() {
        ReceitaRepository repository = mock(ReceitaRepository.class);

        ResponseStatusException erro = assertThrows(ResponseStatusException.class,
                () -> new CatalogoReceitasController(repository).listar("BEBIDA"));

        assertEquals(HttpStatus.BAD_REQUEST, erro.getStatusCode());
        verifyNoInteractions(repository);
    }
}
