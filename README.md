# Proyecto de Pruebas Automatizadas con Karate

Este proyecto contiene un conjunto de pruebas automatizadas para la API [ServeRest](https://serverest.dev), desarrolladas utilizando el framework Karate. Las pruebas cubren varios endpoints, incluyendo la creación, obtención, actualización y eliminación de usuarios y productos.

## 1. Prerrequisitos

Antes de ejecutar las pruebas, asegúrate de tener instalado y configurado lo siguiente en tu sistema:

*   **Java 17:** El proyecto está configurado para usar Java 17.
*   **Apache Maven:** Se utiliza para la gestión de dependencias y la ejecución de las pruebas.
*   **Variables de Entorno:**
    *   `JAVA_HOME`: Debe apuntar al directorio de instalación de tu JDK 17.
    *   `M2_HOME`: Debe apuntar al directorio de instalación de Maven.
    *   Asegúrate de que las carpetas `bin` de Java y Maven estén incluidas en la variable `Path` de tu sistema operativo.

## 2. Ejecución de las Pruebas

Todas las pruebas se ejecutan desde la línea de comandos, ubicándote en la raíz del proyecto.

### Ejecutar todos los casos de prueba (Regresión)

Para ejecutar el conjunto completo de pruebas de regresión, utiliza el siguiente comando. Este comando apunta al runner `ServerRestRunner` y ejecuta todos los escenarios etiquetados con `@regresion` en el entorno de certificación (`cert`).

```bash
mvn clean test -Dtest=ServerRestRunner -Dkarate.options="--tags @regresion" -Dkarate.env=cert
```

### Ejecutar un caso de prueba específico

Si deseas ejecutar un único caso de prueba, puedes hacerlo especificando su etiqueta única. Por ejemplo, para ejecutar solo `@TEST-18`:

```bash
mvn clean test -Dtest=ServerRestRunner -Dkarate.options="--tags @TEST-18" -Dkarate.env=cert
```

### Ejecutar un grupo de escenarios

El proyecto utiliza múltiples etiquetas para agrupar escenarios. Puedes modificar el valor de `--tags` para ejecutar diferentes conjuntos de pruebas.

*   **Por endpoint:** Para ejecutar todas las pruebas relacionadas con la creación de usuarios (`@crearusuario`):
    ```bash
    mvn clean test -Dtest=ServerRestRunner -Dkarate.options="--tags @crearusuario" -Dkarate.env=cert
    ```

*   **Por tipo de escenario:** Para ejecutar solo los "happy paths" (`@happypath`):
    ```bash
    mvn clean test -Dtest=ServerRestRunner -Dkarate.options="--tags @happypath" -Dkarate.env=cert
    ```

Puedes combinar etiquetas para una ejecución más específica. Por ejemplo, para ejecutar los "happy paths" del endpoint de creación de usuarios:

```bash
# La coma actúa como un "Y" lógico
mvn clean test -Dtest=ServerRestRunner -Dkarate.options="--tags @crearusuario,@happypath" -Dkarate.env=cert
```

## 3. Reportes de Ejecución

Al finalizar la ejecución de las pruebas, Karate genera automáticamente un reporte detallado en formato HTML.

Puedes encontrar el reporte principal en la siguiente ruta relativa desde la raíz del proyecto:

`target/karate-reports/karate-summary.html`

Para visualizarlo, simplemente abre ese archivo en tu navegador web preferido. El reporte incluye:
*   Resumen de escenarios exitosos y fallidos.
*   Detalle paso a paso de cada prueba.
*   Logs de las peticiones y respuestas HTTP.