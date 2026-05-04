{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DeriveAnyClass #-}

module Models.User where

import GHC.Generics (Generic)
import Database.SQLite.Simple
import Database.SQLite.Simple.FromRow
import Data.Aeson

data User = User
  { userId      :: Maybe Int
  , nome        :: String
  , tempoEstudo :: Int
  } deriving (Show, Generic, FromJSON, ToJSON)

instance FromRow User where
  fromRow = User <$> field <*> field <*> field

instance ToRow User where
  toRow (User _ nome_ tempo_) = toRow (nome_, tempo_)
