-- Migration script untuk menambahkan kolom volume_air ke tabel fuzzy_calculations
-- Jalankan script ini jika database sudah ada dan perlu ditambahkan kolom volume_air

USE fuzzy_irrigation;

-- Tambahkan kolom volume_air setelah durasi_output
ALTER TABLE fuzzy_calculations 
ADD COLUMN volume_air DECIMAL(8,2) NOT NULL DEFAULT 0.0 
COMMENT 'Volume air yang diprediksi (liter)' 
AFTER durasi_output;

-- Update data yang sudah ada dengan menghitung volume_air dari durasi_output
-- Asumsi: 1 detik = 0.1 liter air
UPDATE fuzzy_calculations 
SET volume_air = durasi_output * 0.1 
WHERE volume_air = 0.0;

-- Tampilkan struktur tabel yang sudah diupdate
DESCRIBE fuzzy_calculations;

-- Tampilkan beberapa data untuk verifikasi
SELECT id, durasi_output, volume_air, tingkat_kebutuhan, created_at 
FROM fuzzy_calculations 
ORDER BY created_at DESC 
LIMIT 5;