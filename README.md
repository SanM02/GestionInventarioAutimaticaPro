# FrontFerre

Este proyecto es una aplicación Angular basada en el template SB Admin.

## Requisitos

- **Node.js** v18.x o superior (recomendado: [descargar Node.js LTS](https://nodejs.org/))
- **npm** v9.x o superior (incluido con Node.js)
- **Angular CLI** v19.2.9  
  Instala Angular CLI globalmente si no lo tienes:
  ```
  npm install -g @angular/cli@19.2.9
  ```

## Instalación

1. Clona el repositorio:
   ```
   git clone https://gitlab.com/capriblack/cabravietnamirachamsinpeladofrontend.git
   cd cabravietnamirachamsinpeladofrontend
   ```

2. Instala las dependencias:
   ```
   npm install
   ```

## Levantar el servidor de desarrollo

```
npm start
```
o
```
ng serve
```

Luego abre [http://localhost:4200/](http://localhost:4200/) en tu navegador.

## Estructura principal

- `src/app/` — Código fuente Angular (componentes, rutas, etc.)
- `src/assets/css/styles.css` — Estilos SB Admin personalizados
- `src/styles.scss` — Importa los estilos globales
- `src/app/app.routes.ts` — Configuración de rutas Angular

## Versiones principales usadas

- **Angular**: ^19.2.0
- **Angular CLI**: ^19.2.9
- **Bootstrap**: ^5.3.5
- **Zone.js**: ~0.15.0
- **Typescript**: ~5.7.2

Puedes ver todas las dependencias en [`package.json`](package.json).

## Notas

- Si tienes problemas con los estilos, asegúrate de que `src/assets/css/styles.css` exista y esté correctamente importado en `src/styles.scss`.
- Si el repositorio remoto tiene archivos (como un README), usa `git pull origin main --allow-unrelated-histories` antes de tu primer push.
- Para tablas interactivas o gráficos, se recomienda usar librerías Angular como Angular Material o ng2-charts.

---

¿Dudas o problemas?  
Abre un issue en el repositorio o contacta al responsable del proyecto.