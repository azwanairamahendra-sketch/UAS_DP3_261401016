program 3hitungbunga;
 var 
 saldo,bunga : longint;
 nama : string;
 i,n : longint;
 for i := 1 to n do
  begin
    writeln;
    writeln('Data orang ke-', i);

    write('Masukkan nama: ');
    readln(Nama[i]);

    repeat
      write('Masukkan saldo (100-500): ');
      readln(saldo[i]);

      if (saldo[i] < 100) or (saldo[i] > 500) then
        writeln('saldo harus antara 100 sampai 500!');
    until (saldo[i] >= 100) and (saldo[i] <= 500);

    total := total + saldo[i];
  end. 
