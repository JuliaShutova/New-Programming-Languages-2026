local socket = require("socket")
local server = assert(socket.bind("127.0.0.1", 8082))
print("Математический сервер запущен на 127.0.0.1:8082...")

local client = server:accept()
local expr = client:receive("*l")
print("Получено выражение: " .. tostring(expr))

local a, op, b = string.match(expr or "", "^%s*(-?%d+%.?%d*)%s*([%+%-%*/])%s*(-?%d+%.?%d*)%s*$")
local result

if a and op and b then
    a, b = tonumber(a), tonumber(b)
    if op == "+" then result = a + b
    elseif op == "-" then result = a - b
    elseif op == "*" then result = a * b
    elseif op == "/" then
        result = (b ~= 0) and (a / b) or "Ошибка: деление на ноль"
    end
else
    result = "Ошибка формата выражения"
end

client:send(tostring(result) .. "\n")
client:close()
server:close()
