package br.com.receitasdavovo.laranjose.persistencia;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ReceitaRepository extends JpaRepository<ReceitaEntity, Integer> {
    List<ReceitaEntity> findAllByOrderByIdAsc();
    List<ReceitaEntity> findByCategoriaOrderByIdAsc(String categoria);
}
