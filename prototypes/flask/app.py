from flask import Flask, render_template
app = Flask(__name__)

# Definisikan kelas Donatur dan Donasi
class Donatur:
    def __init__(self, nama, email, alamat):
        self.nama = nama
        self.email = email
        self.alamat = alamat
        self.total_donasi = 0
        
    def tambah_donasi(self, jumlah):
        self.total_donasi += jumlah
        
    def hitung_total_donasi(self):
        return self.total_donasi
    
class Donasi:
    def __init__(self, donatur, jumlah, keterangan):
        self.donatur = donatur
        self.jumlah = jumlah
        self.keterangan = keterangan

# Contoh data donatur dan donasi
johndoe = Donatur('John Doe', 'johndoe@example.com', 'Jl. Sudirman No. 123')
janedoe = Donatur('Jane Doe', 'janedoe@example.com', 'Jl. Ahmad Yani No. 456')

donasi1 = Donasi(johndoe, 100000, 'Untuk bantuan korban banjir')
donasi2 = Donasi(janedoe, 50000, 'Untuk bantuan korban gempa')

# Definisikan route untuk halaman utama
@app.route('/')
def index():
    # Tampilkan data donatur dan donasi dalam halaman HTML
    return render_template('index.html', donatur1=johndoe, donatur2=janedoe, donasi1=donasi1, donasi2=donasi2)

if __name__ == '__main__':
    app.run(debug=True)
