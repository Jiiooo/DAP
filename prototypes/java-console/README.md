# Java console prototype

`Main` asks for a donation amount and prints the balance before and after. `DompetAmal` holds the balance. `App.java` is the unmodified VS Code "Hello, World" stub.

## Run

```bash
javac Main.java DompetAmal.java
java Main
```

## Known issue

`DompetAmal.getSaldo()` contains a typo in the original (`return saACldo;`), so the code **does not compile as committed**. Changing it to `return saldo;` fixes it. It was left untouched to preserve the original.
