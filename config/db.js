const mysql = require('mysql2/promise')//Acesso moto DB
require("dotenv"). config()//Acesso al archivo .env

//Pool de conexiones => 
  const pool = mysql.createPool({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password:process.env.DB_PASSWORD,
    database:process.env.DB_NAME,
    port:process.env.DB_PORT,
    waitForConnections: 10,
    queueLimit: 0,
    timezone: "-05:00"
  });
  
  //Inicializar la conexion a traves de una funcion anonima 
  (async () => {
    try{
      const conexion = await pool.getConnection();
      console.log(`conexion al server y Mysql correcto`);
      conexion.release()
    }catch(error){
      console.error(`error en la conexion con Mysql: ${error.message}`)
    }
  }) ();

  module.exports = pool;