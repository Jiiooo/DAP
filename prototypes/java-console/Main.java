import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        DompetAmal dompetAmal = new DompetAmal(0);

        System.out.println("Dompet Amal Polibatam");
        System.out.println("Saldo saat ini: " + dompetAmal.getSaldo());

        System.out.print("Masukkan jumlah donasi: ");
        int jumlahDonasi = scanner.nextInt();
        dompetAmal.tambahDonasi(jumlahDonasi);

        System.out.println("Saldo setelah donasi: " + dompetAmal.getSaldo());
    }
}

