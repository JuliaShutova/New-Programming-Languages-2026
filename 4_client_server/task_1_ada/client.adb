with Ada.Text_IO;    use Ada.Text_IO;
with GNAT.Sockets;   use GNAT.Sockets;

procedure Client is
   Sock    : Socket_Type;
   Address : Sock_Addr_Type;
   Channel : Stream_Access;
   DNA     : constant String := "ATGGCTAGTA";
begin
   Initialize;
   Create_Socket (Sock);
   Address.Addr := Inet_Addr ("127.0.0.1");
   Address.Port := 8081;
   Connect_Socket (Sock, Address);

   Channel := Stream (Sock);
   String'Output (Channel, DNA);
   Put_Line ("Отправлена ДНК: " & DNA);

   declare
      RNA : constant String := String'Input (Channel);
   begin
      Put_Line ("Ответ сервера (РНК): " & RNA);
   end;

   Close_Socket (Sock);
   Finalize;
end Client;
