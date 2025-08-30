<?php
require_once __DIR__ . '/../config/database.php';

echo "tbl_serial_inventory:\n";
$res = mysqli_query($mysqli, "SELECT id, id_barang, serial_number, status, reserved_for_transaction, used_in_transaction FROM tbl_serial_inventory ORDER BY id");
while ($r = mysqli_fetch_assoc($res)) {
    var_export($r);
    echo "\n";
}

echo "\ntransactions for B0004:\n";
$res2 = mysqli_query($mysqli, "SELECT id_transaksi, barang, serial_number, status FROM tbl_barang_keluar WHERE barang='B0004'");
while ($r = mysqli_fetch_assoc($res2)) {
    var_export($r);
    echo "\n";
}
