from rest_framework import serializers
from .models import Categoria, Subcategoria, Producto, Movimiento, Factura, DetalleFactura
# Serializers para facturación
class DetalleFacturaSerializer(serializers.ModelSerializer):
    producto = serializers.PrimaryKeyRelatedField(queryset=Producto.objects.all())

    class Meta:
        model = DetalleFactura
        fields = ['producto', 'cantidad', 'precio_unitario', 'subtotal']


class FacturaSerializer(serializers.ModelSerializer):
    detalles = DetalleFacturaSerializer(many=True)
    usuario = serializers.HiddenField(default=serializers.CurrentUserDefault())
    
    def validate(self, data):
        """Validaciones personalizadas para RUC y Cédula"""
        tipo_documento = data.get('tipo_documento')
        numero_documento = data.get('numero_documento')
        
        if tipo_documento == 'ruc':
            if not numero_documento:
                raise serializers.ValidationError("El número de RUC es requerido")
            # Solo validar que tenga guión
            if '-' not in numero_documento:
                raise serializers.ValidationError("El RUC debe contener un guión (-)")
        
        elif tipo_documento == 'cedula':
            if not numero_documento:
                raise serializers.ValidationError("El número de cédula es requerido")
            # Sin validaciones de longitud o formato, solo que no esté vacío
        
        return data

    class Meta:
        model = Factura
        fields = ['id', 'numero_factura', 'fecha', 'tipo_documento', 'numero_documento', 
                 'nombre_cliente', 'email_cliente', 'telefono_cliente', 'direccion_cliente',
                 'subtotal', 'descuento_total', 'impuesto_total', 'total', 'usuario', 
                 'observaciones', 'detalles']
        read_only_fields = ['id', 'numero_factura', 'fecha', 'usuario', 'subtotal', 'impuesto_total', 'total']

    def create(self, validated_data):
        try:
            detalles_data = validated_data.pop('detalles')
            usuario = self.context['request'].user if 'request' in self.context else None
            
            # Eliminar campos calculados que no deben venir del frontend
            validated_data.pop('usuario', None)
            validated_data.pop('subtotal', None)
            validated_data.pop('total', None)
            validated_data.pop('impuesto_total', None)
            
            # Crear la factura inicialmente con totales en 0
            factura = Factura.objects.create(
                usuario=usuario, 
                total=0,  # Valor temporal, se calculará después
                **validated_data
            )
            
            from decimal import Decimal
            subtotal = Decimal('0')
            
            for detalle in detalles_data:
                from decimal import Decimal
                
                producto = detalle['producto']
                cantidad = detalle['cantidad']
                precio_unitario = detalle.get('precio_unitario', producto.precio_unitario)
                
                # Convertir todo a Decimal para evitar errores de tipos
                precio_unitario = Decimal(str(precio_unitario))
                cantidad_decimal = Decimal(str(cantidad))
                subtotal_detalle = cantidad_decimal * precio_unitario
                
                # Validar stock disponible
                if producto.stock_disponible < cantidad:
                    raise serializers.ValidationError(f"Stock insuficiente para {producto.nombre}")
                
                # Actualizar stock
                producto.stock_disponible -= cantidad
                producto.save()
                
                # Crear detalle de factura
                DetalleFactura.objects.create(
                    factura=factura, 
                    producto=producto, 
                    cantidad=cantidad, 
                    precio_unitario=precio_unitario, 
                    subtotal=subtotal_detalle
                )
                
                # Crear movimiento de salida
                from .models import Movimiento
                Movimiento.objects.create(
                    producto=producto,
                    tipo='salida',
                    cantidad=cantidad,
                    descripcion=f"Venta (Factura #{factura.numero_factura})",
                    usuario=usuario
                )
                
                subtotal += subtotal_detalle
            
            # Calcular totales usando Decimal
            from decimal import Decimal
            descuento_total = Decimal(str(validated_data.get('descuento_total', 0)))
            impuesto_total = (subtotal - descuento_total) * Decimal('0.12')  # IVA 12%
            total = subtotal - descuento_total + impuesto_total
            
            # Actualizar la factura con los totales calculados
            factura.subtotal = subtotal
            factura.impuesto_total = impuesto_total
            factura.total = total
            factura.save()
            
            return factura
            
        except Exception as e:
            # Si hay error, eliminar la factura creada para evitar datos inconsistentes
            if 'factura' in locals():
                try:
                    factura.delete()
                except:
                    pass
            raise serializers.ValidationError(f"Error al crear factura: {str(e)}")

class CategoriaSerializer(serializers.ModelSerializer):
    class Meta:
        model = Categoria
        fields = '__all__'

class SubcategoriaSerializer(serializers.ModelSerializer):
    categoria = serializers.StringRelatedField()
    class Meta:
        model = Subcategoria
        fields = '__all__'

class ProductoSerializer(serializers.ModelSerializer):
    categoria = serializers.StringRelatedField()
    subcategoria = serializers.StringRelatedField()
    proveedor_principal = serializers.StringRelatedField()
    
    class Meta:
        model = Producto
        fields = '__all__'

