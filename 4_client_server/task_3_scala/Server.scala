import java.net.ServerSocket
import java.io.{BufferedReader, InputStreamReader, PrintWriter}

object Server {
  def main(args: Array[String]): Unit = {
    val server = new ServerSocket(8083)
    println("Сервер детектора цвета запущен на порту 8083...")

    val socket = server.accept()
    val in = new BufferedReader(new InputStreamReader(socket.getInputStream))
    val out = new PrintWriter(socket.getOutputStream, true)

    val line = in.readLine()
    val parts = line.trim.split("\\s+").map(_.toInt)
    val (r, g, b) = (parts(0), parts(1), parts(2))

    val dominant =
      if (r >= g && r >= b) "Red"
      else if (g >= r && g >= b) "Green"
      else "Blue"

    println(s"Получено RGB($r, $g, $b) -> Доминирует: $dominant")
    out.println(dominant)

    socket.close()
    server.close()
  }
}
