from rest_framework.decorators import api_view, action
from rest_framework.response import Response
from rest_framework import status
from .models import Producto
from django.db import models
from .serializers import ProductoSerializer

# Endpoint para productos con stock bajo
from rest_framework.decorators import permission_classes
from rest_framework.permissions import IsAuthenticated

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def productos_stock_bajo(request):
    productos = Producto.objects.filter(stock_disponible__lte=models.F('stock_minimo'))
    serializer = ProductoSerializer(productos, many=True)
    return Response(serializer.data)
from django.shortcuts import render

from rest_framework.decorators import api_view
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from rest_framework.views import APIView
from rest_framework.viewsets import ModelViewSet
from django_filters.rest_framework import DjangoFilterBackend
from rest_framework.filters import SearchFilter, OrderingFilter
from .models import Categoria, Subcategoria, Producto, Movimiento
from .serializers import CategoriaSerializer, SubcategoriaSerializer, ProductoSerializer, MovimientoSerializer
from .models import Factura, DetalleFactura
from .serializers import FacturaSerializer


class ProtectedView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request):
        return Response({"message": "¡Acceso autorizado!"})


from rest_framework.permissions import IsAuthenticated

class CategoriaViewSet(ModelViewSet):
    queryset = Categoria.objects.all()
    serializer_class = CategoriaSerializer
    permission_classes = [IsAuthenticated]


class SubcategoriaViewSet(ModelViewSet):
    queryset = Subcategoria.objects.all()
    serializer_class = SubcategoriaSerializer
    permission_classes = [IsAuthenticated]


class ProductoViewSet(ModelViewSet):
    queryset = Producto.objects.all()
    serializer_class = ProductoSerializer
    permission_classes = [IsAuthenticated]



class MovimientoViewSet(ModelViewSet):
    """
    API endpoint para movimientos de inventario.

    Filtros disponibles (como parámetros de la URL):
    - producto: ID del producto (ej: ?producto=1)
    - tipo: 'entrada', 'salida' (ej: ?tipo=entrada)
    - usuario: ID del usuario (ej: ?usuario=2)
    - fecha: filtra por fecha exacta (ej: ?fecha=2025-07-30)
    - fecha__gte, fecha__lte: filtra por rango de fechas (ej: ?fecha__gte=2025-07-01&fecha__lte=2025-07-30)
    - search: busca en la descripción (ej: ?search=ajuste)
    - ordering: ordena por fecha o cantidad (ej: ?ordering=-fecha)

    Ejemplo de uso:
    /api/movimientos/?producto=1&tipo=salida&usuario=2&fecha__gte=2025-07-01&fecha__lte=2025-07-30&search=venta&ordering=-fecha
    """
    queryset = Movimiento.objects.all()
    serializer_class = MovimientoSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, SearchFilter, OrderingFilter]
    filterset_fields = ['producto', 'tipo', 'usuario']
    search_fields = ['descripcion']
    ordering_fields = ['fecha', 'cantidad']

    def perform_create(self, serializer):
        serializer.save(usuario=self.request.user)


# ViewSet para facturación interna
class FacturaViewSet(ModelViewSet):
    queryset = Factura.objects.all().order_by('-fecha')
    serializer_class = FacturaSerializer
    permission_classes = [IsAuthenticated]

    @action(detail=True, methods=['get'])
    def datos_completos(self, request, pk=None):
        """
        Endpoint para obtener todos los datos de una factura 
        formateados para generar PDF en el frontend
        """
        try:
            factura = self.get_object()
            
            # Formatear los datos para el PDF
            datos_factura = {
                'numero_factura': factura.numero_factura,
                'fecha': factura.fecha.strftime('%d/%m/%Y'),
                'hora': factura.fecha.strftime('%H:%M:%S'),
                
                # Datos del cliente
                'cliente': {
                    'tipo_documento': factura.get_tipo_documento_display(),
                    'numero_documento': factura.numero_documento,
                    'nombre': factura.nombre_cliente,
                    'email': factura.email_cliente,
                    'telefono': factura.telefono_cliente,
                    'direccion': factura.direccion_cliente,
                },
                
                # Detalles de productos
                'detalles': [],
                
                # Totales
                'subtotal': float(factura.subtotal),
                'descuento_total': float(factura.descuento_total),
                'impuesto_total': float(factura.impuesto_total),
                'total': float(factura.total),
                'observaciones': factura.observaciones,
                
                # Datos del usuario que creó la factura
                'vendedor': {
                    'nombre': f"{factura.usuario.first_name} {factura.usuario.last_name}".strip() or factura.usuario.username,
                    'username': factura.usuario.username
                }
            }
            
            # Agregar detalles de productos
            for detalle in factura.detalles.all():
                datos_factura['detalles'].append({
                    'producto': detalle.producto.nombre,
                    'codigo': detalle.producto.codigo,
                    'descripcion': detalle.producto.descripcion,
                    'cantidad': int(detalle.cantidad),
                    'precio_unitario': float(detalle.precio_unitario),
                    'subtotal': float(detalle.subtotal),
                    'categoria': detalle.producto.categoria.nombre if detalle.producto.categoria else '',
                    'marca': detalle.producto.marca or ''
                })
            
            return Response(datos_factura)
            
        except Exception as e:
            return Response(
                {'error': f'Error al obtener datos de factura: {str(e)}'}, 
                status=status.HTTP_500_INTERNAL_SERVER_ERROR
            )
