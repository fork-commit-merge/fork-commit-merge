with Ada.Text_IO; use Ada.Text_IO;
with Ada.Float_Text_IO; use Ada.Float_Text_IO;

procedure Number_Stats is
   Numbers : constant array (1 .. 6) of Integer := (3, 7, 2, 9, 5, 4);

   Min, Max, Sum : Integer;
   Avg : Float;
begin
   Min := Numbers (Numbers'First);
   Max := Numbers (Numbers'First);
   Sum := 0;

   for I in Numbers'Range loop
      Sum := Sum + Numbers (I);
      if Numbers (I) < Min then
         Min := Numbers (I);
      end if;
      if Numbers (I) > Max then
         Max := Numbers (I);
      end if;
   end loop;

   Avg := Float (Sum) / Float (Numbers'Length);

   Put_Line ("Sum:     " & Integer'Image (Sum));
   Put_Line ("Minimum: " & Integer'Image (Min));
   Put_Line ("Maximum: " & Integer'Image (Max));
   Put ("Average: ");
   Put (Avg, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
end Number_Stats;
