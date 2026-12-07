# Database design

The original PBL database is [`db/mini_pbl.sql`](../db/mini_pbl.sql), a phpMyAdmin dump (MariaDB 10.4, schema `mini_pbl`) with 8 tables and demo data.

> [!NOTE]
> The three `admin` rows were anonymized for this public repository (`Admin Satu`, `Admin Dua`, `Admin Tiga`, with `example.com` emails). All other rows are demo data.

## ER diagram

Generated from the `CREATE TABLE` statements and the `FOREIGN KEY` constraints in the dump. Only the foreign keys declared in the SQL are drawn.

```mermaid
erDiagram
    ADMIN {
        int Id_Admin PK
        varchar Nama_Admin
        varchar Email
    }
    DAP {
        int Id_Dompet PK
        int Total_Dana
        int Id_Laporan FK
        int Id_Transaksi FK
        int Id_Setoran FK
        int Id_Pengajuan FK
        int Id_Admin FK
    }
    KARYAWAN {
        int Id_Karyawan PK
        int Id_Setoran FK
        int Id_Pengajuan FK
        varchar Nama_Karyawan
        varchar Posisi_Karyawan
    }
    KRITERIA {
        int Id_Kriteria PK
        varchar Jenis_Kriteria
        varchar Keterangan_Kriteria
    }
    LAPORAN_KEUANGAN {
        int Id_Laporan PK
        varchar Jenis_Laporan
        date Tgl_Laporan
        text Keterangan_Laporan
    }
    PENGAJUAN_BANTUAN {
        int Id_Pengajuan PK
        varchar Jenis_Bantuan
        int Jumlah_Bantuan
        date Tgl_Pengajuan
        varchar Dokumen_Bukti
        varchar Status
        int Id_Kriteria FK
    }
    SETORAN {
        int Id_Setoran PK
        int Jumlah_Setoran
        date Tgl_Setoran
    }
    TRANSAKSI {
        int Id_Transaksi PK
        varchar Jenis_Transaksi
        int Jumlah_Transaksi
        text Tgl_Transaksi
    }

    ADMIN ||--o{ DAP : "dap_ibfk_3"
    LAPORAN_KEUANGAN ||--o{ DAP : "dap_ibfk_1"
    TRANSAKSI ||--o{ DAP : "dap_ibfk_2"
    PENGAJUAN_BANTUAN ||--o{ DAP : "dap_ibfk_4"
    SETORAN ||--o{ DAP : "dap_ibfk_5"
    SETORAN ||--o{ KARYAWAN : "karyawan_ibfk_1"
    PENGAJUAN_BANTUAN ||--o{ KARYAWAN : "karyawan_ibfk_2"
    KRITERIA ||--o{ PENGAJUAN_BANTUAN : "pengajuan_bantuan_ibfk_1"
```

## Tables

| Table | Purpose | Foreign keys |
|---|---|---|
| `admin` | Administrators who manage the wallet | none |
| `dap` | The wallet (*Dompet Amal Polibatam*) and its total funds | `laporan_keuangan`, `transaksi`, `admin`, `pengajuan_bantuan`, `setoran` |
| `karyawan` | Staff members (name, position) | `setoran`, `pengajuan_bantuan` |
| `kriteria` | Eligibility criteria for aid (marriage, childbirth, medical) | none |
| `laporan_keuangan` | Daily, monthly and yearly financial reports | none |
| `pengajuan_bantuan` | Aid requests with amount, proof document and status | `kriteria` |
| `setoran` | Deposits (monthly contributions) | none |
| `transaksi` | Money movements (bank transfers) | none |

## Observations

- Every foreign key sits on the `dap` and `karyawan` side, so one `dap` row points to exactly one report, transaction, deposit and request. The original conceptual [ERD](design/erd.png) draws these as one-to-many in the other direction; this diagram shows what the SQL actually enforces.
- `transaksi.Tgl_Transaksi` is `text` (format `DD-MM-YYYY`), not `date`.
- There are no `ON DELETE` rules and no unique constraints besides primary keys.

## Screenshots

| `kriteria` | `pengajuan_bantuan` |
|---|---|
| ![kriteria table in phpMyAdmin](screenshots/db-kriteria.png) | ![pengajuan_bantuan table in phpMyAdmin](screenshots/db-pengajuan-bantuan.png) |

## Import

```bash
mysql -u root -p -e "CREATE DATABASE mini_pbl"
mysql -u root -p mini_pbl < db/mini_pbl.sql
```
