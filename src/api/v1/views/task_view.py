from rest_framework import viewsets

from api.v1.serializers import TaskSerializer
from common.models import Task


class TaskView(viewsets.ModelViewSet):
    queryset = Task.objects.alive()
    serializer_class = TaskSerializer
