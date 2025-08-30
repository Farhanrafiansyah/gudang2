<?php
// One-time migration: add tanggal_persetujuan and tanggal_penolakan to tbl_barang_keluar
require_once __DIR__ . '/../config/database.php';

$queries = [
    "ALTER TABLE tbl_barang_keluar ADD COLUMN tanggal_persetujuan DATETIME NULL AFTER status",
    "ALTER TABLE tbl_barang_keluar ADD COLUMN tanggal_penolakan DATETIME NULL AFTER tanggal_persetujuan",
];

foreach ($queries as $q) {
    if (mysqli_query($mysqli, $q)) {
        echo "OK: $q<br>";
    } else {
        echo "ERROR: " . mysqli_error($mysqli) . " for query: $q<br>";
    }
}

echo "Done.";
