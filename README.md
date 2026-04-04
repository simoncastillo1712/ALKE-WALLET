# Billetera Digital - AlkeWallet

Aplicación web de **billetera digital** desarrollada con HTML, CSS y JavaScript, orientada a simular operaciones básicas de una e-wallet: inicio de sesión, visualización de saldo, depósito, transferencia y consulta de movimientos.

## Tabla de contenidos

- [Descripción general](#descripción-general)
- [Características funcionales](#características-funcionales)
- [Tecnologías utilizadas](#tecnologías-utilizadas)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Requisitos](#requisitos)
- [Ejecución del proyecto](#ejecución-del-proyecto)
- [Credenciales de acceso](#credenciales-de-acceso)
- [Guía de uso](#guía-de-uso)
- [Persistencia de datos](#persistencia-de-datos)
- [Especificaciones técnicas](#especificaciones-técnicas)
- [Limitaciones actuales](#limitaciones-actuales)
- [Mejoras recomendadas](#mejoras-recomendadas)
- [Archivos de apoyo](#archivos-de-apoyo)

---

## Descripción general

**AlkeWallet** permite al usuario autenticarse con credenciales de prueba y navegar por un flujo básico de operaciones financieras simuladas:

1. Iniciar sesión.
2. Ver saldo disponible.
3. Depositar dinero.
4. Transferir dinero a contactos.
5. Revisar historial de movimientos.

La aplicación está implementada como sitio estático multipágina.

---

## Características funcionales

### 1) Inicio de sesión (`index.html`)
- Formulario con email y contraseña.
- Validación de credenciales en frontend.
- Redirección al menú principal si el acceso es correcto.
- Mensaje de error si las credenciales no son válidas.

### 2) Menú principal (`menu.html`)
- Muestra saldo disponible.
- Navegación a:
  - Depósito
  - Transferencia
  - Últimos movimientos
- Incluye tarjetas informativas de contenido económico.

### 3) Depósito (`depositar.html`)
- Permite ingresar un monto numérico.
- Valida que el monto sea mayor a 0.
- Actualiza el saldo en memoria de la página y lo retorna al menú mediante parámetro URL.

### 4) Enviar dinero (`enviar_dinero.html`)
- Muestra saldo disponible.
- Selección de contactos predefinidos.
- Alta de nuevos contactos desde un formulario.
- Validación de monto y saldo suficiente.
- Confirmación de transferencia.
- Registro de transacción en `localStorage`.

### 5) Últimos movimientos (`transacciones.html`)
- Muestra saldo actual.
- Lista dinámica de transacciones desde `localStorage`.
- Formatea montos y fechas.
- Indica visualmente tipo de movimiento y última transacción.

---

## Tecnologías utilizadas

- **HTML5**
- **CSS3**
- **JavaScript (Vanilla)**
- **Bootstrap 4** vía CDN
- **localStorage** del navegador para persistencia de movimientos

---

## Estructura del proyecto

```text
Billetera Digital/
├── index.html
├── menu.html
├── depositar.html
├── enviar_dinero.html
├── transacciones.html
├── style.css
├── login.js
├── LEAME.txt
├── AlkeWallet.sql
├── Proyecto ABP N°5.pdf
├── Proyecto ABP N°5.docx
└── img/
    ├── fondo app.jpg
    ├── Indicadores1.jpg
    └── NoticiasEcon.png
```

---

## Requisitos

No requiere instalación de dependencias ni servidor backend para su ejecución básica.

Solo necesitas:
- Navegador web moderno (Chrome, Edge, Firefox, etc.).
- Acceso a internet para cargar Bootstrap desde CDN.

---

## Ejecución del proyecto

1. Clonar o descargar este repositorio.
2. Abrir la carpeta del proyecto.
3. Ejecutar el archivo `index.html` en el navegador (doble clic o “Open with Live Server” en VSCode).
4. Iniciar sesión con las credenciales de prueba.

---

## Credenciales de acceso

Credenciales definidas para pruebas:

- **Correo:** `admin@gmail.com`
- **Contraseña:** `1234`

---

## Guía de uso

1. **Login**
   - Ingresa las credenciales de prueba en `index.html`.
2. **Menú principal**
   - Revisa el saldo inicial (`$0`) y selecciona una operación.
3. **Depositar**
   - Ingresa un monto válido y confirma.
   - Vuelve al menú para ver el saldo actualizado.
4. **Transferencia**
   - Selecciona un contacto (o agrega uno nuevo).
   - Ingresa monto.
   - Confirma envío.
5. **Últimos movimientos**
   - Visualiza transacciones registradas en el navegador.

---

## Persistencia de datos

La aplicación utiliza dos mecanismos principales:

1. **Saldo por parámetro en URL**  
   El saldo se pasa entre páginas como query param:
   - Ejemplo: `menu.html?saldo=5000`

2. **Transacciones en `localStorage`**  
   Las transferencias se guardan en la clave:
   - `transacciones`

> Nota: al limpiar datos del navegador, se pierde el historial guardado.

---

## Especificaciones técnicas

- Arquitectura: frontend estático multipágina.
- Lógica de negocio: JavaScript embebido en cada página.
- Navegación: redirecciones con `window.location.href`.
- Estado:
  - Saldo: propagado por URL.
  - Historial: persistido en `localStorage`.
- Diseño:
  - Layout responsive con Bootstrap 4.
  - Estilos personalizados centralizados en `style.css`.

---

## Limitaciones actuales

- No existe backend ni base de datos activa en la ejecución web.
- Autenticación de prueba expuesta en frontend.
- El saldo no se persiste de forma robusta (depende de URL).
- No hay cifrado, sesiones reales ni control de seguridad productiva.
- No hay validaciones avanzadas (RUT, formatos bancarios, sanitización completa).

---

## Mejoras recomendadas

- Implementar backend (por ejemplo Node.js, Python, Java o similar).
- Persistir usuarios, saldo y movimientos en base de datos real.
- Reemplazar autenticación estática por login seguro con tokens/sesiones.
- Registrar también depósitos en historial de transacciones.
- Agregar pruebas unitarias y de integración.
- Mejorar accesibilidad (ARIA, contraste, navegación por teclado).
- Centralizar lógica JS en módulos reutilizables.

---

## Archivos de apoyo

- `AlkeWallet.sql`: Script SQL de referencia del proyecto.
- `Proyecto ABP N°5.pdf` y `Proyecto ABP N°5.docx`: documentación académica complementaria.
- `LEAME.txt`: notas breves de uso y credenciales de prueba.