# ViewSets para módulo de recepción de mercaderías
from .models import Proveedor, OrdenCompra, RecepcionMercaderia
from .serializers import ProveedorSerializer, OrdenCompraSerializer, RecepcionMercaderiaSerializer

class ProveedorViewSet(ModelViewSet):
    """
    API endpoint para gestión de proveedores.
    
    Filtros disponibles:
    - activo: true/false (ej: ?activo=true)
    - search: busca en nombre, contacto, email (ej: ?search=ferreteria)
    """
    queryset = Proveedor.objects.all()
    serializer_class = ProveedorSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, SearchFilter, OrderingFilter]
    filterset_fields = ['activo']
    search_fields = ['nombre', 'contacto', 'email']
    ordering_fields = ['nombre', 'fecha_creacion']


class OrdenCompraViewSet(ModelViewSet):
    """
    API endpoint para órdenes de compra.
    
    Filtros disponibles:
    - proveedor: ID del proveedor (ej: ?proveedor=1)
    - estado: pendiente, parcial, completa, cancelada (ej: ?estado=pendiente)
    - fecha_orden: filtro por fecha (ej: ?fecha_orden__gte=2025-01-01)
    """
    queryset = OrdenCompra.objects.all().order_by('-fecha_orden')
    serializer_class = OrdenCompraSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, SearchFilter, OrderingFilter]
    filterset_fields = ['proveedor', 'estado']
    search_fields = ['numero_orden', 'observaciones']
    ordering_fields = ['fecha_orden', 'fecha_esperada', 'total_estimado']


class RecepcionMercaderiaViewSet(ModelViewSet):
    """
    API endpoint para recepción de mercaderías.
    
    Al crear una recepción, automáticamente:
    - Actualiza el stock de los productos recibidos
    - Crea movimientos de entrada en el inventario
    - Actualiza las cantidades recibidas en las órdenes de compra (si aplica)
    
    Filtros disponibles:
    - proveedor: ID del proveedor (ej: ?proveedor=1)
    - orden_compra: ID de la orden de compra (ej: ?orden_compra=1)
    - fecha_recepcion: filtro por fecha (ej: ?fecha_recepcion__gte=2025-01-01)
    """
    queryset = RecepcionMercaderia.objects.all().order_by('-fecha_recepcion')
    serializer_class = RecepcionMercaderiaSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, SearchFilter, OrderingFilter]
    filterset_fields = ['proveedor', 'orden_compra']
    search_fields = ['numero_recepcion', 'numero_remito', 'observaciones']
    ordering_fields = ['fecha_recepcion']


# ViewSet para gestionar relaciones producto-proveedor
from .models import ProductoProveedor
from .serializers import ProductoProveedorSerializer

class ProductoProveedorViewSet(ModelViewSet):
    """
    API endpoint para gestionar qué proveedores suministran cada producto.
    
    Permite:
    - Ver todos los proveedores de un producto específico
    - Asignar proveedores a productos
    - Establecer precios por proveedor
    - Marcar proveedor principal
    
    Filtros disponibles:
    - producto: ID del producto (ej: ?producto=1)
    - proveedor: ID del proveedor (ej: ?proveedor=1)
    - es_principal: true/false (ej: ?es_principal=true)
    - activo: true/false (ej: ?activo=true)
    """
    queryset = ProductoProveedor.objects.all()
    serializer_class = ProductoProveedorSerializer
    permission_classes = [IsAuthenticated]
    filter_backends = [DjangoFilterBackend, SearchFilter, OrderingFilter]
    filterset_fields = ['producto', 'proveedor', 'es_principal', 'activo']