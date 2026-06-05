const mysql = require('mysql2/promise')//Acesso moto DB
require("dotenv"). config()//Acesso al archivo .env

//Pool de conexiones => 
  const pool = mysql.createpool({
    host: process.env.DB_HOST,
    User: process.env.DB_USER,
    Password:process.env.DB_PASSWORD,
    database:process.env.DB_NAME,
    port:process.env.DB_PORT,
    waitForConnections: 10,
    queueLimit: 0,
    timezone: "-05:00"
  });
  
  //Inicializar la conexion a traves de una funcion anonima 
  (() => {
    try{
      const conexion = await pool.getConnection();
      console.log(`conexion al server y Mysql correcto`);
      conexion.release()
    }catch(error){
      console.error(`rror en la conexion con Mysql: ${error.message}`)
    }
  }) ();

  module.exports = pool;