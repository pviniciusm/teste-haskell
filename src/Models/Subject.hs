{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DeriveAnyClass #-}

module Models.Subject where


import GHC.Generics (Generic)
import Database.SQLite.Simple
import Database.SQLite.Simple.FromRow
import Data.Aeson
import Data.Time (Day)

data Subject = Subject
  { subjectId     :: Maybe Int
  , subjectUserId :: Int
  , disciplina    :: String
  , cargaHoraria  :: Int
  , dataProva     :: Maybe String
  } deriving (Show, Generic)

instance FromJSON Subject
instance ToJSON Subject
instance FromRow Subject where
  fromRow = Subject <$> field <*> field <*> field <*> field <*> field

instance ToRow Subject where
  toRow (Subject _ uid disc carga prova) =
    toRow (uid, disc, carga, prova)


data TempoFormatado = TempoFormatado
    { materia  :: String
    , horas    :: Int
    , minutos  :: Int
    } deriving (Show, Generic, ToJSON)