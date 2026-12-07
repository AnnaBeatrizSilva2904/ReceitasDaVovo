import br.com.receitasdavovo.laranjose.motor.MotorLaranjose;
import br.com.receitasdavovo.laranjose.motor.MotorLaranjose.*;
import java.util.List;
import java.util.Set;

public class SmokeMotor {
    public static void main(String[] args) {
        MotorLaranjose motor = new MotorLaranjose();
        Receita bolo = new Receita(1, "Bolo formigueiro", "DOCE", "13(1).png", "Bata e asse.", List.of(
            new Vinculo(101, "Ovos", "4 gemas", true),
            new Vinculo(101, "Ovos", "4 claras em neve", true),
            new Vinculo(4, "Açúcar", "2 xícaras", true),
            new Vinculo(38, "Chocolate granulado", "1 xícara", true),
            new Vinculo(41, "Coco", "1 xícara", false)));
        Avaliacao a = motor.avaliar(bolo, Set.of(101, 4, 38));
        if (a.situacao() != Situacao.PODE_PREPARAR || a.totalObrigatorios() != 3 ||
            a.opcionaisDisponiveis() != 0) throw new AssertionError("PRONTA falhou");
        Avaliacao b = motor.avaliar(bolo, Set.of(101, 4));
        if (b.situacao() != Situacao.QUASE_LA || b.faltantesObrigatorios().size()!=1) {
             throw new AssertionError("QUASE_LA falhou");
        }
        Avaliacao c = motor.avaliar(bolo, Set.of(4));
        if (c.situacao() != Situacao.INCOMPLETA) throw new AssertionError("INCOMPLETA falhou");
        Receita montagem = new Receita(101, "Montagem", "SALGADO", null, "Monte.",
            List.of(new Vinculo(101, "Ovos", "Gema", false)));
        if (motor.avaliar(montagem, Set.of(101)).situacao() != Situacao.SEM_OBRIGATORIOS) {
            throw new AssertionError("SEM_OBRIGATORIOS falhou");
        }
        var ovo = a.obrigatorios().stream().filter(i->i.id()==101).findFirst().orElseThrow();
        if (ovo.descricoesOriginais().size()!=2) throw new AssertionError("Duplicidade de gemas e claras");
        System.out.println("OK: pronto, quase lá, incompleta, sem obrigatórios, quantidades repetidas.");
    }
}
