program Soal5;
var
  saldo : longint;
  riwayat : array[1..10] of longint;
  jml, pilih : integer;

procedure Catat(x : longint);
var
  i : integer;
begin
  if jml < 10 then
  begin
    jml := jml + 1;
    riwayat[jml] := x;
  end
  else
  begin
    for i := 1 to 9 do
      riwayat[i] := riwayat[i + 1];
    riwayat[10] := x;
  end;
end;

procedure BacaNominal(var x : longint);
begin
  repeat
    write('Nominal (10000-5000000): ');
    readln(x);
    if (x < 10000) or (x > 5000000) then
      writeln('  Nominal tidak valid!');
  until (x >= 10000) and (x <= 5000000);
end;

procedure CekSaldo;
begin
  writeln('Saldo Anda: Rp', saldo);
end;

procedure Setor;
var
  x : longint;
begin
  BacaNominal(x);
  saldo := saldo + x;
  Catat(x);
  writeln('Setor berhasil.');
  CekSaldo;
end;

procedure Tarik;
var
  x : longint;
begin
  BacaNominal(x);
  if x > saldo then
    writeln('Saldo tidak cukup!')
  else
  begin
    saldo := saldo - x;
    Catat(-x);
    writeln('saldo mencukupi');
    CekSaldo;
  end;
end;

procedure Riwayat;
var
  i : integer;
begin
  if jml = 0 then
    writeln('Belum ada transaksi.')
  else
  begin
    writeln('Riwayat transaksi (terlama ke terbaru):');
    for i := 1 to jml do
      if riwayat[i] > 0 then
        writeln(i:2, '. Setor  Rp', riwayat[i])
      else
        writeln(i:2, '. Tarik  Rp', -riwayat[i]);
  end;
end;

begin
  saldo := 5000000;
  jml := 0;
  repeat
    writeln;
    writeln('===== ATM SEDERHANA =====');
    writeln('1. Cek saldo');
    writeln('2. Setor');
    writeln('3. Tarik');
    writeln('4. Riwayat transaksi');
    writeln('0. Keluar');
    write('Pilih: ');
    readln(pilih);
    case pilih of
      1 : CekSaldo;
      2 : Setor;
      3 : Tarik;
      4 : Riwayat;
      0 : writeln('Terima kasih.');
    else
      writeln('Pilihan tidak valid!');
    end;
  until pilih = 0;
end.