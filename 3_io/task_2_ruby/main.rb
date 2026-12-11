input_file = "colors.csv"
output_file = "inverted_colors.csv"

File.open(output_file, "w") do |out|
  File.foreach(input_file) do |line|
    next if line.strip.empty?
    r, g, b = line.strip.split(",").map(&:to_i)
    inv_r = 255 - r
    inv_g = 255 - g
    inv_b = 255 - b
    out.puts "#{inv_r},#{inv_g},#{inv_b}"
    puts "RGB(#{r},#{g},#{b}) -> RGB(#{inv_r},#{inv_g},#{inv_b})"
  end
end

puts "Готово! Результат сохранен в #{output_file}"
