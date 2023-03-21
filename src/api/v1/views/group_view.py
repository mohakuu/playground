from django.contrib.auth.models import Group
from rest_framework import viewsets

from api.v1.permissions import GroupPermission
from api.v1.serializers import GroupSerializer


class GroupView(viewsets.ModelViewSet):
    queryset = Group.objects.all()
    serializer_class = GroupSerializer
    permission_classes = [GroupPermission]
