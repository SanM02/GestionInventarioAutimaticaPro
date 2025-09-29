import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from './api.service';

@Component({
  selector: 'app-historial-facturas',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './historial-facturas.component.html',
  styleUrls: ['./historial-facturas.component.scss']
})
export class HistorialFacturasComponent {
  facturas: any[] = [];
  facturaSeleccionada: any = null;
  filtroCliente: string = '';
  filtroFecha: string = '';

  constructor(private api: ApiService) {
    this.cargarFacturas();
  }

  cargarFacturas() {
    this.api.getFacturas().subscribe((data: any) => {
      this.facturas = Array.isArray(data) ? data : (data.results || []);
    });
  }

  verDetalles(factura: any) {
    this.facturaSeleccionada = factura;
  }

  cerrarDetalles() {
    this.facturaSeleccionada = null;
  }

  get facturasFiltradas() {
    return this.facturas.filter(f => {
      const nombreCliente = f.nombre_cliente || f.cliente || '';
      return (!this.filtroCliente || nombreCliente.toLowerCase().includes(this.filtroCliente.toLowerCase())) &&
             (!this.filtroFecha || f.fecha.startsWith(this.filtroFecha));
    });
  }
}
