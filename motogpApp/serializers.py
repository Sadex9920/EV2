from rest_framework import serializers
from .models import Piloto

# --- PILOTOS (Mantenedor 2) ---
class PilotoAdminSerializer(serializers.ModelSerializer):
    class Meta:
        model = Piloto
        fields = '__all__'  # Incluye correo_privado, telefono_personal y salario_anual

class PilotoPublicSerializer(serializers.ModelSerializer):
    class Meta:
        model = Piloto
        exclude = ('correo_privado', 'telefono_personal', 'salario_anual')