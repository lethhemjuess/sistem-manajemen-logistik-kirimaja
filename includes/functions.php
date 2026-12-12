<?php
require_once __DIR__ . '/../config.php';
function e($v): string { return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8'); }
function redirect(string $url): never { header('Location: '.$url); exit; }
function logged_in(): bool { return !empty($_SESSION['user']); }
function require_login(): void { if (!logged_in()) redirect((str_contains($_SERVER['PHP_SELF'],'/admin/')||str_contains($_SERVER['PHP_SELF'],'/user/'))?'../login.php':'login.php'); }
function require_admin(): void { require_login(); if (($_SESSION['user']['role'] ?? '') !== 'admin') { http_response_code(403); exit('Akses ditolak. Halaman ini hanya untuk admin.'); } }
function current_user(): array { return $_SESSION['user'] ?? []; }
function flash(string $type, string $message): void { $_SESSION['flash'] = ['type'=>$type,'message'=>$message]; }
function show_flash(): void { if (!empty($_SESSION['flash'])) { $f=$_SESSION['flash']; echo '<div class="alert '.e($f['type']).'">'.e($f['message']).'</div>'; unset($_SESSION['flash']); } }
function app_url(string $path=''): string { return $path; }
function page_header(string $title, string $active=''): void {
  $u=current_user(); $isAdmin=($u['role']??'')==='admin';
  echo '<!doctype html><html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>'.e($title).' | KirimAja</title><link rel="stylesheet" href="'.(str_contains($_SERVER['PHP_SELF'],'/admin/')||str_contains($_SERVER['PHP_SELF'],'/user/')?'../':'').'assets/style.css"><link rel="preconnect" href="https://fonts.googleapis.com"><link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet"></head><body>';
  echo '<div class="app-shell"><aside class="sidebar"><a class="brand" href="'.($isAdmin?'../admin/index.php':'../user/index.php').'"> <span class="brand-mark">K</span><span>Kirim<span class="brand-light">Aja</span><small>LOGISTICS PLATFORM</small></span></a><div class="side-label">MENU UTAMA</div>';
  if ($isAdmin) { $items=[['index.php','▦','Dashboard'],['crud.php?table=pengiriman','↗','Pengiriman'],['crud.php?table=paket','▣','Data Paket'],['crud.php?table=kurir','♧','Data Kurir'],['crud.php?table=armada','▤','Data Armada'],['crud.php?table=cabang_agen','⌖','Cabang Agen'],['crud.php?table=tarif_wilayah','＄','Tarif Wilayah'],['crud.php?table=riwayat_tracking','◎','Tracking'],['crud.php?table=biaya_pengiriman','▤','Pembayaran'],['crud.php?table=pengirim','♙','Pengirim'],['crud.php?table=penerima','♙','Penerima']]; }
  else { $items=[['index.php','▦','Dashboard'],['buat-pengiriman.php','＋','Kirim Paket'],['tracking.php','◎','Lacak Paket'],['riwayat.php','◷','Riwayat Pengiriman'],['profil.php','♙','Profil Saya']]; }
  foreach($items as $it){$href=$it[0];$label=$it[2];$on=($active===$label)?' active':'';echo '<a class="nav-link'.$on.'" href="'.$href.'"><span>'.$it[1].'</span>'.$label.'</a>';}
  echo '<div class="sidebar-bottom"><div class="help-card"><div class="help-icon">✦</div><b>Butuh bantuan?</b><p>Kelola pengiriman dengan lebih mudah bersama KirimAja.</p></div><a class="nav-link logout" href="'.(str_contains($_SERVER['PHP_SELF'],'/admin/')||str_contains($_SERVER['PHP_SELF'],'/user/')?'../':'').'logout.php"><span>↪</span>Keluar</a></div></aside><main class="main-content"><header class="topbar"><div><div class="eyebrow">'.($isAdmin?'ADMINISTRATOR':'CUSTOMER PORTAL').'</div><div class="top-title">'.e($title).'</div></div><div class="top-user"><div class="avatar">'.strtoupper(substr($u['name']??'U',0,1)).'</div><div><b>'.e($u['name']??'Pengguna').'</b><small>'.e(ucfirst($u['role']??'user')).'</small></div></div>'.($isAdmin ? '<a class="top-logout" href="../logout.php">↪ Logout</a>' : '').'</header><section class="page-content">';
}
function page_footer(): void { echo '</section><footer class="footer">© '.date('Y').' KirimAja Logistics. Sistem Manajemen Logistik & Ekspedisi Kurir.</footer></main></div><script src="'.(str_contains($_SERVER['PHP_SELF'],'/admin/')||str_contains($_SERVER['PHP_SELF'],'/user/')?'../':'').'assets/app.js"></script></body></html>'; }
