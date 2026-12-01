package br.com.receitasdavovo.laranjose.persistencia;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "receita_ingredientes")
public class ReceitaIngredienteEntity {
    @Id
    private Integer id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "receita_id", nullable = false)
    private ReceitaEntity receita;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "ingrediente_id", nullable = false)
    private IngredienteEntity ingrediente;

    @Column(name = "quantidade_original", nullable = false, columnDefinition = "text")
    private String quantidadeOriginal;

    @Column(name = "obrigatorio", nullable = false)
    private boolean obrigatorio;

    protected ReceitaIngredienteEntity() {}

    public Integer getId() { return id; }
    public ReceitaEntity getReceita() { return receita; }
    public IngredienteEntity getIngrediente() { return ingrediente; }
    public String getQuantidadeOriginal() { return quantidadeOriginal; }
    public boolean isObrigatorio() { return obrigatorio; }
}
