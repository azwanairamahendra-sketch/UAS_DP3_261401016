program Soal2;
const
  MAX = 50;
var
  data: array[1..MAX] of integer;
  n, pilih, i, cari: integer;
  total: integer;
  ketemu: boolean;
begin
  n := 0;
  repeat
    writeln;
    writeln('===== MENU =====');
    writeln('1. Tambah data');
    writeln('2. Tampilkan data');
    writeln('3. Cari data');
    writeln('4. Hitung rata-rata');
    writeln('5. Keluar');
    write('Pilih menu (1-5): ');
    readln(pilih);

    case pilih of
      1: begin
           if n < MAX then
           begin
             n := n + 1;
             write('Masukkan data: ');
             readln(data[n]);
             writeln('Data berhasil ditambahkan.');
           end
           else
             writeln('Data penuh!');
         end;
      2: begin
           if n = 0 then
             writeln('Data masih kosong.')
           else
             for i := 1 to n do
               writeln(i, '. ', data[i]);
         end;
      3: begin
           write('Data yang dicari: ');
           readln(cari);
           ketemu := false;
           for i := 1 to n do
             if data[i] = cari then
             begin
               writeln('Ditemukan di indeks ke-', i);
               ketemu := true;
             end;
           if not ketemu then writeln('Data tidak ditemukan.');
         end;
      4: begin
           if n = 0 then
             writeln('Data masih kosong.')
           else
           begin
             total := 0;
             for i := 1 to n do total := total + data[i];
             writeln('Rata-rata: ', total / n:0:2);
           end;
         end;
      5: writeln('Terima kasih, program selesai.');
    else
      writeln('Pilihan tidak valid!');
    end;
  until pilih = 5;
  readln;
end.