from rest_framework import viewsets
from core.permissions import EsAdminOSoloLectura
from .models import Piloto
from .serializers import PilotoAdminSerializer, PilotoPublicSerializer

def es_administrador(user):
    return (
        user.is_authenticated
        and (
            user.is_superuser
            or user.is_staff
            or user.groups.filter(name='Administrador').exists()
        )
    )

class PilotoViewSet(viewsets.ModelViewSet):
    queryset = Piloto.objects.all()
    permission_classes = [EsAdminOSoloLectura]

    def get_serializer_class(self):
        if es_administrador(self.request.user):
            return PilotoAdminSerializer
        return PilotoPublicSerializer