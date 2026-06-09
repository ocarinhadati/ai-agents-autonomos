<?php
/**
 * Configurações Principais
 * config.php - Coloque na raiz do seu servidor
 */

// ============================================
// BANCO DE DADOS
// ============================================
define('DB_HOST', 'localhost');
define('DB_USER', 'seu_usuario_mysql');
define('DB_PASS', 'sua_senha_mysql');
define('DB_NAME', 'ai_agents');

// ============================================
// CHAVES DE API (Complete com suas chaves)
// ============================================
define('OPENAI_API_KEY', 'sua_chave_openai_aqui');
define('HUGGINGFACE_API_KEY', 'sua_chave_huggingface_aqui');

// ============================================
// REDES SOCIAIS (Complete com seus tokens)
// ============================================
define('INSTAGRAM_TOKEN', '');
define('TIKTOK_TOKEN', '');
define('FACEBOOK_TOKEN', '');
define('TWITTER_TOKEN', '');

// ============================================
// CONFIGURAÇÕES GERAIS
// ============================================
define('APP_NAME', 'AI Agents Autônomos');
define('APP_URL', 'http://seudominio.com');
define('TIMEZONE', 'America/Sao_Paulo');

date_default_timezone_set(TIMEZONE);

// ============================================
// CONECTAR AO BANCO DE DADOS
// ============================================
try {
    $pdo = new PDO(
        "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8mb4",
        DB_USER,
        DB_PASS,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]
    );
    
    $db_connected = true;
} catch (Exception $e) {
    $db_connected = false;
    $db_error = $e->getMessage();
}

// ============================================
// FUNÇÕES GLOBAIS
// ============================================

function logEvent($type, $message, $data = []) {
    $timestamp = date('Y-m-d H:i:s');
    $log_file = __DIR__ . '/logs/app.log';
    
    if (!is_dir(dirname($log_file))) {
        mkdir(dirname($log_file), 0755, true);
    }
    
    $log_entry = "[$timestamp] [$type] $message | " . json_encode($data) . "\n";
    file_put_contents($log_file, $log_entry, FILE_APPEND);
}

function jsonResponse($data, $status = 200, $message = null) {
    header('Content-Type: application/json; charset=utf-8');
    http_response_code($status);
    
    echo json_encode([
        'success' => $status < 400,
        'data' => $data,
        'message' => $message,
        'timestamp' => date('Y-m-d H:i:s')
    ], JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
    exit;
}
