# P01 - Introducción a Dart

## Entorno de trabajo

El entorno de trabajo es macOS con VS Code y las extensiones de Flutter y Dart. Flutter 3.47.4 incluye Dart 3.13.3.

## Lección 1. Primera aplicación

El proyecto de consola se creó con `dart create cli` dentro de `dartpedia`. Al ejecutarlo desde `cli`, el programa inicial mostraba `Hello world: 42!`.

En `bin/cli.dart`, el saludo pasó a ser `Hello, Dart!` y se quitó el `import` de `calculate()`. La salida se comprobó ejecutando de nuevo el programa.

## Lección 2. Interacción por consola

### Tarea 1. Comandos de versión y ayuda

`main` lee el primer argumento para elegir el comando. `version` muestra la versión `0.0.1`, guardada en una constante. `help`, los comandos desconocidos y la ejecución sin argumentos muestran el mensaje de `printUsage()`.

### Tarea 2. Búsqueda de artículos

`search` une las palabras del título con `join(' ')`. Si no se pasa un título, el programa lo pide y lee una línea con `stdin.readLineSync()`. Probé la búsqueda simulada con `Dart Programming` como argumento y con `Flutter Framework` escrito por teclado.

## Lección 3. Código asíncrono

### Tarea 1. Dependencia HTTP

El paquete `http` se añadió a `pubspec.yaml` para poder hacer peticiones a la API de Wikipedia. `dart pub get` resuelve e instala las dependencias del proyecto.

### Tarea 2. Importación de `http`

El paquete se importa en `bin/cli.dart` con el alias `http`. El analizador marca el import como sin usar hasta que se añada la primera petición.

### Tarea 3. Petición a Wikipedia

`getWikipediaArticle()` construye la URL y espera la respuesta con `await http.get()`. Devuelve el JSON si recibe un `200`, o un mensaje con el código HTTP si falla la petición.

### Tarea 4. Integración de la búsqueda

`searchWikipedia()` espera la respuesta de Wikipedia y muestra el JSON en la consola. Si el título está vacío o solo tiene espacios, el programa avisa antes de hacer la petición.

### Tarea 5. Comando `wikipedia`

El comando `search` pasa a llamarse `wikipedia`. La ayuda muestra el nuevo nombre y `main` pasa a la búsqueda los argumentos que van después del comando.

### Tarea 6. Pruebas desde la terminal

- `dart run bin/cli.dart wikipedia "Dart_(programming_language)"` devolvió el JSON del artículo de Dart.
- `dart run bin/cli.dart wikipedia` pidió el título. Al introducir `Flutter_(software)`, devolvió el JSON del artículo de Flutter.

## Lección 4. Paquetes y bibliotecas

### Tarea 1. Creación de `command_runner`

Desde `dartpedia`, `dart create -t package command_runner` creó un paquete de biblioteca al lado de `cli`. Este paquete servirá para gestionar los argumentos de la terminal.

La instalación de dependencias dio un error de permisos en la caché de Dart. Se resolvió con una caché temporal. Después, `dart analyze` y la prueba de la plantilla pasaron.

### Tarea 2. Clase `CommandRunner`

El paquete exporta la clase `CommandRunner` desde `lib/command_runner.dart`. Por ahora, su método `run()` muestra los argumentos que recibe. Actualicé el ejemplo y eliminé la prueba de `Awesome`, que era de la plantilla.

### Tarea 3. Dependencia local

`cli` apunta a `../command_runner` en `pubspec.yaml`. También añadí `publish_to: none` porque la aplicación no se va a publicar en pub.dev. `dart pub get` resolvió la dependencia local y actualizó `pubspec.lock`.

### Tarea 4. Uso de `CommandRunner` en `cli`

`main()` importa `CommandRunner`, le pasa los argumentos y espera a que termine `run()`. En este punto del tutorial, el programa se limita a mostrar los argumentos recibidos.

### Tarea 5. Prueba de la aplicación

`dart run bin/cli.dart wikipedia Computer_programming` mostró `CommandRunner received arguments: [wikipedia, Computer_programming]`. Sin argumentos mostró una lista vacía. `dart analyze` y la prueba existente también pasaron.

## Lección 5. Clases y objetos

### Tarea 1. Tipos de opciones

`OptionType` distingue entre un indicador booleano (`flag`) y una opción que recibe un valor (`option`).

### Tarea 2. Clase `Option`

Cada opción tiene un nombre y un tipo. El texto de ayuda y la abreviatura son opcionales. El getter `usage` monta la línea de ayuda según los datos de la opción.

