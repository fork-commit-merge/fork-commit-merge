// Konversi suhu Celsius <-> Fahrenheit 

use std::io::{self, Write}; 

// Suhu terendah yang mungkin ada secara fisika (nol mutlak). mencegah user masukin sembarangan
const NOL_MUTLAK_C: f64 = -273.15;
const NOL_MUTLAK_F: f64 = -459.67;

// Mengubah teks langsung ke akhir seperti 35.6C etc
// Result berarti fungsi bisa berhasil (Ok) atau gagal (Err berisi pesan).
fn konversi(input: &str) -> Result<String, String> {
    // Rapikan input: buang spasi tepi, jadikan huruf besar,
    // dan terima koma desimal menyesuaikan beberapa tempat (36,5 -> 36.5).
    let teks = input.trim().to_uppercase().replace(',', ".");

    // Huruf terakhir adalah satuan. Jika input kosong, `?` langsung
    // mengembalikan Err dan keluar dari fungsi, mencegah user menggunakan selain C dan F
    let satuan = teks.chars().last().ok_or("Input masih kosong.")?;
    if satuan != 'C' && satuan != 'F' {
        return Err("Akhiri dengan C atau F, contoh: 36.5C".to_string());
    }

    // Sisakan hanya angka tanpa uruf
    // Simbol derajat boleh ikut diketik (36°C), lalu dibuang di sini.
    let angka = teks[..teks.len() - 1]
        .trim()
        .trim_end_matches('°')
        .trim();

    // parse() mengubah teks menjadi angka desimal (f64).
    // map_err mengganti error bawaan dengan pesan yang mudah dipahami.
    let nilai: f64 = angka
        .parse()
        .map_err(|_| format!("'{angka}' bukan angka yang valid."))?;

    // parse() juga menerima "nan" dan "inf", jadi harus ditolak manual.
    if !nilai.is_finite() {
        return Err("Angka harus berupa bilangan biasa.".to_string());
    }

    // Tentukan batas bawah, hasil hitung, dan satuan tujuan sekaligus.
    let (batas, hasil, tujuan) = if satuan == 'C' {
        (NOL_MUTLAK_C, nilai * 9.0 / 5.0 + 32.0, 'F')
    } else {
        (NOL_MUTLAK_F, (nilai - 32.0) * 5.0 / 9.0, 'C')
    };

    if nilai < batas {
        return Err(format!("Di bawah nol mutlak ({batas} °{satuan})."));
    }

    // {:.2} = tampilkan 2 angka di belakang koma.
    Ok(format!("{nilai} °{satuan} = {hasil:.2} °{tujuan}"))
}

fn main() {
    println!("=== Konversi Suhu ===");
    println!("Contoh: 36.5C atau 98.6F. Ketik q untuk keluar.");

    // Satu wadah teks yang dipakai ulang di setiap putaran (hemat alokasi).
    let mut input = String::new();

    loop {
        print!("\n> ");
        // print! tidak otomatis tampil, jadi paksa keluar dengan flush().
        // `let _ =` artinya kegagalan flush sengaja diabaikan.
        let _ = io::stdout().flush();

        input.clear(); // kosongkan isi putaran sebelumnya

        match io::stdin().read_line(&mut input) {
            Ok(0) => break, // 0 byte = input ditutup (Ctrl+Z lalu Enter di Windows)
            Ok(_) => {}     // berhasil membaca, lanjut
            Err(e) => {
                eprintln!("Gagal membaca input: {e}");
                break;
            }
        }

        // eq_ignore_ascii_case: "q" dan "Q" dianggap sama.
        if input.trim().eq_ignore_ascii_case("q") {
            break;
        }

        // Cetak hasil atau pesan error; program tetap berjalan.
        match konversi(&input) {
            Ok(hasil) => println!("{hasil}"),
            Err(pesan) => println!("Error: {pesan}"),
        }
    }

    println!("Selesai.");
}