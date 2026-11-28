void main() {
  const block = 1000000000000;
  var completed = 0;
  var add = 0; 
  var count = 1; 

  final stopwatch = Stopwatch()..start();
  for( count = 1 ; count <= 100000000; count++ ) { 
    add += count;
    if (add >= block) {
      add -= block;
      completed += block;
    }
  }
  stopwatch..stop();
  print('==========================');
  print('dart');
  print(completed + add);
  print(stopwatch.elapsedTicks / stopwatch.frequency);
}
