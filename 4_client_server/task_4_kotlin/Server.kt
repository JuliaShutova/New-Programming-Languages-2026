import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.PrintWriter
import java.net.ServerSocket

fun main() {
    val geneLengths = mapOf(
        "BRCA1" to 81189,
        "TP53" to 19149,
        "INS" to 1431,
        "EGFR" to 188307,
        "HBB" to 1606
    )

    val server = ServerSocket(8084)
    println("Сервер справочника генов запущен на порту 8084...")

    val socket = server.accept()
    val input = BufferedReader(InputStreamReader(socket.getInputStream))
    val output = PrintWriter(socket.getOutputStream, true)

    val gene = input.readLine()?.trim()?.uppercase() ?: ""
    val answer = geneLengths[gene]?.toString() ?: "Ген не найден"

    println("Запрос: $gene -> Ответ: $answer")
    output.println(answer)

    socket.close()
    server.close()
}
