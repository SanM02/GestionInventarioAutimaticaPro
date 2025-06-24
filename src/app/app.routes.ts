import { Routes } from '@angular/router';
import { TablesComponent } from './tables/tables.component';

export const routes: Routes = [
  { path: 'tables', component: TablesComponent },
  // Otras rutas aquí si las tienes
  { path: '', redirectTo: '/tables', pathMatch: 'full' }, // Opcional: redirige la raíz a tables
];