from rest_framework import viewsets
from core.permissions import EsAdminOSoloLectura
from .models import Peleador, Combate
from .serializers import (
    PeleadorAdminSerializer,
    PeleadorPublicSerializer,
    CombateAdminSerializer,
    CombatePublicSerializer,
)

def es_administrador(user):
    return (
        user.is_authenticated
        and (
            user.is_superuser
            or user.is_staff
            or user.groups.filter(name='Administrador').exists()
        )
    )

class PeleadorViewSet(viewsets.ModelViewSet):
    queryset = Peleador.objects.all()
    permission_classes = [EsAdminOSoloLectura]

    def get_serializer_class(self):
        if es_administrador(self.request.user):
            return PeleadorAdminSerializer
        return PeleadorPublicSerializer


class CombateViewSet(viewsets.ModelViewSet):
    queryset = Combate.objects.all()
    permission_classes = [EsAdminOSoloLectura]

    def get_serializer_class(self):
        if es_administrador(self.request.user):
            return CombateAdminSerializer
        return CombatePublicSerializer