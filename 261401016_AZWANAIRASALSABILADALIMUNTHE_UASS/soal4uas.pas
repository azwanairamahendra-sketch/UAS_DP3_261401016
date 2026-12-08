program azwa4;

const
  MAX = 30;
  type
  Tnasabah = record
    nama  : string[12];
    norek : string[30];
    saldoawal, setoran, saldo akhir : longint;
  end;
Tnasabah : array[1..MAX] of longint;
begin
 
