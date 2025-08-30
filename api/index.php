<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE');
header('Access-Control-Allow-Headers: Content-Type');

// Handle different HTTP methods
$method = $_SERVER['REQUEST_METHOD'];

switch($method) {
    case 'GET':
        echo json_encode([
            'message' => 'Hello from PHP on Vercel!',
            'timestamp' => date('Y-m-d H:i:s'),
            'https' => isset($_SERVER['HTTPS']) ? 'Yes' : 'No'
        ]);
        break;
    
    case 'POST':
        $input = json_decode(file_get_contents('php://input'), true);
        echo json_encode([
            'received' => $input,
            'status' => 'success'
        ]);
        break;
    
    default:
        http_response_code(405);
        echo json_encode(['error' => 'Method not allowed']);
}
?>