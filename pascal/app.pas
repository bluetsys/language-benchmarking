program Hello;

uses
  SysUtils;

const
    BlockSize: Int64 = 1000000000000;

var
    add:int64;
    completed:int64;
    index:int64;
    st:QWord;
    ed:QWord;
    se:Double;
begin

    add := 0;
    completed := 0;
    st := GetTickCount64;

    for index := 1 to 100000000 do
    begin
        add := add + index;
        if add >= BlockSize then
        begin
            add := add - BlockSize;
            completed := completed + BlockSize;
        end;
    end;

    ed := GetTickCount64;
    se := (ed - st) / 1000.0;

    writeln ('==========================');
    writeln ('pascal');
    writeln (completed + add);
    writeln (FloatToStr(se));

end.
