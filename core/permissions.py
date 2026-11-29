from rest_framework import permissions

class EsAdminOSoloLectura(permissions.BasePermission):
    """
    Permite lectura (GET) a cualquier usuario autenticado.
    Permite escritura (POST, PUT, PATCH, DELETE) solo a Administradores.
    """
    def has_permission(self, request, view):
        if not request.user or not request.user.is_authenticated:
            return False

        # Si es solo lectura (GET, HEAD, OPTIONS), cualquier usuario logueado pasa
        if request.method in permissions.SAFE_METHODS:
            return True

        # Para crear, editar o eliminar, debe ser Administrador
        return (
            request.user.is_superuser
            or request.user.is_staff
            or request.user.groups.filter(name='Administrador').exists()
        )