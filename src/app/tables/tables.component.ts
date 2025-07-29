import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

interface Producto {
  nombre: string;
  categoria: string;
  ubicacion: string;
  cantidad: number;
  fechaIngreso: string;
  precio: number;
}

@Component({
  selector: 'app-tables',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './tables.component.html',
  styleUrls: ['./tables.component.scss']
})
export class TablesComponent {
  productos: Producto[] = [
    { nombre: 'Martillo', categoria: 'Herramienta', ubicacion: 'A1', cantidad: 10, fechaIngreso: '2025/07/01', precio: 120 },
    { nombre: 'Destornillador', categoria: 'Herramienta', ubicacion: 'A2', cantidad: 5, fechaIngreso: '2025/07/10', precio: 80 },
    { nombre: 'Clavos caja', categoria: 'Fijación', ubicacion: 'B1', cantidad: 100, fechaIngreso: '2025/06/20', precio: 30 },
    { nombre: 'Serrucho', categoria: 'Herramienta', ubicacion: 'A3', cantidad: 7, fechaIngreso: '2025/07/15', precio: 150 },
    { nombre: 'Tornillos', categoria: 'Fijación', ubicacion: 'B2', cantidad: 200, fechaIngreso: '2025/07/18', precio: 25 },
    { nombre: 'Taladro', categoria: 'Eléctrico', ubicacion: 'C1', cantidad: 3, fechaIngreso: '2025/07/20', precio: 900 },
    { nombre: 'Llave inglesa', categoria: 'Herramienta', ubicacion: 'A4', cantidad: 8, fechaIngreso: '2025/07/22', precio: 110 }
  ];

  // Estado para búsqueda, filtro y paginación
  search: string = '';
  filtroCategoria: string = '';
  page: number = 1;
  pageSize: number = 5;

  // Para animación de cantidad
  animando: Set<Producto> = new Set();

  get categorias(): string[] {
    return Array.from(new Set(this.productos.map(p => p.categoria)));
  }

  get productosFiltrados(): Producto[] {
    let filtrados = this.productos;
    if (this.search.trim()) {
      filtrados = filtrados.filter(p =>
        p.nombre.toLowerCase().includes(this.search.toLowerCase()) ||
        p.categoria.toLowerCase().includes(this.search.toLowerCase())
      );
    }
    if (this.filtroCategoria) {
      filtrados = filtrados.filter(p => p.categoria === this.filtroCategoria);
    }
    return filtrados;
  }

  get productosPagina(): Producto[] {
    const start = (this.page - 1) * this.pageSize;
    return this.productosFiltrados.slice(start, start + this.pageSize);
  }

  get totalPaginas(): number {
    return Math.ceil(this.productosFiltrados.length / this.pageSize);
  }

  setPagina(p: number) {
    this.page = p;
  }

  sumar(producto: Producto) {
    producto.cantidad++;
    this.animar(producto);
  }

  restar(producto: Producto) {
    if (producto.cantidad > 0) {
      producto.cantidad--;
      this.animar(producto);
    }
  }

  animar(producto: Producto) {
    this.animando.add(producto);
    setTimeout(() => this.animando.delete(producto), 400);
  }
}
