import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.PrintWriter
import java.net.Socket

fun main() {
    val socket = Socket("127.0.0.1", 8084)
    val output = PrintWriter(socket.getOutputStream, true)
    val input = BufferedReader(InputStreamReader(socket.getInputStream))

    val gene = "TP53"
    println("Запрашиваем длину гена: $gene")
    output.println(gene)

    val length = input.readLine()
    println("Ответ сервера: $length п.н.")
    socket.close()
}
