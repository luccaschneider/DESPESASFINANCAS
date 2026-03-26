package com.univates.despesasreceitas.controller;

import com.univates.despesasreceitas.entity.Lancamento;
import com.univates.despesasreceitas.service.LancamentoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.util.List;

@Controller
@RequestMapping("/")
public class LancamentoController {

    @Autowired
    private LancamentoService lancamentoService;

    @GetMapping
    public String index(Model model) {
        List<Lancamento> lancamentos = lancamentoService.listarTodos();

        model.addAttribute("lancamentos", lancamentos);
        model.addAttribute("totalReceitas", lancamentoService.totalReceitas());
        model.addAttribute("totalDespesas", lancamentoService.totalDespesas());
        model.addAttribute("saldo", lancamentoService.saldo());

        return "lancamentos";
    }
}
