package br.com.receitasdavovo.laranjose.persistencia;

import java.util.Collection;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ReceitaIngredienteRepository extends JpaRepository<ReceitaIngredienteEntity, Integer> {
    // Uma consulta para todos os vínculos do filtro; join fetch evita N+1 no catálogo.
    @Query("select ri from ReceitaIngredienteEntity ri " +
           "join fetch ri.ingrediente where ri.receita.id in :ids order by ri.id")
    List<ReceitaIngredienteEntity> buscarPorReceitas(@Param("ids") Collection<Integer> ids);
}
