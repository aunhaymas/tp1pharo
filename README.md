# TP1 — AlgoTek
Bienvenido al sistema AlgoTek. Esta es una aplicación donde los usuarios pueden administrar eventos y consultar el precio de sus entradas, además de poder reservarlas.
## Descripción

El sistema permite:

* Registrar eventos asociados a distintos tipo de artistas, nacionales o internacionales.
* Registrar distintas ubicaciones para cada evento (Vip, Platea, Campo).
* Calcular el costo de una entrada según el artista y la ubicación.
* Aplicar descuentos según el medio de pago.
* Consultar la entrada más barata disponible.
* Reservar entradas y controlar la disponibilidad de ubicaciones con capacidad limitada.
* Manejar situaciones inválidas, como falta de ubicaciones y medios de pago inválidos, entre otras.

## Modelo

Las principales abstracciones del modelo son:

* **AlgoTek**: punto de acceso al sistema y administrador de eventos.
* **Evento**: representa un evento, su artista y sus ubicaciones.
* **Artista**:

  * `ArtistaNacional`
  * `ArtistaInternacional`
* **Ubicacion**:

  * `Campo`
  * `PlateaPreferencial`
  * `VIP`
* **Medios de pago**:

  * `Efectivo`
  * `TarjetaPatagonia`

El modelo utiliza herencia, composición, redefinición de métodos y polimorfismo. Los medios de pago utilizan un protocolo común mediante el mensaje `aplicarDescuento:`.

## Testing

El desarrollo fue realizado utilizando **TDD**

## Tecnologías

* [Pharo](https://pharo.org/)
* SUnit
* MuTalk
* UML / PlantUML
