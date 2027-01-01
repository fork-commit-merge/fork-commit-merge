program AverageCalculator;

var
  number, total, count: Integer;
  average: Real;

begin
  total := 0;
  count := 0;

  WriteLn('Enter numbers one at a time. Enter a negative number to stop.');

  repeat
    ReadLn(number);
    if number >= 0 then
    begin
      total := total + number;
      count := count + 1;
    end;
  until number < 0;

  if count > 0 then
  begin
    average := total / count;
    WriteLn('Average: ', average:0:2);
  end
  else
    WriteLn('No positive numbers were entered.');
end.
