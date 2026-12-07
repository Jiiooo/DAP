package com.example.dompetamal.controller;

import com.example.dompetamal.model.DompetAmal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class DompetAmalController {
    @GetMapping("/")
    public String index(Model model) {
        DompetAmal dompetAmal = new DompetAmal(0);
        model.addAttribute("dompetAmal", dompetAmal);
        return "dompet_amal";
    }

    @PostMapping("/tambah_donasi")
    public String tambahDonasi(@RequestParam int saldo, @RequestParam int jumlah_donasi, Model model) {
        DompetAmal dompetAmal = new DompetAmal(saldo);
        dompetAmal.tambahDonasi(jumlah_donasi);
        model.addAttribute("dompetAmal", dompetAmal);
        return "dompet_amal";
    }
}
