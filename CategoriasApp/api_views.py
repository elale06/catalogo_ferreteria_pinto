from rest_framework import viewsets
from .models import Precios, Volumen
from .permissions import IsSuperuserOnly
from .serializers import PreciosSerializer, VolumenSerializer

class VolumenViewSet(viewsets.ModelViewSet):
	queryset = Volumen.objects.select_related('precio').all()
	serializer_class = VolumenSerializer
	permission_classes = (IsSuperuserOnly,)

class PreciosViewSet(viewsets.ModelViewSet):
	queryset = Precios.objects.select_related('volumen').all()
	serializer_class = PreciosSerializer
	permission_classes = (IsSuperuserOnly,)
