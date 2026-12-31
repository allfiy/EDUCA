<?php

function tandaiNotifikasiDibaca() {
    $pelajar = wajibLogin(); db()->prepare('UPDATE notifikasi_pelajar SET sudah_dibaca = 1 WHERE id_pelajar = ?')->execute([$pelajar['id_pelajar']]); berhasil(['read' => true]);
}
