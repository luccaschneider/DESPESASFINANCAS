package com.univates.despesasreceitas.service;

import com.univates.despesasreceitas.entity.Lancamento;
import com.univates.despesasreceitas.repository.LancamentoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

@Service
public class LancamentoService {

    @Autowired
    private LancamentoRepository lancamentoRepository;

    public List<Lancamento> listarTodos() {
        return lancamentoRepository.findAllOrderByDataDesc();
    }

    public Lancamento buscarPorId(Long id) {
        return lancamentoRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Lançamento não encontrado: " + id));
    }

    public Lancamento salvar(Lancamento lancamento) {
        return lancamentoRepository.save(lancamento);
    }

    public void excluir(Long id) {
        lancamentoRepository.deleteById(id);
    }

    public BigDecimal totalReceitas() {
        return lancamentoRepository.findByTipoLancamento(Lancamento.TipoLancamento.RECEITA)
                .stream()
                .map(Lancamento::getValor)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal totalDespesas() {
        return lancamentoRepository.findByTipoLancamento(Lancamento.TipoLancamento.DESPESA)
                .stream()
                .map(Lancamento::getValor)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal saldo() {
        return totalReceitas().subtract(totalDespesas());
    }
}
