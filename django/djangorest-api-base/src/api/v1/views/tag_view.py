from rest_framework import viewsets

from api.v1.serializers import TagSerializer
from common.models import Tag


class TagView(viewsets.ModelViewSet):
    queryset = Tag.objects.all()
    serializer_class = TagSerializer
