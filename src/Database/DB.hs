{-# LANGUAGE OverloadedStrings #-}
module Database.DB where

import Database.SQLite.Simple
import Models.Subject

initDB :: Connection -> IO ()
initDB conn = do

  execute_ conn
    "CREATE TABLE IF NOT EXISTS users (\
    \ id INTEGER PRIMARY KEY AUTOINCREMENT,\
    \ nome TEXT,\
    \ tempoEstudo INTEGER NOT NULL)"

  execute_ conn
    "CREATE TABLE IF NOT EXISTS subjects (\
    \ id INTEGER PRIMARY KEY AUTOINCREMENT,\
    \ user_id Maybe Int,\
    \ disciplina TEXT,\
    \ carga_horaria INTEGER,\
    \ data_prova TEXT,\
    \ FOREIGN KEY (user_id) REFERENCES users(id))"

listarDisciplinasDB :: IO [Subject]
listarDisciplinasDB = do
    conn <- open "users.db"
    -- Importante: A ordem das colunas no SELECT deve ser IDÊNTICA
    -- à ordem dos campos no seu FromRow do Subject.hs
    res <- query_ conn "SELECT subjectId, subjectUserId, disciplina, cargaHoraria, dataProva FROM subjects" :: IO [Subject]
    close conn
    return res