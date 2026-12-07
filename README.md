# NOVA STORE
Hecho con **Flutter Web**. 
Consume la API publica https://dummyjson.com/products.

## Funcionalidades 
- Listado de los productos con imagen, nombre y precio.
- Busqueda por nombre.
- Detalle del producto seleccionado.
- Diseño adaptable a computadora y móvil 

## Decisiones de diseño
Interfaz ordenada y organizada donde lo principal son las imagenes de los productos, con fondo #F4F6F8 para las tarjetas blancas. 
El color primario #174B5B se usa en la barra del buscador y el acento #E8A23D se reserva para el precio y el foco del buscador. El texto usa #263238 sobre fondos claros para un buen contraste. 
La cuadricula se ajusta al ancho (2 columnas para el formato móvil, y mas en el escritorio) y el detalle pasa de dos columnas a una sola. 
La tipografia Plus Jakarta Sans y transición de la imagen al abrir el detalle


## Ejecutar
```bash
flutter pub get
flutter run -d chrome
```

## Compilar para publicar
```bash
flutter build web --release
```
El resultado queda en `build/web`.