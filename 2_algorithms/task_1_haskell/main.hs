levenshtein :: String -> String -> Int
levenshtein [] b = length b
levenshtein a [] = length a
levenshtein (x:xs) (y:ys)
  | x == y    = levenshtein xs ys
  | otherwise = 1 + minimum
      [ levenshtein xs (y:ys)
      , levenshtein (x:xs) ys
      , levenshtein xs ys
      ]

main :: IO ()
main = do
  let dna1 = "ACGTAC"
  let dna2 = "AGGTCC"
  putStrLn ("ДНК 1: " ++ dna1)
  putStrLn ("ДНК 2: " ++ dna2)
  putStrLn ("Расстояние Левенштейна: " ++ show (levenshtein dna1 dna2))
