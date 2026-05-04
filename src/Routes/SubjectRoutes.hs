{-# LANGUAGE OverloadedStrings #-}
module Routes.SubjectRoutes where

import Web.Scotty
import Database.SQLite.Simple
import Control.Monad.IO.Class (liftIO)

import Models.Subject
import Logic

subjectRoutes :: Connection -> ScottyM ()
subjectRoutes conn = do

  get "/disciplinas/:user_id" $ do
    idDoUsuario <- param "user_id" :: ActionM Int
    subjects <- liftIO $
      query conn
        "SELECT id, user_id, disciplina, carga_horaria, data_prova FROM subjects WHERE user_id = ?"
        (Only idDoUsuario)
    json (subjects :: [Subject])

  post "/disciplinas" $ do
    subject <- jsonData :: ActionM Subject

    liftIO $ execute conn
      "INSERT INTO subjects (user_id, disciplina, carga_horaria, data_prova) VALUES (?, ?, ?, ?)"
      ( subjectUserId subject
      , disciplina subject
      , cargaHoraria subject
      , dataProva subject
      )

    json ("Subject created" :: String)

  put "/disciplinas/:id" $ do
    subjectId <- param "id"  :: ActionM Int
    subject <- jsonData :: ActionM Subject

    liftIO $ execute conn
        "UPDATE subjects SET user_id = ?, disciplina = ?, carga_horaria = ?, data_prova = ? WHERE id = ?"
        ( subjectUserId subject
        , disciplina subject
        , cargaHoraria subject
        , dataProva subject
        , subjectId
        )

    json ("Subject updated" :: String)
  
  delete "/disciplinas/:id" $ do
    subjectId <- param "id"  :: ActionM Int

    liftIO $ execute conn
        "DELETE FROM subjects WHERE id = ?"
        (Only subjectId)

    json ("Subject deleted" :: String)

    