const express = require('express');
const mysql = require('mysql2');
const cors = require('cors');

const app = express();

// Configurar middlewares para permitir comunicação com o Flutter
app.use(cors());
app.use(express.json());

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: 'root', // O MAMP usa 'root' como password por defeito
  port: 3306, // O MAMP usa geralmente a porta 8889 (se der erro, apaga esta linha para usar a 3306)
  database: 'origami_db'
});

db.connect((err) => {
  if (err) {
    console.error('Erro ao ligar à base de dados:', err);
    return;
  }
  console.log('Ligado à base de dados MySQL (origami_db) com sucesso!');
});

// ==========================================
// ROTAS DA API ORIGAMI
// ==========================================

// 1. Criar User (Sign Up)
app.post('/api/registo', (req, res) => {
  const { email, password, nickname } = req.body;
  const query = 'INSERT INTO utilizadores (email, password, nickname) VALUES (?, ?, ?)';

  db.query(query, [email, password, nickname || 'Anónimo'], (err, results) => {
    if (err) {
      if (err.code === 'ER_DUP_ENTRY') {
        return res.status(409).json({ erro: 'Este email já está registado.' });
      }
      console.error('Erro no registo:', err);
      return res.status(500).json({ erro: 'Erro interno ao registar utilizador.' });
    }
    res.status(201).json({
      mensagem: 'Utilizador registado com sucesso!',
      id_utilizador: results.insertId
    });
  });
});

// 2. Logar User (Login)
app.post('/api/login', (req, res) => {
  const { email, password } = req.body;
  const query = 'SELECT * FROM utilizadores WHERE email = ? AND password = ?';

  db.query(query, [email, password], (err, results) => {
    if (err) {
      console.error('Erro no login:', err);
      return res.status(500).json({ erro: 'Erro interno no servidor.' });
    }

    if (results.length > 0) {
      res.status(200).json({
        mensagem: 'Login com sucesso!',
        utilizador: results[0]
      });
    } else {
      res.status(401).json({ erro: 'Email ou password incorretos.' });
    }
  });
});

// 3. Criar Barco (Lançar ao mar)
app.post('/api/barcos', (req, res) => {
  const { autor_id, texto, tag_emocao, cor, posicao_top, posicao_left } = req.body;
  const query = `
    INSERT INTO barcos (autor_id, texto, tag_emocao, cor, posicao_top, posicao_left) 
    VALUES (?, ?, ?, ?, ?, ?)
  `;

  db.query(query, [autor_id, texto, tag_emocao, cor, posicao_top, posicao_left], (err, results) => {
    if (err) {
      console.error('Erro ao lançar barco:', err);
      return res.status(500).json({ erro: 'Erro ao guardar o teu barco.' });
    }
    res.status(201).json({
      mensagem: 'O teu barco foi lançado ao mar!',
      id_barco: results.insertId
    });
  });
});

// 4. Ler todos os Barcos (Oceano Global)
app.get('/api/barcos', (req, res) => {
  const query = `
    SELECT b.*, u.nickname 
    FROM barcos b 
    JOIN utilizadores u ON b.autor_id = u.id_utilizador
  `;

  db.query(query, (err, results) => {
    if (err) {
      console.error('Erro ao buscar barcos:', err);
      return res.status(500).json({ erro: 'Erro ao carregar o oceano.' });
    }
    res.status(200).json(results);
  });
});

// 5. Guardar Barco no Porto Seguro (Favoritos/Guardados)
app.post('/api/barcos/guardar', (req, res) => {
  const { utilizador_id, barco_id } = req.body;
  const query = `
    INSERT INTO porto_seguro (utilizador_id, barco_id, arquivado)
    VALUES (?, ?, FALSE)
    ON DUPLICATE KEY UPDATE arquivado = FALSE, data_recolha = CURRENT_TIMESTAMP
  `;

  db.query(query, [utilizador_id, barco_id], (err) => {
    if (err) {
      console.error('Erro ao guardar barco:', err);
      return res.status(500).json({ erro: 'Erro ao guardar barco no Porto Seguro.' });
    }
    res.status(200).json({ mensagem: 'Barco guardado com sucesso!' });
  });
});

