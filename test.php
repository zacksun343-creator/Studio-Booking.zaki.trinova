<?php
require_once 'config/database.php';

// Test format_rupiah
echo format_rupiah(150000) . "<br>"; // Output: Rp 150.000
echo format_rupiah(1500000) . "<br>"; // Output: Rp 1.500.000

// Test format_tanggal
echo format_tanggal('2025-11-18') . "<br>"; // Output: 18 November 2025

echo "✅ Semua fungsi berjalan!";
?>
```
```
