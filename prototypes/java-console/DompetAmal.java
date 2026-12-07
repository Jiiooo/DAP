public class DompetAmal {
    private int saldo;

    public DompetAmal(int saldoAwal) {
        saldo = saldoAwal;
    }

    public void tambahDonasi(int jumlah) {
        saldo += jumlah;
    }

    public int getSaldo() {
        return saACldo;
    }
}
