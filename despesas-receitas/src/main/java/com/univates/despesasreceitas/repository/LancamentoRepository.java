package com.univates.despesasreceitas.repository;

import com.univates.despesasreceitas.entity.Lancamento;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface LancamentoRepository extends JpaRepository<Lancamento, Long> {

    List<Lancamento> findByTipoLancamento(Lancamento.TipoLancamento tipo);

    List<Lancamento> findBySituacao(Lancamento.Situacao situacao);

    @Query("SELECT l FROM Lancamento l ORDER BY l.dataLancamento DESC")
    List<Lancamento> findAllOrderByDataDesc();
}
