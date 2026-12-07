package com.example.dompetamal.model;

public class DompetAmal {
    private int saldo;

    public DompetAmal(int saldo) {
        this.saldo = saldo;
    }

    public int getSaldo() {
        return saldo;
    }

    public void tambahDonasi(int jumlah) {
        saldo += jumlah;
    }
}