// 6. Arquivar Barco (Move para Arquivados e remove dos Guardados)
app.put('/api/barcos/arquivar', (req, res) => {
  const { utilizador_id, barco_id } = req.body;
  const query = `
    INSERT INTO porto_seguro (utilizador_id, barco_id, arquivado)
    VALUES (?, ?, TRUE)
    ON DUPLICATE KEY UPDATE arquivado = TRUE
  `;

  db.query(query, [utilizador_id, barco_id], (err) => {
    if (err) {
      console.error('Erro ao arquivar barco:', err);
      return res.status(500).json({ erro: 'Erro ao arquivar barco.' });
    }
    res.status(200).json({ mensagem: 'Barco movido para os Arquivados!' });
  });
});

// Obter todos os barcos criados por um utilizador específico (por user_id)
app.get('/api/barcos/utilizador/:utilizador_id', (req, res) => {
  const { utilizador_id } = req.params;
  const query = `
    SELECT b.*, u.nickname 
    FROM barcos b 
    JOIN utilizadores u ON b.autor_id = u.id_utilizador
    WHERE b.autor_id = ?
    ORDER BY b.data_lancamento DESC
  `;

  db.query(query, [utilizador_id], (err, results) => {
    if (err) {
      console.error('Erro ao obter barcos do utilizador:', err);
      return res.status(500).json({ erro: 'Erro interno ao procurar os barcos do utilizador.' });
    }

    res.status(200).json(results);
  });
});

// 7. Obter detalhes de 1 Barco específico (por ID)
app.get('/api/barcos/:id', (req, res) => {
  const { id } = req.params;
  const query = `
    SELECT b.*, u.nickname 
    FROM barcos b 
    JOIN utilizadores u ON b.autor_id = u.id_utilizador
    WHERE b.id_barco = ?
  `;

  db.query(query, [id], (err, results) => {
    if (err) {
      console.error('Erro ao obter barco:', err);
      return res.status(500).json({ erro: 'Erro interno ao procurar o barco.' });
    }

    if (results.length === 0) {
      return res.status(404).json({ erro: 'Barco não encontrado.' });
    }

    res.status(200).json(results[0]);
  });
});

// 8. Obter os barcos do Porto Seguro de um utilizador (Guardados, Meus Barcos e Arquivados)
app.get('/api/porto-seguro/:utilizador_id', (req, res) => {
  const { utilizador_id } = req.params;

  const queryGuardados = `
    SELECT b.*, u.nickname, ps.data_recolha
    FROM porto_seguro ps
    JOIN barcos b ON ps.barco_id = b.id_barco
    JOIN utilizadores u ON b.autor_id = u.id_utilizador
    WHERE ps.utilizador_id = ? AND ps.arquivado = FALSE
  `;

  const queryMeusBarcos = `
    SELECT b.*
    FROM barcos b
    LEFT JOIN porto_seguro ps ON b.id_barco = ps.barco_id AND ps.utilizador_id = ?
    WHERE b.autor_id = ? AND (ps.arquivado IS NULL OR ps.arquivado = FALSE)
  `;

  const queryArquivados = `
    SELECT b.*, u.nickname, ps.data_recolha
    FROM porto_seguro ps
    JOIN barcos b ON ps.barco_id = b.id_barco
    JOIN utilizadores u ON b.autor_id = u.id_utilizador
    WHERE ps.utilizador_id = ? AND ps.arquivado = TRUE
  `;

  db.query(queryGuardados, [utilizador_id], (err, guardados) => {
    if (err) return res.status(500).json({ erro: 'Erro ao obter barcos guardados.' });

    db.query(queryMeusBarcos, [utilizador_id, utilizador_id], (err, meusBarcos) => {
      if (err) return res.status(500).json({ erro: 'Erro ao obter os teus barcos.' });

      db.query(queryArquivados, [utilizador_id], (err, arquivados) => {
        if (err) return res.status(500).json({ erro: 'Erro ao obter barcos arquivados.' });

        res.status(200).json({
          guardados,
          meus_barcos: meusBarcos,
          arquivados
        });
      });
    });
  });
});

// ==========================================
// INICIAR SERVIDOR
// ==========================================
const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Servidor Origami a correr perfeitamente na porta ${PORT}`);
});