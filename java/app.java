class app {

  public static void main(String args[]) {

    final long block = 1_000_000_000_000L;
    long completed = 0;
    long add = 0;
    long st = System.nanoTime();

    for (int index = 1; index <= 100000000; index++) {
      add += index;
      if (add >= block) {
        add -= block;
        completed += block;
      }
    }

    long ed = System.nanoTime() - st;

    System.out.println("==========================");
    System.out.println("java - openjdk");
    System.out.println(completed + add);
    System.out.println(ed / 1_000_000_000.0);
  }
}
