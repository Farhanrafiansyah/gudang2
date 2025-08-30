<!DOCTYPE html>
<html>
<head>
    <title>Database Setup - Rack & Basket Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; line-height: 1.6; }
        .success { color: green; }
        .error { color: red; }
        .warning { color: orange; }
        hr { margin: 15px 0; }
        .container { max-width: 800px; margin: 0 auto; }
        .btn { display: inline-block; margin-top: 20px; padding: 10px 20px; background: #007bff; color: white; text-decoration: none; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Creating Rack and Basket Management Tables</h2>
        <hr>

<?php
// Script to create rack and basket management tables
// This script will execute the SQL commands to create the required tables

// Include database configuration
require_once "../config/database.php";

// Check database connection
if (!$mysqli) {
    echo "<p class='error'>❌ Database connection failed: " . mysqli_connect_error() . "</p>";
    exit;
}

echo "<p class='success'>✓ Database connection successful</p>";
echo "<hr>";

// Check if tables already exist
$check_rak = mysqli_query($mysqli, "SHOW TABLES LIKE 'tbl_rak'");
$check_keranjang = mysqli_query($mysqli, "SHOW TABLES LIKE 'tbl_keranjang'");

if (mysqli_num_rows($check_rak) > 0) {
    echo "<p class='warning'>⚠️ Table 'tbl_rak' already exists. Skipping creation.</p>";
}

if (mysqli_num_rows($check_keranjang) > 0) {
    echo "<p class='warning'>⚠️ Table 'tbl_keranjang' already exists. Skipping creation.</p>";
}

// SQL commands to create tables
$sql_commands = [];

// Add table creation commands only if tables don't exist
if (mysqli_num_rows($check_rak) === 0) {
    $sql_commands[] = [
        "name" => "Create tbl_rak table",
        "sql" => "CREATE TABLE `tbl_rak` (
          `id_rak` int NOT NULL AUTO_INCREMENT,
          `kode_rak` varchar(10) NOT NULL,
          `nama_rak` varchar(100) NOT NULL,
          `lokasi` varchar(200) DEFAULT NULL,
          `kapasitas` int DEFAULT 0,
          `keterangan` text,
          PRIMARY KEY (`id_rak`),
          UNIQUE KEY `kode_rak` (`kode_rak`)
        ) ENGINE=InnoDB DEFAULT CHARSET=latin1"
    ];
    
    $sql_commands[] = [
        "name" => "Insert sample data for tbl_rak",
        "sql" => "INSERT INTO `tbl_rak` (`kode_rak`, `nama_rak`, `lokasi`, `kapasitas`, `keterangan`) VALUES
        ('R001', 'Rak Utama 1', 'Lantai 1 - Sektor A', 50, 'Rak utama untuk penyimpanan barang elektronik'),
        ('R002', 'Rak Utama 2', 'Lantai 1 - Sektor B', 50, 'Rak untuk penyimpanan kabel dan aksesoris'),
        ('R003', 'Rak Cadangan', 'Lantai 2 - Sektor A', 30, 'Rak cadangan untuk barang overflow')"
    ];
}

if (mysqli_num_rows($check_keranjang) === 0) {
    $sql_commands[] = [
        "name" => "Create tbl_keranjang table",
        "sql" => "CREATE TABLE `tbl_keranjang` (
          `id_keranjang` int NOT NULL AUTO_INCREMENT,
          `kode_keranjang` varchar(10) NOT NULL,
          `nama_keranjang` varchar(100) NOT NULL,
          `id_rak` int DEFAULT NULL,
          `kapasitas` int DEFAULT 0,
          `kondisi` varchar(50) DEFAULT 'Baik',
          `keterangan` text,
          PRIMARY KEY (`id_keranjang`),
          UNIQUE KEY `kode_keranjang` (`kode_keranjang`),
          KEY `fk_rak` (`id_rak`),
          FOREIGN KEY (`id_rak`) REFERENCES `tbl_rak` (`id_rak`) ON DELETE SET NULL ON UPDATE CASCADE
        ) ENGINE=InnoDB DEFAULT CHARSET=latin1"
    ];
    
    $sql_commands[] = [
        "name" => "Insert sample data for tbl_keranjang",
        "sql" => "INSERT INTO `tbl_keranjang` (`kode_keranjang`, `nama_keranjang`, `id_rak`, `kapasitas`, `kondisi`, `keterangan`) VALUES
        ('K001', 'Keranjang A1', 1, 10, 'Baik', 'Keranjang untuk barang kecil'),
        ('K002', 'Keranjang A2', 1, 10, 'Baik', 'Keranjang untuk spare parts'),
        ('K003', 'Keranjang B1', 2, 15, 'Baik', 'Keranjang untuk kabel'),
        ('K004', 'Keranjang B2', 2, 15, 'Baik', 'Keranjang untuk tools'),
        ('K005', 'Keranjang C1', 3, 8, 'Baik', 'Keranjang cadangan')"
    ];
}

if (empty($sql_commands)) {
    echo "<p class='warning'>ℹ️ All tables already exist. No action needed.</p>";
} else {
    $success_count = 0;
    $error_count = 0;

    // Execute each SQL command
    foreach ($sql_commands as $index => $command) {
        echo "<p><strong>Executing: " . $command['name'] . "</strong></p>";
        
        try {
            if (mysqli_query($mysqli, $command['sql'])) {
                echo "<p class='success'>✓ Success: Command executed successfully</p>";
                $success_count++;
            } else {
                echo "<p class='error'>✗ Error: " . mysqli_error($mysqli) . "</p>";
                $error_count++;
            }
        } catch (Exception $e) {
            echo "<p class='error'>✗ Exception: " . $e->getMessage() . "</p>";
            $error_count++;
        }
        
        echo "<hr>";
    }

    // Summary
    echo "<h3>Summary:</h3>";
    echo "<p><strong>Total Commands:</strong> " . count($sql_commands) . "</p>";
    echo "<p class='success'><strong>Successful:</strong> " . $success_count . "</p>";
    echo "<p class='error'><strong>Failed:</strong> " . $error_count . "</p>";

    if ($error_count === 0) {
        echo "<p class='success' style='font-weight: bold; font-size: 18px;'>🎉 All tables created successfully!</p>";
        echo "<p>You can now access the rack and basket management modules from the sidebar menu.</p>";
    } else {
        echo "<p class='warning' style='font-weight: bold;'>⚠️ Some errors occurred during table creation.</p>";
        echo "<p>Please check the errors above and try again.</p>";
    }
}

// Close database connection
mysqli_close($mysqli);
?>

        <a href="../main.php?module=dashboard" class="btn">Return to Dashboard</a>
        <a href="../main.php?module=rak" class="btn" style="background: #28a745;">View Rak Module</a>
        <a href="../main.php?module=keranjang" class="btn" style="background: #17a2b8;">View Keranjang Module</a>
    </div>
</body>
</html>