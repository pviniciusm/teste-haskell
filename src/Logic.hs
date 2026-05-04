{-# LANGUAGE DeriveGeneric #-}
module Logic where

import GHC.Generics (Generic)
import Data.Aeson (ToJSON)
import Data.Time (Day, getCurrentTime, utctDay, diffDays, parseTimeM, defaultTimeLocale)
import Data.List (sortBy)
import Models.Subject (Subject(..))
import Database.DB
import Models.Subject


-- Tenta transformar "2026-06-20" em dias a partir de "hoje"
calcularDias :: Day -> Maybe String -> Maybe Integer
calcularDias hoje (Just dataStr) = do
    dataProva <- parseTimeM True defaultTimeLocale "%Y-%m-%d" dataStr
    return (diffDays dataProva hoje)
calcularDias _ Nothing = Nothing

ordenarPorPrioridade :: Day -> [Subject] -> [Subject]
ordenarPorPrioridade hoje = sortBy $ \a b ->
    let diasA = calcularDias hoje (dataProva a)
        diasB = calcularDias hoje (dataProva b)
    in case (diasA, diasB) of
        -- Ambos têm prova: a menor data (menos dias) ganha
        (Just d1, Just d2) -> 
            if d1 /= d2 
            then compare d1 d2 
            else compare (cargaHoraria b) (cargaHoraria a) -- Maior carga primeiro

        -- Só 'a' tem data: 'a' ganha
        (Just _, Nothing) -> LT
        
        -- Só 'b' tem data: 'b' ganha
        (Nothing, Just _) -> GT

        -- Ninguém tem data: maior carga horária ganha
        (Nothing, Nothing) -> compare (cargaHoraria b) (cargaHoraria a)

-- Função que define o multiplicador baseado nos dias
calcularMultiplicador :: Maybe Integer -> Double
calcularMultiplicador (Just dias)
    | dias <= 3  = 4.0  -- Crítico! 4x mais tempo
    | dias <= 7  = 2.5  -- Urgente! 2.5x mais tempo
    | dias <= 14 = 1.5  -- Atenção! 1.5x mais tempo
    | otherwise  = 1.2  -- Prova longe
calcularMultiplicador Nothing = 1.0 -- Sem prova, peso normal

-- Gerar o cronograma considerando a urgência
gerarCronogramaProporcional :: Double -> Day -> [Subject] -> [(String, Double)]
gerarCronogramaProporcional horasSemanais hoje materias =
    let
        -- 1. Calcula o peso de cada matéria
        pesos = map (\m ->
            let dias = calcularDias hoje (dataProva m)
                mult = calcularMultiplicador dias
                pesoFinal = fromIntegral (cargaHoraria m) * mult
            in (disciplina m, pesoFinal)) materias

        -- 2. Soma os pesos
        totalPesos = sum $ map snd pesos

    -- 3. Evita divisão por zero
    in if totalPesos == 0
       then []
       else map
            (\(nome, p) ->
                (nome, (p / totalPesos) * horasSemanais))
            pesos

formatarTempo :: (String, Double) -> TempoFormatado
formatarTempo (nome, valor) =
    let
        horas = floor valor
        minutos = round ((valor - fromIntegral horas) * 60)
    in TempoFormatado nome horas minutos

gerarCronogramaFinal :: Double -> Day -> [Subject] -> [TempoFormatado]
gerarCronogramaFinal horasSemanais hoje materias =
    let 
        -- Primeiro calcula os decimais com a lógica que já fizemos
        listaDecimais = gerarCronogramaProporcional horasSemanais hoje materias
    in 
        -- Depois converte cada um para Horas/Minutos
        map formatarTempo listaDecimais