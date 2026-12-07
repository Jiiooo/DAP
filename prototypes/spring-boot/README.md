# Spring Boot prototype

A web version of the console idea: a page showing the balance and a form that posts a donation amount to `/tambah_donasi`.

| File | Role |
|---|---|
| `DompetAmal.java` | Model (`com.example.dompetamal.model`) |
| `DompetAmalController.java` | Controller with `GET /` and `POST /tambah_donasi` |
| `dompet_amal.html` | Thymeleaf view |

## Notes

This is a **source snippet, not a runnable project**: there is no `pom.xml`/Gradle build or `Application` class. To try it, generate a project at <https://start.spring.io> (Spring Web + Thymeleaf), put the Java files in the matching packages and `dompet_amal.html` in `src/main/resources/templates/`.

The balance is passed through a hidden form field, so it is client-controlled and not persisted. Fine for a demo only.
