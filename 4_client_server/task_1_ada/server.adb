with Ada.Text_IO;    use Ada.Text_IO;
with GNAT.Sockets;   use GNAT.Sockets;

procedure Server is
   Server_Sock, Client_Sock : Socket_Type;
   Address                  : Sock_Addr_Type;
   Channel                  : Stream_Access;
begin
   Initialize;
   Create_Socket (Server_Sock);
   Set_Socket_Option (Server_Sock, Socket_Level, (Reuse_Address, True));
   Address.Addr := Inet_Addr ("127.0.0.1");
   Address.Port := 8081;
   Bind_Socket (Server_Sock, Address);
   Listen_Socket (Server_Sock);
   Put_Line ("Сервер транскрипции ДНК запущен на 127.0.0.1:8081...");

   Accept_Socket (Server_Sock, Client_Sock, Address);
   Channel := Stream (Client_Sock);

   declare
      DNA : String := String'Input (Channel);
   begin
      Put_Line ("Получена ДНК: " & DNA);
      for I in DNA'Range loop
         if DNA (I) = 'T' then
            DNA (I) := 'U';
         end if;
      end loop;
      String'Output (Channel, DNA);
      Put_Line ("Отправлена РНК: " & DNA);
   end;

   Close_Socket (Client_Sock);
   Close_Socket (Server_Sock);
   Finalize;
end Server;
