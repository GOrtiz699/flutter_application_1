# Defensa del proyecto: calculadora Flutter

## Widgets personalizados

| Widget | Tipo | Responsabilidad |
| --- | --- | --- |
| `MyApp` | StatelessWidget | Configura Material 3, el tema oscuro y la pantalla inicial. |
| `CalculatorScreen` | StatefulWidget | Coordina el estado de la calculadora y la lógica de las operaciones. |
| `Display` | StatelessWidget | Presenta la expresión en curso y el resultado actual. |
| `ButtonGrid` | StatelessWidget | Distribuye las teclas en una cuadrícula y comunica sus eventos. |
| `CalculatorButton` | StatelessWidget | Dibuja una tecla reutilizable y notifica cuando se pulsa. |

`_CalculatorScreenState` es el objeto de estado asociado a `CalculatorScreen`.
No es otro widget: es el lugar donde Flutter permite conservar los datos
mutables y solicitar una reconstrucción con `setState`.

## StatelessWidget y StatefulWidget

`StatelessWidget` describe una interfaz que depende de los valores recibidos y
no administra datos mutables propios. Si cambia un dato del padre, Flutter
puede reconstruirlo con los valores nuevos.

`StatefulWidget` se usa cuando una parte de la interfaz necesita conservar
datos que cambian durante la ejecución. El widget crea un objeto `State`, que
actualiza esos datos con `setState`; Flutter vuelve a ejecutar `build` para
reflejar el cambio.

## Por qué se eligió cada tipo

- **MyApp (Stateless):** el tema y la ruta inicial son configuración fija; no
  hace falta guardar estado en el widget raíz.
- **CalculatorScreen (Stateful):** sus entradas y operaciones cambian con cada
  pulsación. Mantiene el texto de entrada, la expresión visible, el resultado,
  el operador pendiente, el primer operando y si debe iniciarse una nueva
  entrada.
- **Display (Stateless):** solo muestra `expression` y `result`, recibidos
  desde la pantalla. La lógica no debe duplicarse en el componente visual.
- **ButtonGrid (Stateless):** las etiquetas y su distribución son fijas; para
  cada tecla reenvía el evento usando el callback recibido.
- **CalculatorButton (Stateless):** su etiqueta y estilo son parámetros, y al
  tocarla invoca el callback. No necesita guardar datos entre reconstrucciones.

## Justificación del layout

- **Scaffold** proporciona la estructura visual principal de la pantalla.
- **SafeArea** mantiene la calculadora alejada de las barras y zonas del sistema.
- **Stack** permite dibujar los brillos decorativos detrás de la tarjeta y
  centrar el contenido principal.
- **Column** organiza la cabecera, el display y el teclado verticalmente.
- **Expanded**, con flex 2 para el display y flex 5 para el teclado, reparte el
  espacio disponible proporcionalmente sin fijar alturas.
- **ButtonGrid** construye cinco filas con `Row` y `Expanded`. Cada fila reparte
  sus teclas por igual; en la última, el cero usa flex 2 para ocupar dos
  columnas y dejar el igual al final. Las filas flexibles llenan el área del
  teclado sin dejar espacio vacío debajo.
- La tarjeta y el display usan degradados, bordes y sombras suaves. Los botones
  tienen relieves, esquinas redondeadas, respuesta háptica y colores distintos
  para números, operadores y resultado.

Esta composición es adaptable porque se basa en el espacio disponible, no en
medidas fijas; funciona en distintas dimensiones y puede desplazarse en
pantallas pequeñas.

## Preguntas posibles del docente

**¿Por qué solo `CalculatorScreen` es StatefulWidget?**  
Porque es el único componente que necesita conservar valores que cambian. Los
demás reciben valores y callbacks y se limitan a presentarlos.

**¿Qué hace `setState`?**  
Indica a Flutter que el estado cambió y que debe volver a construir la parte de
la interfaz dependiente de esos valores.

**¿Cómo evita la calculadora dos operadores seguidos?**  
Si ya hay un operador pendiente y todavía no se ha escrito el segundo
operando, pulsar otro operador reemplaza al anterior.

**¿Cómo evita más de un punto decimal en un número?**  
Antes de añadir el punto, comprueba si la entrada actual ya contiene uno.

**¿Qué ocurre al dividir entre cero?**  
La operación se rechaza y el display muestra `Error`; el estado de la operación
pendiente se limpia para que se pueda comenzar otra.

**¿Por qué se construyen filas con `Row` y `Expanded`?**  
Las filas reparten el teclado en cinco alturas iguales. En la última fila,
`Expanded(flex: 2)` hace que el cero ocupe dos columnas sin cambiar la
distribución de las demás teclas.

**¿Cómo se adapta el diseño a distintas pantallas?**  
`Expanded` reparte el espacio disponible entre display y teclado, y entre filas
del teclado. El resultado se escala con `FittedBox` para evitar desbordes.
