package br.com.receitasdavovo.laranjose.persistencia;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "ingredientes")
public class IngredienteEntity {
    @Id
    private Integer id;

    @Column(name = "nome", nullable = false, length = 160, unique = true)
    private String nome;

    protected IngredienteEntity() {}

    public Integer getId() { return id; }
    public String getNome() { return nome; }
}
