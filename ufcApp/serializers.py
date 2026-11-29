from rest_framework import serializers
from .models import Peleador, Combate

# --- PELEADORES (Mantenedor 1) ---
class PeleadorAdminSerializer(serializers.ModelSerializer):
    class Meta:
        model = Peleador
        fields = '__all__'  # Incluye correo_privado, telefono_personal y salario_contrato

class PeleadorPublicSerializer(serializers.ModelSerializer):
    class Meta:
        model = Peleador
        exclude = ('correo_privado', 'telefono_personal', 'salario_contrato')


# --- COMBATES (Transacción del Negocio) ---
class CombateAdminSerializer(serializers.ModelSerializer):
    class Meta:
        model = Combate
        fields = '__all__'  # Incluye bolsa_total

    def validate(self, data):
        if data.get('esquina_roja') == data.get('esquina_azul'):
            raise serializers.ValidationError("Un peleador no puede enfrentarse a sí mismo.")
        return data

class CombatePublicSerializer(serializers.ModelSerializer):
    class Meta:
        model = Combate
        exclude = ('bolsa_total',)