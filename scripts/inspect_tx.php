<?php
$id = $argv[1] ?? 'TK-0000080';
$mysqli = new mysqli('localhost','root','','gudang');
if ($mysqli->connect_error) { echo "DB connect error: " . $mysqli->connect_error . PHP_EOL; exit(1); }
$id_esc = $mysqli->real_escape_string($id);
$q = "SELECT bk.*, b.foto AS foto_barang, b.id_barang FROM tbl_barang_keluar bk LEFT JOIN tbl_barang b ON bk.barang = b.id_barang WHERE bk.id_transaksi='".$id_esc."'";
$res = $mysqli->query($q) or die('Query error: '. $mysqli->error);
$row = $res->fetch_assoc();
if (!$row) { echo "No row for id $id\n"; exit(0); }
print_r($row);
$foto = $row['foto_barang'] ?? $row['foto'] ?? '';
$paths = [
    __DIR__ . '/../images/' . $foto,
    __DIR__ . '/../images/pengembalian/' . $foto
];
foreach ($paths as $p) {
    echo "Checking: $p -> " . (file_exists($p) ? 'FOUND' : 'MISSING') . PHP_EOL;
}
$cto = __DIR__ . '/../images/' . ($row['foto'] ?? '');
if (file_exists($cto)) {
    echo "File size: " . filesize($cto) . PHP_EOL;
} else {
    echo "Product photo file not found at expected path(s).\n";
}
exit(0);
