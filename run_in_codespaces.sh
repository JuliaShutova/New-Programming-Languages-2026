#!/usr/bin/env bash
# Шпаргалка команд запуска всех 20 программ в GitHub Codespaces (Ubuntu Linux)
# Ничего скачивать на свой ноутбук не нужно — всё работает прямо в браузере.

echo "Запускайте нужную секцию по одной (скопируйте блок в терминал Codespaces):"
cat << 'EOF'
# 1.1 Rust:
cd 1_threads/task_1_rust && rustc main.rs && ./main

# 1.2 Elixir (sudo apt-get update && sudo apt-get install -y elixir):
cd 1_threads/task_2_elixir && elixir main.exs

# 1.3 Nim (sudo apt-get install -y nim):
cd 1_threads/task_3_nim && nim c -r --threads:on main.nim

# 1.4 Mojo (curl -s https://get.modular.com | sh && magic init ... или modular playground):
cd 1_threads/task_4_mojo && mojo run main.mojo

# 2.1 Haskell (sudo apt-get install -y ghc):
cd 2_algorithms/task_1_haskell && runghc main.hs

# 2.2 Scheme (sudo apt-get install -y guile-3.0):
cd 2_algorithms/task_2_scheme && guile main.scm

# 2.3 Zig (sudo snap install zig --classic или скачать бинарник в Codespaces):
cd 2_algorithms/task_3_zig && zig run main.zig

# 2.4 Julia (curl -fsSL https://install.julialang.org | sh -s -- -y):
cd 2_algorithms/task_4_julia && julia main.jl

# 3.1 Perl (уже установлен):
cd 3_io/task_1_perl && perl main.pl sample.fasta

# 3.2 Ruby (уже установлен или sudo apt-get install -y ruby):
cd 3_io/task_2_ruby && ruby main.rb

# 3.3 F# (sudo apt-get install -y dotnet-sdk-8.0):
cd 3_io/task_3_fsharp && dotnet fsi Program.fs

# 3.4 D (sudo apt-get install -y gdc):
cd 3_io/task_4_d && gdc main.d -o main && ./main

# 4.1 Ada (sudo apt-get install -y gnat):
cd 4_client_server/task_1_ada && gnatmake server.adb && gnatmake client.adb && ./server & sleep 1 && ./client

# 4.2 Lua (sudo apt-get install -y lua5.4 lua-socket):
cd 4_client_server/task_2_lua && lua5.4 server.lua & sleep 1 && lua5.4 client.lua

# 4.3 Scala (sudo apt-get install -y scala):
cd 4_client_server/task_3_scala && scalac Server.scala Client.scala && scala Server & sleep 2 && scala Client

# 4.4 Kotlin (sudo apt-get install -y kotlin):
cd 4_client_server/task_4_kotlin && kotlinc Server.kt -include-runtime -d server.jar && kotlinc Client.kt -include-runtime -d client.jar && java -jar server.jar & sleep 2 && java -jar client.jar

# 5.1 Groovy (sudo apt-get install -y groovy):
cd 5_convert/task_1_groovy && groovy main.groovy

# 5.2 Swift (или онлайн-компилятор swiftfiddle.com):
cd 5_convert/task_2_swift && swift main.swift

# 5.3 Objective-C (sudo apt-get install -y gobjc gnustep-devel):
cd 5_convert/task_3_objc && gcc main.m $(gnustep-config --objc-flags) -lgnustep-base -lobjc -o main && ./main

# 5.4 Odin (или онлайн-компилятор jdoodle.com/online-odin-compiler):
cd 5_convert/task_4_odin && odin run main.odin -file
EOF