### Tarea 3. Clase `ArgResults`

`ArgResults` guarda el comando, su argumento y los valores de las opciones. `getOption()` permite buscar por nombre o abreviatura y devuelve la opción junto a su valor.

### Tarea 4. Exportación de los modelos

Añadí `arguments.dart` a las exportaciones de `command_runner.dart` para poder usar estos tipos desde `cli`.

### Tarea 5. Prueba desde `cli`

`dart run bin/cli.dart` mostró `Defined option: verbose` y `Usage: -v,--verbose: Display extra logging information.` El análisis de los dos paquetes y la prueba existente de `cli` pasaron.

## Lección 6. Herencia y clases abstractas

### Tarea 1. Clase `CliElement`

`CliElement` reúne las propiedades comunes de opciones y comandos. `Option` hereda de esta clase y define cómo se muestra su ayuda.

### Tarea 2. Clase `Command`

`Command` también hereda de `CliElement` y permite registrar opciones y flags. `ArgResults` pasa a guardar el objeto `Command` encontrado.

### Tarea 3. Actualización de `CommandRunner`

El runner registra los comandos por nombre y ejecuta el que coincida con el primer argumento.

### Tarea 4. Comando `help`

`HelpCommand` reúne la línea de uso general y la descripción de los comandos registrados. También actualicé el ejemplo del paquete para que muestre la ayuda.

### Tarea 5. Conexión con `cli`

`main()` registra `HelpCommand` y espera a que `CommandRunner` termine de procesar los argumentos.

### Tarea 6. Prueba en la terminal

`dart run bin/cli.dart help` mostró la línea de uso y la descripción de `help`. El análisis de los dos paquetes y la prueba existente de `cli` pasaron. El manejo de entradas vacías queda para la lección 7.

## Lección 7. Manejo de errores

### Tarea 1. Excepción de argumentos

`ArgumentException` amplía `FormatException` y puede guardar el comando y el argumento que provocaron el error.

### Tarea 2. Validación en `CommandRunner`

El runner comprueba el comando y sus opciones antes de ejecutarlo. Si detecta una entrada incorrecta, pasa la excepción a `onError` o la propaga si no hay callback.

### Tarea 3. Mensajes en la consola

La aplicación pasa `print` como callback para mostrar el mensaje cuando el runner captura una excepción.

### Tarea 4. Exportación de la excepción

`ArgumentException` se puede importar desde la biblioteca pública de `command_runner`.

### Tarea 5. Pruebas desde la terminal

`invalid_command` mostró el mensaje esperado. También comprobé opciones desconocidas, valores que faltan, varios argumentos y la ejecución sin argumentos. `help` siguió funcionando.

## Lección 8. Enumeraciones y extensiones

### Tarea 1. Colores de la consola

`ConsoleColor` guarda los valores RGB y genera los códigos ANSI para el texto y el fondo. `write()` permite mostrar el texto línea a línea con una pausa.

### Tarea 2. Extensión de `String`

`TextRenderUtils` añade colores para títulos, instrucciones y errores. También permite repartir el texto en líneas sin cortar las palabras.

### Tarea 3. Exportación de las utilidades

Exporté `console.dart` desde `command_runner.dart` para usar los colores y la extensión desde el ejemplo.

### Tarea 4. Ejemplo `echo`

`echo "hello world goodbye"` mostró las palabras en azul claro, amarillo y rojo. También comprobé que `-b` pone todo el texto en azul y que el comando avisa si falta el texto.

## Lección 9. Mejoras en la consola

### Tarea 1. Ayuda detallada

`help` monta la salida con `StringBuffer`. Con `--verbose` muestra el detalle de todos los comandos y con `--command` muestra el de uno solo.

### Tarea 2. Callback `onOutput`

`CommandRunner` puede entregar el resultado a un callback. Si no se configura, sigue usando `print`.

### Tarea 3. Salida de `cli`

Conecté `onOutput` con `write()` para que la aplicación muestre la ayuda línea a línea con una pausa.

### Tarea 4. Pruebas desde la terminal

Probé la ayuda básica, `help --verbose` y `help --command help`. Comprobé que se muestran las opciones y que pedir ayuda para un comando desconocido da un mensaje de error.

## Lección 10. Datos en JSON

### Tarea 1. Paquete `wikipedia`

Creé `wikipedia` junto a `cli` y `command_runner`. Eliminé el ejecutable de la plantilla porque el paquete se usará como biblioteca.

### Tarea 2. Workspace de Dart

