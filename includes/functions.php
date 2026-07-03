<?php
if (session_status() === PHP_SESSION_NONE) session_start();
require_once __DIR__ . '/db.php';

function e($value) { return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); }
function url($path = '') { return rtrim(BASE_URL, '/') . '/' . ltrim($path, '/'); }
function redirect($path) { header('Location: ' . url($path)); exit; }
function is_post() { return $_SERVER['REQUEST_METHOD'] === 'POST'; }

function csrf_token() {
    if (empty($_SESSION['csrf_token'])) $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
    return $_SESSION['csrf_token'];
}
function csrf_field() { echo '<input type="hidden" name="csrf_token" value="' . e(csrf_token()) . '">'; }
function verify_csrf() {
    if (!isset($_POST['csrf_token']) || !hash_equals($_SESSION['csrf_token'] ?? '', $_POST['csrf_token'])) {
        http_response_code(403); die('Invalid CSRF token');
    }
}
function flash($type, $message) { $_SESSION['flash'][] = ['type' => $type, 'message' => $message]; }
function show_flash() {
    if (!empty($_SESSION['flash'])) {
        foreach ($_SESSION['flash'] as $f) echo '<div class="alert alert-' . e($f['type']) . '">' . e($f['message']) . '</div>';
        unset($_SESSION['flash']);
    }
}
function current_user() { return $_SESSION['user'] ?? null; }
function is_logged_in() { return isset($_SESSION['user']); }
function require_login($role = null) {
    if (!is_logged_in()) { flash('warning', 'Please login first.'); redirect('login.php'); }
    if ($role && ($_SESSION['user']['role'] ?? '') !== $role) { http_response_code(403); die('Access denied'); }
}
function login_user($user) {
    session_regenerate_id(true);
    $_SESSION['user'] = ['id' => $user['id'], 'name' => $user['name'], 'email' => $user['email'], 'role' => $user['role']];
}
function paginate($total, $page, $perPage, $baseUrl) {
    $pages = max(1, (int)ceil($total / $perPage));
    if ($pages <= 1) return '';
    $html = '<div class="pagination">';
    for ($i=1; $i <= $pages; $i++) {
        $sep = strpos($baseUrl, '?') === false ? '?' : '&';
        $html .= '<a class="' . ($i == $page ? 'active' : '') . '" href="' . e($baseUrl . $sep . 'page=' . $i) . '">' . $i . '</a>';
    }
    return $html . '</div>';
}
function get_departments($pdo) { return $pdo->query('SELECT * FROM departments ORDER BY name')->fetchAll(); }
function appointment_badge($status) { return '<span class="badge badge-' . strtolower(e($status)) . '">' . e($status) . '</span>'; }
function payment_badge($status) { return '<span class="badge badge-' . strtolower(e($status)) . '">' . e($status) . '</span>'; }
?>
