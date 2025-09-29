import { Component } from '@angular/core';

@Component({
  selector: 'app-tables2',
  standalone: true,
  template: `
    <h2>Tables 2</h2>
    <p>Otro DataTable de ejemplo:</p>
    <table class="table table-striped">
      <thead>
        <tr>
          <th>Producto</th>
          <th>Categoría</th>
          <th>Stock</th>
          <th>Precio</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>Taladro</td>
          <td>Herramientas</td>
          <td>15</td>
          <td>₲1200</td>
        </tr>
        <tr>
          <td>Pintura</td>
          <td>Ferretería</td>
          <td>30</td>
          <td>₲350</td>
        </tr>
        <tr>
          <td>Martillo</td>
          <td>Herramientas</td>
          <td>50</td>
          <td>₲400</td>
        </tr>
      </tbody>
    </table>
  `
})
export class Tables2Component {}
