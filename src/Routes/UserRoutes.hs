{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE BlockArguments #-}
module Routes.UserRoutes where

import Web.Scotty
import Database.SQLite.Simple
import Control.Monad.IO.Class (liftIO)
import Network.HTTP.Types.Status (status404)
import Models.User

userRoutes :: Connection -> ScottyM ()
userRoutes conn = do
  -- GET /users
  get "/users" do
    users <- liftIO $ query_ conn "SELECT id, nome, tempoEstudo FROM users"
    json (users :: [User])

  -- GET /users/:id
  get "/users/:id" do
    idParam <- param "id" :: ActionM Int
    result <- liftIO $ query conn "SELECT id, nome, tempoEstudo FROM users WHERE id = ?" (Only idParam)
    
    if null (result :: [User]) then do
      status status404
      json ("User not found" :: String)
    else 
      json (head result)

  -- POST /users
  post "/users" do
    user <- jsonData :: ActionM User
    liftIO $ execute conn "INSERT INTO users (nome, tempoEstudo) VALUES (?, ?)" 
             (nome user, tempoEstudo user)
    rowId <- liftIO $ lastInsertRowId conn
    json ("User created with id " ++ show rowId)

  -- PUT /users/:id
  put "/users/:id" do
    idParam <- param "id" :: ActionM Int
    user <- jsonData :: ActionM User
    let updatedUser = user { userId = Just idParam }
    liftIO $ execute conn "UPDATE users SET nome = ?, tempoEstudo = ? WHERE id = ?"
             (nome updatedUser, tempoEstudo updatedUser, idParam)
    json ("User updated" :: String)

  -- DELETE /users/:id
  delete "/users/:id" do
    idParam <- param "id" :: ActionM Int
    liftIO $ execute conn "DELETE FROM users WHERE id = ?" (Only idParam)
    json ("User deleted" :: String)