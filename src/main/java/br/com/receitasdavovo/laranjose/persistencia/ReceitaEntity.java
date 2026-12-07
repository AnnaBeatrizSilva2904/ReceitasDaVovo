package br.com.receitasdavovo.laranjose.persistencia;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "receitas")
public class ReceitaEntity {
    @Id
    private Integer id;

    @Column(name = "nome", nullable = false, length = 200)
    private String nome;

    @Column(name = "categoria", nullable = false, length = 20)
    private String categoria;

    @Column(name = "imagem", length = 255)
    private String imagem;

    @Column(name = "modo_preparo", nullable = false, columnDefinition = "text")
    private String modoPreparo;

    protected ReceitaEntity() {}

    public Integer getId() { return id; }
    public String getNome() { return nome; }
    public String getCategoria() { return categoria; }
    public String getImagem() { return imagem; }
    public String getModoPreparo() { return modoPreparo; }
}
