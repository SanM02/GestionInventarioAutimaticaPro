import { Component, Renderer2, OnInit, Inject, PLATFORM_ID } from '@angular/core';
import { Router, RouterOutlet } from '@angular/router';
import { isPlatformBrowser } from '@angular/common';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [RouterOutlet],
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.scss']
})
export class AppComponent implements OnInit {
  title = 'Front_ferre';
  sidebarOpen = true;
  isBrowser: boolean;

  constructor(
    private router: Router,
    private renderer: Renderer2,
    @Inject(PLATFORM_ID) platformId: Object
  ) {
    this.isBrowser = isPlatformBrowser(platformId);
  }

  goToDashboard() {
    this.router.navigate(['/']);
  }

  goToTables() {
    this.router.navigate(['/tables']);
  }

  goToTables2() {
    this.router.navigate(['/tables2']);
  }

  toggleSidebar() {
    this.sidebarOpen = !this.sidebarOpen;
    if (this.isBrowser) {
      if (!this.sidebarOpen) {
        this.renderer.addClass(document.body, 'sb-sidenav-toggled');
      } else {
        this.renderer.removeClass(document.body, 'sb-sidenav-toggled');
      }
    }
  }

  ngOnInit() {
    // Asegura que la clase no quede pegada al recargar
    if (this.isBrowser) {
      this.renderer.removeClass(document.body, 'sb-sidenav-toggled');
    }
  }
}
