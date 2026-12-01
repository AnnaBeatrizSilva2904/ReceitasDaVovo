package br.com.receitasdavovo.laranjose.motor;

import static org.junit.jupiter.api.Assertions.*;
import br.com.receitasdavovo.laranjose.motor.MotorLaranjose.*;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Test;

class MotorLaranjoseTest {
    private final MotorLaranjose motor = new MotorLaranjose();

    private Receita bolo() {
        return new Receita(1, "Bolo formigueiro", "DOCE", "13(1).png", "Bata e asse.", List.of(
                new Vinculo(101, "Ovos", "4 gemas", true),
                new Vinculo(101, "Ovos", "4 claras em neve", true),
                new Vinculo(4, "Açúcar", "2 xícaras de açúcar", true),
                new Vinculo(38, "Chocolate granulado", "1 xícara", true),
                new Vinculo(41, "Coco", "1 xícara de coco", false)));
    }

    @Test void todosObrigatoriosSemOpcional() {
        Avaliacao a = motor.avaliar(bolo(), Set.of(101, 4, 38));
        assertEquals(Situacao.PODE_PREPARAR, a.situacao());
        assertEquals(3, a.totalObrigatorios());
        assertEquals(3, a.obrigatoriosDisponiveis());
        assertEquals(0, a.opcionaisDisponiveis());
    }

    @Test void quaseLaExatamenteUm() {
        Avaliacao a = motor.avaliar(bolo(), Set.of(101, 4));
        assertEquals(Situacao.QUASE_LA, a.situacao());
        assertEquals("Chocolate granulado", a.faltantesObrigatorios().getFirst().nome());
        assertEquals(2, a.obrigatoriosDisponiveis());
    }

    @Test void faltamDois() {
        Avaliacao a = motor.avaliar(bolo(), Set.of(4));
        assertEquals(Situacao.INCOMPLETA, a.situacao());
        assertEquals(2, a.faltantesObrigatorios().size());
    }

    @Test void repeticoesConservamDescricoes() {
        Avaliacao a = motor.avaliar(bolo(), Set.of(101, 4, 38));
        var ovos = a.obrigatorios().stream().filter(i -> i.id() == 101).findFirst().orElseThrow();
        assertEquals(List.of("4 gemas", "4 claras em neve"), ovos.descricoesOriginais());
    }

    @Test void semObrigatoriosNaoFicaPronta() {
        Receita montagem = new Receita(101, "Montagem", "SALGADO", null, "Monte.",
                List.of(new Vinculo(101, "Ovos", "Gema para pincelar", false)));
        Avaliacao a = motor.avaliar(montagem, Set.of(101));
        assertEquals(Situacao.SEM_OBRIGATORIOS, a.situacao());
    }

    @Test void mesmoIngredienteOpcionalEObrigatorio() {
        Receita massaCalda = new Receita(15, "Bolo de cenoura", "DOCE", null, "Prepare.",
                List.of(new Vinculo(4, "Açúcar", "2 xícaras para massa", true),
                        new Vinculo(4, "Açúcar", "8 colheres para cobertura", false)));
        Avaliacao a = motor.avaliar(massaCalda, Set.of(4));
        assertEquals(Situacao.PODE_PREPARAR, a.situacao());
        assertEquals(1, a.opcionaisDisponiveis());
    }
}
