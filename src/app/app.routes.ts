import { Routes } from '@angular/router';
import { TablesComponent } from './tables/tables.component';
import { Tables2Component } from './tables2.component';
import { StaticNavigationComponent } from './static-navigation.component';
import { LightSidenavComponent } from './light-sidenav.component';
import { LoginComponent } from './login.component';
import { RegisterComponent } from './register.component';
import { ForgotPasswordComponent } from './forgot-password.component';
import { Error401Component } from './error401.component';
import { Error404Component } from './error404.component';
import { Error500Component } from './error500.component';
import { DashboardComponent } from './dashboard.component';

export const routes: Routes = [
  { path: '', component: DashboardComponent },
  { path: 'tables', component: TablesComponent },
  { path: 'tables2', component: Tables2Component },
  { path: 'static-navigation', component: StaticNavigationComponent },
  { path: 'light-sidenav', component: LightSidenavComponent },
  { path: 'login', component: LoginComponent },
  { path: 'register', component: RegisterComponent },
  { path: 'forgot-password', component: ForgotPasswordComponent },
  { path: '401', component: Error401Component },
  { path: '404', component: Error404Component },
  { path: '500', component: Error500Component },
  { path: '**', redirectTo: '/404' }
];