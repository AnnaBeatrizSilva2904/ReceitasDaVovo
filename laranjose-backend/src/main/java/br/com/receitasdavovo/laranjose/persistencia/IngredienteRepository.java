package br.com.receitasdavovo.laranjose.persistencia;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface IngredienteRepository extends JpaRepository<IngredienteEntity, Integer> {
    List<IngredienteEntity> findAllByOrderByNomeAsc();
}
