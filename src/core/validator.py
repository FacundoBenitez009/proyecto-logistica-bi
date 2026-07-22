"""
Módulo de Validación Logística Anti-Duplicados.
Garantiza que un mismo producto dentro de una factura/pedido 
no pueda ser despachado más de una vez.
"""

from datetime import datetime
from typing import Dict, Any, Optional


class OrderValidator:
    def __init__(self, db_connection=None):
        self.db = db_connection

    def check_product_dispatch_status(
        self, pedido_id: str, producto_nombre: str
    ) -> Dict[str, Any]:
        """
        Consulta si un producto específico de un pedido ya fue enviado.
        """
        dispatch_record = self._query_dispatch_record(pedido_id, producto_nombre)

        if dispatch_record and dispatch_record.get("enviado"):
            fecha_formateada = dispatch_record["fecha_hora_envio"].strftime("%d/%m/%Y a las %H:%M hs")
            
            return {
                "valido": False,
                "codigo_error": "PRODUCTO_ALREADY_DISPATCHED",
                "mensaje": (
                    f"⚠️ Error de Carga: El producto '{producto_nombre}' del pedido {pedido_id} "
                    f"ya fue despachado previamente."
                ),
                "detalles_envio_previo": {
                    "fecha_hora": fecha_formateada,
                    "chofer": dispatch_record["chofer_nombre"],
                    "vehiculo": dispatch_record.get("vehiculo_id", "No especificado"),
                    "vendedor": dispatch_record.get("vendedor_nombre", "No especificado")
                }
            }

        return {
            "valido": True,
            "codigo_error": None,
            "mensaje": f"✅ Producto '{producto_nombre}' disponible para despacho en el pedido {pedido_id}.",
            "detalles_envio_previo": None
        }

    def _query_dispatch_record(self, pedido_id: str, producto_nombre: str) -> Optional[Dict[str, Any]]:
        # Simulación de prueba local
        if pedido_id == "PED-1024" and producto_nombre.lower() == "amasadora 20kg":
            return {
                "enviado": True,
                "fecha_hora_envio": datetime(2026, 7, 20, 14, 30),
                "chofer_nombre": "Juan Pérez",
                "vehiculo_id": "Camión 02 (Placa ABC-123)",
                "vendedor_nombre": "Carlos Gómez (Vendedor 1)"
            }
        return {"enviado": False}


if __name__ == "__main__":
    validator = OrderValidator()

    print("\n--- PRUEBA 1: Intentar cargar producto YA enviado ---")
    resultado_1 = validator.check_product_dispatch_status("PED-1024", "Amasadora 20kg")
    
    if not resultado_1["valido"]:
        print(resultado_1["mensaje"])
        detalles = resultado_1["detalles_envio_previo"]
        print(f"   🕒 Fecha/Hora: {detalles['fecha_hora']}")
        print(f"   🚚 Chofer asignado: {detalles['chofer']}")
    else:
        print(resultado_1["mensaje"])

    print("\n--- PRUEBA 2: Intentar cargar producto PENDIENTE ---")
    resultado_2 = validator.check_product_dispatch_status("PED-1024", "Bandejas Inox x20")
    print(resultado_2["mensaje"])
    