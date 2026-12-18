import tkinter as tk
from tkinter import ttk, messagebox
import mysql.connector
from mysql.connector import Error


DB_CONFIG = {
    "host": "127.0.0.1",
    "port": 8889,  # MAMP portun 3306 ise burayi 3306 yap
    "user": "root",
    "password": "root",
    "database": "podcast_platformu",
}


class BasitPodcastArayuz:
    def __init__(self, root: tk.Tk):
        self.root = root
        self.root.title("Podcast Platformu")
        self.root.geometry("960x600")
        self.root.configure(bg="#18181b")

        style = ttk.Style(self.root)
        style.theme_use("clam")
        style.configure("TFrame", background="#18181b")
        style.configure("TLabel", background="#18181b", foreground="#f4f4f5", font=("Segoe UI", 10))
        style.configure("TButton", font=("Segoe UI", 9, "bold"), padding=6)
        style.configure("Treeview", background="#27272a", foreground="#f4f4f5", fieldbackground="#27272a", rowheight=26)
        style.configure("Treeview.Heading", background="#3f3f46", foreground="#ffffff", font=("Segoe UI", 9, "bold"))

        self._kur()
        self.calistir("CALL sp_bolumleri_listele()")

    def _kur(self):
        # 1. Ust kisim: Rapor / Listeleme butonlari
        ust = ttk.Frame(self.root, padding=10)
        ust.pack(fill="x")

        butonlar = [
            ("Bolumler", "CALL sp_bolumleri_listele()"),
            ("Program & Sponsor", "CALL sp_program_sponsor_listele()"),
            ("Cok Dinlenenler", "CALL sp_cok_dinlenen_bolumler()"),
            ("Uzun Bolumler", "CALL sp_uzun_bolumler()"),
            ("Arsiv", "CALL sp_arsiv_listele()"),
        ]
        for ad, sp in butonlar:
            ttk.Button(ust, text=ad, command=lambda q=sp: self.calistir(q)).pack(side="left", padx=4)

        # 2. Orta kisim: Veri tablosu
        orta = ttk.Frame(self.root, padding=(10, 0, 10, 8))
        orta.pack(fill="both", expand=True)

        self.tablo = ttk.Treeview(orta, show="headings")
        sc_y = ttk.Scrollbar(orta, orient="vertical", command=self.tablo.yview)
        self.tablo.configure(yscrollcommand=sc_y.set)
        self.tablo.pack(side="left", fill="both", expand=True)
        sc_y.pack(side="right", fill="y")

        # 3. Alt kisim: Tek satirda kolay Ekle / Guncelle / Sil
        alt = ttk.Frame(self.root, padding=10)
        alt.pack(fill="x")

        ttk.Label(alt, text="Yeni Bolum -> Prog ID:").grid(row=0, column=0, padx=2, sticky="e")
        self.prog_id = ttk.Entry(alt, width=6)
        self.prog_id.grid(row=0, column=1, padx=2)

        ttk.Label(alt, text="Baslik:").grid(row=0, column=2, padx=2, sticky="e")
        self.baslik = ttk.Entry(alt, width=18)
        self.baslik.grid(row=0, column=3, padx=2)

        ttk.Label(alt, text="Sure:").grid(row=0, column=4, padx=2, sticky="e")
        self.sure = ttk.Entry(alt, width=6)
        self.sure.grid(row=0, column=5, padx=2)

        ttk.Label(alt, text="Tarih:").grid(row=0, column=6, padx=2, sticky="e")
        self.tarih = ttk.Entry(alt, width=11)
        self.tarih.grid(row=0, column=7, padx=2)

        ttk.Button(alt, text="Ekle", command=self.ekle).grid(row=0, column=8, padx=6)

        ttk.Label(alt, text="Bolum ID:").grid(row=1, column=0, padx=2, pady=6, sticky="e")
        self.hediye_id = ttk.Entry(alt, width=6)
        self.hediye_id.grid(row=1, column=1, padx=2, pady=6)

        ttk.Label(alt, text="Yeni Sure:").grid(row=1, column=2, padx=2, pady=6, sticky="e")
        self.yeni_sure = ttk.Entry(alt, width=8)
        self.yeni_sure.grid(row=1, column=3, padx=2, pady=6, sticky="w")

        ttk.Button(alt, text="Sure Guncelle", command=self.guncelle).grid(row=1, column=4, columnspan=2, padx=4, pady=6)
        ttk.Button(alt, text="Bolumu Sil", command=self.sil).grid(row=1, column=6, columnspan=2, padx=4, pady=6)

        self.durum = ttk.Label(self.root, text="Hazir")
        self.durum.pack(anchor="w", padx=12, pady=(0, 8))

    def calistir(self, sorgu: str, params=()):
        bag = None
        cur = None
        try:
            bag = mysql.connector.connect(**DB_CONFIG)
            cur = bag.cursor()
            cur.execute(sorgu, params)

            adet = 0
            if cur.with_rows:
                satirlar = cur.fetchall()
                kolonlar = [d[0] for d in cur.description] if cur.description else []
                self.tablo.delete(*self.tablo.get_children())
                self.tablo["columns"] = kolonlar
                for k in kolonlar:
                    self.tablo.heading(k, text=k)
                    self.tablo.column(k, width=140, anchor="w")
                for s in satirlar:
                    self.tablo.insert("", "end", values=s)
                adet = len(satirlar)

            bag.commit()
            self.durum.configure(text=f"Tamam: {sorgu} ({adet} kayit)")
            return True
        except Error as err:
            if bag:
                try:
                    bag.rollback()
                except Error:
                    pass
            messagebox.showerror("Hata", str(err))
            return False
        finally:
            if cur:
                try:
                    cur.close()
                except Error:
                    pass
            if bag and bag.is_connected():
                bag.close()

    def ekle(self):
        try:
            p_id = int(self.prog_id.get().strip())
            b_adi = self.baslik.get().strip()
            dk = int(self.sure.get().strip())
            trh = self.tarih.get().strip()
            if not b_adi or not trh:
                raise ValueError()
        except ValueError:
            messagebox.showwarning("Uyari", "Program ID, baslik, sure ve tarih (YYYY-AA-GG) alanlarini dogru gir.")
            return

        if self.calistir("CALL sp_bolum_ekle(%s, %s, %s, %s)", (p_id, b_adi, dk, trh)):
            messagebox.showinfo("Basarili", "Bolum eklendi.")
            self.calistir("CALL sp_bolumleri_listele()")

    def guncelle(self):
        try:
            b_id = int(self.hediye_id.get().strip())
            dk = int(self.yeni_sure.get().strip())
        except ValueError:
            messagebox.showwarning("Uyari", "Bolum ID ve yeni sure sayi olmali.")
            return

        if self.calistir("CALL sp_bolum_sure_guncelle(%s, %s)", (b_id, dk)):
            messagebox.showinfo("Basarili", "Sure guncellendi.")
            self.calistir("CALL sp_bolumleri_listele()")

    def sil(self):
        try:
            b_id = int(self.hediye_id.get().strip())
        except ValueError:
            messagebox.showwarning("Uyari", "Silmek icin Bolum ID alanina sayi gir.")
            return

        if self.calistir("CALL sp_bolum_sil(%s)", (b_id,)):
            messagebox.showinfo("Basarili", "Bolum silindi.")
            self.calistir("CALL sp_bolumleri_listele()")


if __name__ == "__main__":
    pencere = tk.Tk()
    BasitPodcastArayuz(pencere)
    pencere.mainloop()