class MovimientoSerializer(serializers.ModelSerializer):
    producto = serializers.StringRelatedField()
    class Meta:
        model = Movimiento
        fields = '__all__'


# Serializers para el módulo de recepción de mercaderías
from .models import Proveedor, OrdenCompra, DetalleOrdenCompra, RecepcionMercaderia, DetalleRecepcion, ProductoProveedor

class ProveedorSerializer(serializers.ModelSerializer):
    productos_suministrados = serializers.StringRelatedField(many=True, read_only=True)
    
    class Meta:
        model = Proveedor
        fields = '__all__'


class ProductoProveedorSerializer(serializers.ModelSerializer):
    producto = serializers.StringRelatedField(read_only=True)
    proveedor = serializers.StringRelatedField(read_only=True)
    
    class Meta:
        model = ProductoProveedor
        fields = ['id', 'producto', 'proveedor', 'precio_compra', 'es_principal', 
                 'tiempo_entrega_dias', 'activo', 'fecha_creacion']


class DetalleOrdenCompraSerializer(serializers.ModelSerializer):
    producto = serializers.PrimaryKeyRelatedField(queryset=Producto.objects.all())
    cantidad_pendiente = serializers.ReadOnlyField()
    esta_completo = serializers.ReadOnlyField()

    class Meta:
        model = DetalleOrdenCompra
        fields = ['id', 'producto', 'cantidad_solicitada', 'cantidad_recibida', 
                 'precio_unitario', 'subtotal', 'cantidad_pendiente', 'esta_completo']


class OrdenCompraSerializer(serializers.ModelSerializer):
    detalles = DetalleOrdenCompraSerializer(many=True)
    proveedor = serializers.PrimaryKeyRelatedField(queryset=Proveedor.objects.all())
    usuario = serializers.HiddenField(default=serializers.CurrentUserDefault())

    class Meta:
        model = OrdenCompra
        fields = ['id', 'numero_orden', 'proveedor', 'fecha_orden', 'fecha_esperada', 
                 'estado', 'total_estimado', 'observaciones', 'usuario', 'detalles']
        read_only_fields = ['id', 'fecha_orden']

    def create(self, validated_data):
        detalles_data = validated_data.pop('detalles')
        usuario = self.context['request'].user if 'request' in self.context else None
        validated_data.pop('usuario', None)
        orden = OrdenCompra.objects.create(usuario=usuario, **validated_data)
        
        total = 0
        for detalle in detalles_data:
            producto = detalle['producto']
            cantidad = detalle['cantidad_solicitada']
            precio = detalle['precio_unitario']
            subtotal = cantidad * float(precio)
            DetalleOrdenCompra.objects.create(
                orden_compra=orden, 
                producto=producto, 
                cantidad_solicitada=cantidad,
                precio_unitario=precio,
                subtotal=subtotal
            )
            total += subtotal
        
        orden.total_estimado = total
        orden.save()
        return orden


class DetalleRecepcionSerializer(serializers.ModelSerializer):
    producto = serializers.PrimaryKeyRelatedField(queryset=Producto.objects.all())

    class Meta:
        model = DetalleRecepcion
        fields = ['id', 'producto', 'cantidad_recibida', 'precio_unitario', 'lote', 'fecha_vencimiento']


class RecepcionMercaderiaSerializer(serializers.ModelSerializer):
    detalles = DetalleRecepcionSerializer(many=True)
    proveedor = serializers.PrimaryKeyRelatedField(queryset=Proveedor.objects.all())
    usuario_recepcion = serializers.HiddenField(default=serializers.CurrentUserDefault())

    class Meta:
        model = RecepcionMercaderia
        fields = ['id', 'numero_recepcion', 'orden_compra', 'proveedor', 'fecha_recepcion', 
                 'numero_remito', 'observaciones', 'usuario_recepcion', 'detalles']
        read_only_fields = ['id', 'fecha_recepcion']

    def create(self, validated_data):
        detalles_data = validated_data.pop('detalles')
        usuario = self.context['request'].user if 'request' in self.context else None
        validated_data.pop('usuario_recepcion', None)
        recepcion = RecepcionMercaderia.objects.create(usuario_recepcion=usuario, **validated_data)
        
        for detalle in detalles_data:
            producto = detalle['producto']
            cantidad = detalle['cantidad_recibida']
            
            # Crear el detalle de recepción
            DetalleRecepcion.objects.create(recepcion=recepcion, **detalle)
            
            # Actualizar stock del producto
            producto.stock_disponible += cantidad
            producto.save()
            
            # Crear movimiento de entrada
            Movimiento.objects.create(
                producto=producto,
                tipo='entrada',
                cantidad=cantidad,
                descripcion=f"Recepción #{recepcion.numero_recepcion}",
                usuario=usuario
            )
            
            # Si hay orden de compra, actualizar cantidad recibida
            if recepcion.orden_compra:
                try:
                    detalle_orden = DetalleOrdenCompra.objects.get(
                        orden_compra=recepcion.orden_compra,
                        producto=producto
                    )
                    detalle_orden.cantidad_recibida += cantidad
                    detalle_orden.save()
                except DetalleOrdenCompra.DoesNotExist:
                    pass
        
        return recepcion