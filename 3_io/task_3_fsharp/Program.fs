open System
open System.IO
open System.Globalization

let lines = File.ReadAllLines("values.txt")

let values =
    lines
    |> Array.filter (fun s -> not (String.IsNullOrWhiteSpace(s)))
    |> Array.map (fun s -> Double.Parse(s.Trim(), CultureInfo.InvariantCulture))

let n = float values.Length
let mean = (Array.sum values) / n
let variance =
    values
    |> Array.averageBy (fun x -> (x - mean) ** 2.0)
let stdDev = sqrt variance

printfn "Количество значений: %.0f" n
printfn "Среднее арифметическое: %.4f" mean
printfn "Стандартное отклонение: %.4f" stdDev
