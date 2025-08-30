<?php
require_once __DIR__ . '/../config/database.php';

$id = 'TK-0000033';
$status = 'Disetujui';

$update = "UPDATE tbl_barang_keluar SET status='$status', tanggal_persetujuan = NOW() WHERE id_transaksi='$id'";

if (mysqli_query($mysqli, $update)) {
    echo "Update OK\n";
} else {
    echo "Update FAIL: " . mysqli_error($mysqli) . "\n";
}

$res = mysqli_query($mysqli, "SELECT id_transaksi, status, tanggal_persetujuan, tanggal_penolakan FROM tbl_barang_keluar WHERE id_transaksi='$id'");
if ($res) {
    $row = mysqli_fetch_assoc($res);
    var_export($row);
    echo "\n";
} else {
    echo "Select FAIL: " . mysqli_error($mysqli) . "\n";
}
