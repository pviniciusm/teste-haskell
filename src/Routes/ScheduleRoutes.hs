{-# LANGUAGE OverloadedStrings #-}
module Routes.ScheduleRoutes where

import Web.Scotty
import Database.SQLite.Simple
import Control.Monad.IO.Class (liftIO)
import Data.Time (utctDay, getCurrentTime) 
import Logic (gerarCronogramaFinal)
import Routes.SubjectRoutes
import Models.Subject 


scheduleRoutes :: Connection -> ScottyM ()
scheduleRoutes conn = do
    get "/schedule/:user_id" $ do
        
        -- 1. Captura os parâmetros
        userId <- param "user_id" :: ActionM Int

        -- Busca as horas via query string
        horasDisp <- param "horas" `rescue` (\_ -> return 20.0)

        -- Validação das horas
        if horasDisp <= 0
        then json ("Horas devem ser maiores que zero" :: String)

        else do
            -- 2. Data atual
            hoje <- liftIO $ utctDay <$> getCurrentTime

            -- 3. Busca matérias do usuário
            materias <- liftIO $ query conn
                "SELECT id, user_id, disciplina, carga_horaria, data_prova FROM subjects WHERE user_id = ?"
                (Only userId)

            -- 4. Verifica se existem matérias
            if null materias
            then json ("Nenhuma matéria cadastrada" :: String)

            else do
                -- 5. Gera cronograma
                let cronogramaFinal =
                        gerarCronogramaFinal horasDisp hoje materias

                -- 6. Retorna JSON
                json cronogramaFinal
                