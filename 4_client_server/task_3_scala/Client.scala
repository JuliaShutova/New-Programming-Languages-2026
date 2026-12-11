import java.net.Socket
import java.io.{BufferedReader, InputStreamReader, PrintWriter}

object Client {
  def main(args: Array[String]): Unit = {
    val socket = new Socket("127.0.0.1", 8083)
    val out = new PrintWriter(socket.getOutputStream, true)
    val in = new BufferedReader(new InputStreamReader(socket.getInputStream))

    val rgb = "45 210 130"
    println(s"Отправляем RGB: $rgb")
    out.println(rgb)

    val response = in.readLine()
    println(s"Доминирующий цвет: $response")
    socket.close()
  }
}
