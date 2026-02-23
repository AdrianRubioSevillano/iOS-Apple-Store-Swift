# Tienda Apple - App iOS

Este es mi primer proyecto importante de desarrollo móvil para iOS. Lo hice para entender cómo funcionan las aplicaciones de verdad por dentro. Elegí simular la tienda de Apple porque me permitía practicar el flujo clásico de cualquier e-commerce: ver un catálogo, entrar al detalle de un producto y añadirlo al carrito.

## Tecnologías aplicadas
* **Swift:** Lenguaje principal de la aplicación.
* **UIKit y Storyboards:** Aunque sé que SwiftUI es lo que más se lleva ahora, quise aprender las bases de iOS y cómo se conectan las pantallas de forma tradicional.
* **Arquitectura MVC:** Para no meter todo el código de golpe en los controladores, intenté separar bien los datos por un lado y el diseño por otro.

## Funcionalidades mas interesantes
Más allá de hacer pantallas bonitas, con esta app buscaba gestionar bien los datos mientras el usuario navega:

* **Que el carrito no se borre:** Me esforcé en crear un CartManager. Es decir, si metes un iPhone en el carrito y luego te vas a la sección de MacBooks, el iPhone sigue guardado en el carrito esperando. No es solo diseño estático, la app tiene memoria.
* **Navegación real:** Implementé la navegación completa con UINavigationController. Puedes ir de la tabla general a la vista detallada, meter cosas al carrito, ir a la pantalla de pago y volver atrás sin que la app se rompa.
