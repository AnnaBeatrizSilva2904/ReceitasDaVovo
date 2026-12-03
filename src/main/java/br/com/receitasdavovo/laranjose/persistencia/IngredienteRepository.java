package br.com.receitasdavovo.laranjose.persistencia;

import java.util.List;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.data.jpa.repository.JpaRepository;

public interface IngredienteRepository extends JpaRepository<IngredienteEntity, Integer> {
    List<IngredienteEntity> findAllByOrderByNomeAsc();

    // Consulta apenas ingredientes vinculados a receitas da categoria solicitada.
    // DISTINCT evita duplicar ingredientes compartilhados por várias receitas.
    @Query("select distinct i from ReceitaIngredienteEntity ri " +
           "join ri.ingrediente i " +
           "where ri.receita.categoria = :categoria order by i.nome asc")
    List<IngredienteEntity> buscarPorCategoria(@Param("categoria") String categoria);
}
