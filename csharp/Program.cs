using System.Diagnostics;
using System.Globalization;

const long block = 1_000_000_000_000;
long add = 0;
long completed = 0;
var stopwatch = Stopwatch.StartNew();

for (long index = 1; index <= 100000000; index++)
{
    add += index;
    if (add >= block)
    {
        add -= block;
        completed += block;
    }
}

stopwatch.Stop();

System.Console.WriteLine("==========================");
System.Console.WriteLine("C# - dotnet 11, C# 15");
System.Console.WriteLine(completed + add);
System.Console.WriteLine(stopwatch.Elapsed.TotalSeconds.ToString(CultureInfo.InvariantCulture));
