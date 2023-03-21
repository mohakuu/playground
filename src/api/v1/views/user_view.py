from rest_framework import viewsets
from django.contrib.auth.models import User

from api.v1.serializers import UserSerializer

from rest_framework.permissions import DjangoModelPermissionsOrAnonReadOnly


class UserView(viewsets.ModelViewSet):
    queryset = User.objects.all()
    serializer_class = UserSerializer