El `pubspec.yaml` de `dartpedia` agrupa los tres paquetes. Cada uno usa `resolution: workspace` y las dependencias se resuelven con un único `pubspec.lock` en la raíz de `dartpedia`.

### Tarea 3. Clase `Summary`

`Summary.fromJson()` convierte el resumen de Wikipedia en un objeto con sus títulos, extractos y datos de idioma. La URL y la descripción pueden faltar.

### Tarea 4. Clase `TitlesSet`

`TitlesSet` reúne el título canónico, el normalizado y el que se muestra al usuario. El constructor comprueba que los tres vengan como texto.

### Tarea 5. Clase `Article`

`Article.listFromJson()` lee el título y el extracto de las páginas de la respuesta. `toJson()` permite volver a convertir esos datos a JSON.

### Tarea 6. Clase `SearchResults`

`SearchResults` guarda el término buscado y empareja cada título con su URL. Probé los cuatro modelos con JSON válido y con datos incompletos o de tipo incorrecto. El análisis del workspace y las pruebas existentes pasaron.

## Lección 11. Pruebas de deserialización

### Tarea 1. Dependencia de pruebas

`wikipedia` ya tenía `test` en `dev_dependencies`. Comprobé con `dart pub get` que el workspace resuelve la versión `1.33.0`.

### Tarea 2. Archivo de pruebas

Preparé `test/model_test.dart` con las importaciones de los modelos y las rutas a los datos de ejemplo.

### Tarea 3. Datos JSON

Guardé los tres ejemplos del tutorial en `test/test_data`: el resumen de Dart, el extracto de Cat y la respuesta de OpenSearch. Así las pruebas se pueden repetir sin consultar la API.

### Tarea 4. Pruebas de los modelos

Las pruebas comprueban el título canónico del resumen, el título y el extracto de Cat y que OpenSearch empareja correctamente los títulos con sus enlaces.

### Tarea 5. Ejecución de las pruebas

Desde `wikipedia`, `dart test` pasó las tres pruebas nuevas y la de la plantilla. `dart analyze` tampoco encontró problemas.

## Lección 12. Consultas a Wikipedia

### Tarea 1. Dependencia HTTP

Añadí `http` a las dependencias de `wikipedia`. El workspace ya tenía la versión `1.6.0` en el archivo de bloqueo.

### Tarea 2. Peticiones a la API

Implementé la búsqueda, los resúmenes por título y al azar, y la consulta del extracto de un artículo. Las peticiones comparten la lectura del JSON y lanzan `HttpException` si el servidor devuelve un estado distinto de `200`. Una consulta inicial recibió un `403`; las pruebas en directo funcionaron con un `User-Agent` que identifica el proyecto.

### Tarea 3. Exportación de la API

`wikipedia.dart` exporta las funciones y los modelos para que se puedan usar desde `cli`.

### Tarea 4. Pruebas

Eliminé la prueba de `calculate()` de la plantilla. `dart test` pasó las tres pruebas de modelos y comprobé las cuatro consultas contra Wikipedia. También probé con respuestas simuladas el tratamiento de un `404` y de un JSON con formato inesperado.

## Lección 13. Registro de eventos

### Tarea 1. Dependencias de `cli`

Añadí el paquete local `wikipedia` y la dependencia `logging`. El workspace resolvió `logging` en la versión `1.3.0`.

### Tarea 2. Registro en un archivo

`initFileLogger()` escribe los avisos y errores en un archivo por día dentro de `cli/logs`. Añadí esa carpeta a `.gitignore` porque se genera al ejecutar la aplicación.

### Tarea 3. Comando `search`

`search` muestra los títulos y sus enlaces. Con `--im-feeling-lucky` también muestra el resumen del primer resultado. Si falta el término, el comando muestra un aviso.

### Tarea 4. Comando `article`

`article` muestra hasta 500 palabras del extracto. Si no se indica un título, usa `cat`. Cuando no hay coincidencias, muestra un aviso.

### Tarea 5. Conexión con la aplicación

Exporté los comandos y el logger desde `cli.dart`. La aplicación registra `help`, `search` y `article` en `CommandRunner`. También retiré la prueba de la plantilla.

### Tarea 6. Pruebas desde la terminal

Probé la búsqueda normal y con resumen, la consulta del artículo de Dart y el artículo por defecto. Ejecuté `search` sin término y comprobé que el aviso aparecía en la consola y en el archivo de registro. El análisis del workspace y las tres pruebas de `wikipedia` pasaron.
