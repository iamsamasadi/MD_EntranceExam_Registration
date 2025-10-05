const express = require('express');
const mssql = require('mssql');
require('dotenv').config();
const cors = require('cors');

const app = express();
const port = 3000;

const databaseConfiguration = {
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  server: process.env.DB_SERVER,
  database: process.env.DB_NAME,
  options: {
    encrypt: false,
  },
};

app.use(cors());
app.use(express.json());

app.post('/signup', async (req, res) => {
  const { email, username, password } = req.body;
  try {
    const signupConnection = await mssql.connect(databaseConfiguration);

    const signupQuery = `
      INSERT INTO users (username, email, password)
      VALUES ('${username}', '${email}', '${password}')
    `;

    await signupConnection.query(signupQuery);
    await signupConnection.close();

    res
      .status(200)
      .json({ success: true, message: 'User signed up successfully.' });
  } catch (error) {
    console.error('Error during signup:', error.message);
    res.status(500).json({ success: false, message: 'Internal Server Error' });
  }
});

app.post('/login', async (req, res) => {
  const { username, password } = req.body;

  try {
    const loginConnection = await mssql.connect(databaseConfiguration);
    const loginQuery = `
      SELECT * FROM users
      WHERE username = '${username}' AND password = '${password}'
    `;
    const result = await loginConnection.query(loginQuery);
    await loginConnection.close();
    if (result.rowsAffected > 0) {
      res.status(200).json({ success: true, message: 'Login successful.' });
    } else {
      res
        .status(401)
        .json({ success: false, message: 'Invalid login credentials.' });
    }
  } catch (error) {
    console.error('Error during login:', error.message);
    res.status(500).json({ success: false, message: 'Internal Server Error' });
  }
});

app.post('/submit', async (req, res) => {
  const {
    nam,
    nam_khanevadegi,
    nam_pedar,
    code_meli,
    shomare_shenasname_id,
    mahal_sodor_shenasname_id,
    jensiat,
    tarikh_tavalod,
    code_karshenasi,
    code_emtehani,
    code_posti,
    shomare_hamrah,
    shomare_sabet,
    email,
  } = req.body;
  try {
    const submitConnection = await mssql.connect(databaseConfiguration);

    const query = `
      INSERT INTO sabt_nam_konkour (
        nam,
        nam_khanevadegi,
        nam_pedar,
        code_meli,
        shomare_shenasname_id,
        mahal_sodor_shenasname_id,
        jensiat,
        tarikh_tavalod,
        code_karshenasi,
        code_emtehani,
        code_posti,
        shomare_hamrah,
        shomare_sabet,
        email
      )
      VALUES (
        '${nam}',
        '${nam_khanevadegi}',
        '${nam_pedar}',
        '${code_meli}',
        '${shomare_shenasname_id}',
        '${mahal_sodor_shenasname_id}',
        '${jensiat}',
        '${tarikh_tavalod}',
        '${code_karshenasi}',
        '${code_emtehani}',
        '${code_posti}',
        '${shomare_hamrah}',
        '${shomare_sabet}',
        '${email}'
      )
    `;
    await submitConnection.query(query);
    await submitConnection.close();

    res
      .status(200)
      .json({ success: true, message: 'Form submitted successfully.' });
  } catch (error) {
    console.error('Error during form submission:', error.message);

    if (error.message.includes('Invalid mahal_sodor_shenasname_id')) {
      res.status(400).json({
        success: false,
        message: 'Invalid mahal_sodor_shenasname_id.',
      });
    } else if (error.message.includes('Invalid code_karshenasi')) {
      res
        .status(400)
        .json({ success: false, message: 'Invalid code_karshenasi.' });
    } else if (error.message.includes('Invalid code_emtehani')) {
      res
        .status(400)
        .json({ success: false, message: 'Invalid code_emtehani.' });
    } else if (
      error.message.includes(
        'code_karshenasi must be equal to code_reshte_emtehani(code_zir_reshte).'
      )
    ) {
      res.status(400).json({
        success: false,
        message: 'code_karshenasi must be equal to code_reshte_emtehani(code_zir_reshte).',
      });
    } else {
      res
        .status(500)
        .json({ success: false, message: 'Internal Server Error' });
    }
  }
});

app.listen(port, () => {
  console.log(`Server is running at http://localhost:${port}`);
});
