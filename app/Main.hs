{-# LANGUAGE OverloadedStrings #-}
module Main where

import Web.Scotty
import Database.SQLite.Simple
import Network.Wai.Middleware.RequestLogger (logStdoutDev)

import Database.DB
import Routes.SubjectRoutes
import Routes.UserRoutes
import Logic
import Models.Subject (Subject(..), TempoFormatado(..))
import Routes.ScheduleRoutes


main :: IO ()
main = do

  conn <- open "users.db"
  initDB conn
  putStrLn "Servidor iniciando na porta 3000..."

  scotty 3000 $ do

    middleware logStdoutDev
    
    scheduleRoutes conn
    subjectRoutes conn
    userRoutes conn
