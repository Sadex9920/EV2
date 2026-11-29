from django.db import models

# Tabla 1: Categorías de peso (Ej. Peso Ligero, Peso Welter)
class Categoria(models.Model):
    nombre = models.CharField(max_length=50, unique=True)

    def __str__(self):
        return self.nombre

# Tabla 2: Gimnasios o equipos de entrenamiento (Ej. AKA)
class Gimnasio(models.Model):
    nombre = models.CharField(max_length=100, unique=True)
    pais = models.CharField(max_length=50, blank=True, null=True)

    def __str__(self):
        return self.nombre

# Tabla 3: Luchadores (Entidad principal con relaciones Foráneas)
class Peleador(models.Model):
    nombre = models.CharField(max_length=100)
    apodo = models.CharField(max_length=100, blank=True, null=True)
    record = models.CharField(max_length=20) # Ejemplo: 22-0-0
    categoria = models.ForeignKey(Categoria, on_delete=models.CASCADE)
    gimnasio = models.ForeignKey(Gimnasio, on_delete=models.SET_NULL, null=True, blank=True)
    imagen_url = models.CharField(max_length=255, blank=True, null=True)

    # Datos sensibles (Solo visibles para Administrador en la API)
    correo_privado = models.EmailField(blank=True, null=True)
    telefono_personal = models.CharField(max_length=20, blank=True, null=True)
    salario_contrato = models.DecimalField(max_digits=12, decimal_places=2, blank=True, null=True, help_text="Dato financiero sensible")

    def __str__(self):
        return f"{self.nombre} ({self.record})"

# Tabla 4: Transacción Operacional - Programación de Combates (EV3 / EV4)
class Combate(models.Model):
    evento = models.CharField(max_length=100, help_text="Ej: UFC 310")
    fecha = models.DateField()
    categoria = models.ForeignKey(Categoria, on_delete=models.CASCADE)
    esquina_roja = models.ForeignKey(Peleador, on_delete=models.CASCADE, related_name='combates_roja')
    esquina_azul = models.ForeignKey(Peleador, on_delete=models.CASCADE, related_name='combates_azul')
    por_titulo = models.BooleanField(default=False)

    # Dato sensible de la transacción (Solo visible para Administrador)
    bolsa_total = models.DecimalField(max_digits=12, decimal_places=2, blank=True, null=True, help_text="Presupuesto confidencial del combate")

    def __str__(self):
        return f"{self.evento}: {self.esquina_roja.nombre} vs {self.esquina_azul.nombre}"