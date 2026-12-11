local socket = require("socket")
local client = assert(socket.connect("127.0.0.1", 8082))

local expr = "42 * 3"
print("Отправляем: " .. expr)
client:send(expr .. "\n")

local answer = client:receive("*l")
print("Ответ сервера: " .. tostring(answer))
client:close()
