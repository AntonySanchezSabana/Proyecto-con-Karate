# <31><SANCHEZSABANALUISANTONY>EscuelaTestingFinal/

Automatización de pruebas para **Swagger Petstore v2** usando **Karate + JUnit 5**, enfocada en:
- Endpoints **/store**: inventory y orders
- Endpoints **/user**: CRUD de usuarios, bulk create, login/logout

## Tecnologías
- Java 17
- Maven
- Karate (karate-junit5)
- GitHub Actions (CI)

## Estructura
- `src/test/java/karate-config.js`: configuración global (baseUrl, headers, timeouts, modo CI)
- `src/test/java/store/*.feature`: pruebas de /store
- `src/test/java/user/*.feature`: pruebas de /user
- `src/test/java/runners/*.java`: runners de ejecución

## Configuración de variables (seguridad)
No se comitean secretos en el repositorio.
Configura variables de entorno:

### Local (Linux/macOS)
export PETSTORE_BASE_URL="https://petstore.swagger.io/v2"
export PETSTORE_API_KEY="special-key"

### Windows (PowerShell)
setx PETSTORE_BASE_URL "https://petstore.swagger.io/v2"
setx PETSTORE_API_KEY "special-key"

> Nota: aunque Petstore es una API demo, tratamos la API Key como **secreto**.

## Ejecución local

### Ejecutar todo
mvn clean test -Dkarate.env=local -Dtest=runners.PetstoreTest

### Ejecutar smoke (store)
mvn clean test -Dkarate.env=local -Dtest=runners.PetstoreTest -Dkarate.options="--tags @smoke and @store"

### Ejecutar smoke (user)
mvn clean test -Dkarate.env=local -Dtest=runners.PetstoreTest -Dkarate.options="--tags @smoke and @user"

### Ejecutar negativos
mvn clean test -Dkarate.env=local -Dtest=runners.PetstoreTest -Dkarate.options="--tags @negative"

## Reportes
Karate genera reportes HTML en:
- `target/karate-reports/karate-summary.html`

En CI, los reportes se publican como artifacts.
