<?php
// Script singkat untuk memeriksa keberadaan file foto berdasarkan nama yang tersimpan di DB
$mysqli = new mysqli('localhost','root','','gudang');
if ($mysqli->connect_error) {
    echo "Gagal koneksi ke database: " . $mysqli->connect_error . PHP_EOL;
    exit(1);
}

$baseDir = __DIR__ . '/../images/';
echo "Memeriksa folder images: $baseDir" . PHP_EOL . PHP_EOL;

// Check tbl_barang
echo "=== tbl_barang ===" . PHP_EOL;
$res = $mysqli->query("SELECT id_barang, nama_barang, foto FROM tbl_barang");
if (!$res) { echo "Query error: " . $mysqli->error . PHP_EOL; }
$missingCount = 0; $noFoto = 0;
while ($row = $res->fetch_assoc()) {
    $id = $row['id_barang'];
    $name = $row['nama_barang'];
    $foto = $row['foto'];
    if (empty($foto)) {
        echo "[NO FOTO] id_barang=$id | nama={$name} | foto=(kosong)" . PHP_EOL;
        $noFoto++;
        continue;
    }
    $path = $baseDir . $foto;
    if (!file_exists($path)) {
        echo "[MISSING FILE] id_barang=$id | nama={$name} | foto={$foto} | expected={$path}" . PHP_EOL;
        $missingCount++;
    }
}
echo "Selesai tbl_barang: $noFoto tanpa foto, $missingCount file hilang." . PHP_EOL . PHP_EOL;

// Check tbl_barang_keluar pengembalian photos
echo "=== tbl_barang_keluar (foto_pengembalian) ===" . PHP_EOL;
$res2 = $mysqli->query("SELECT id_transaksi, barang, foto_pengembalian FROM tbl_barang_keluar");
if (!$res2) { echo "Query error: " . $mysqli->error . PHP_EOL; }
$missingCount2 = 0; $noFoto2 = 0;
while ($row = $res2->fetch_assoc()) {
    $id = $row['id_transaksi'];
    $barang = $row['barang'];
    $foto = $row['foto_pengembalian'];
    if (empty($foto)) {
        $noFoto2++;
        continue;
    }
    $path = $baseDir . $foto;
    if (!file_exists($path)) {
        echo "[MISSING FILE] id_transaksi=$id | barang={$barang} | foto_pengembalian={$foto} | expected={$path}" . PHP_EOL;
        $missingCount2++;
    }
}
echo "Selesai tbl_barang_keluar: $noFoto2 tanpa foto_pengembalian, $missingCount2 file hilang." . PHP_EOL . PHP_EOL;

// Summary
echo "=== Summary ===" . PHP_EOL;
echo "tbl_barang: $noFoto tanpa foto, $missingCount file hilang." . PHP_EOL;
echo "tbl_barang_keluar: $noFoto2 tanpa foto_pengembalian, $missingCount2 file hilang." . PHP_EOL;

$mysqli->close();
exit(0);
