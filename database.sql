-- ============================================
-- BANCO DE DADOS - AI Agents Autônomos
-- ============================================

CREATE DATABASE IF NOT EXISTS ai_agents CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ai_agents;

-- USUÁRIOS
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- AGENTES
CREATE TABLE agents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    role VARCHAR(100) NOT NULL,
    description TEXT,
    status ENUM('idle', 'working', 'error') DEFAULT 'idle',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- TAREFAS
CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    agent_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    type VARCHAR(50),
    status ENUM('pending', 'in_progress', 'completed', 'failed') DEFAULT 'pending',
    priority ENUM('low', 'medium', 'high') DEFAULT 'medium',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (agent_id) REFERENCES agents(id)
);

-- CONTEÚDO
CREATE TABLE content (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    agent_id INT,
    title VARCHAR(255),
    type VARCHAR(50),
    content_data LONGTEXT,
    is_published BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (agent_id) REFERENCES agents(id)
);

-- APROVAÇÕES
CREATE TABLE approvals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    task_id INT,
    content_preview TEXT,
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (task_id) REFERENCES tasks(id)
);

-- USUÁRIO DE TESTE
INSERT INTO users (email, name, password) VALUES 
('admin@test.com', 'Admin', '$2y$10$YYrineC8/ks8TCG5ymAkCOYt23aimKWbVxkYUwsvIWUyXvF0m7Gm');
