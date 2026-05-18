# Student CRUD

Spring Boot + Servlet + JSP CRUD application from the beginner guide.

## Run

```bash
mvn spring-boot:run
```

In this workspace, Maven may need the explicit JDK path:

```bash
env JAVA_HOME=/usr/lib/jvm/java-25-amazon-corretto mvn -Dmaven.repo.local=.m2/repository spring-boot:run
```

Open:

- Student list: <http://localhost:8080/students/list>
- H2 console: <http://localhost:8080/h2-console>

Use this H2 JDBC URL:

```text
jdbc:h2:mem:studentdb
```
