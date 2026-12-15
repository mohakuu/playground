"""
トランザクションデータモデル
"""
from django.contrib.auth.models import User
from django.db import models
from django.utils import timezone

from common.models.base import BaseModel


class Tag(BaseModel):
    name = models.CharField(max_length=50)

    class Meta:
        pass

    def __str__(self):
        return self.name


class Task(BaseModel):
    title = models.CharField(max_length=255)
    description = models.TextField(blank=True)
    priority = models.IntegerField(choices=[(1, "高"), (2, "中"), (3, "低")], default=3)
    deadline = models.DateTimeField(null=True, blank=True)
    assigned_to = models.ForeignKey(
        User, on_delete=models.CASCADE, null=True, blank=True
    )
    tags = models.ManyToManyField(Tag, blank=True)
    status = models.CharField(
        max_length=50,
        choices=[("未着手", "未着手"), ("進行中", "進行中"), ("完了", "完了")],
        default="未着手",
    )
    comments = models.TextField(blank=True)

    class Meta:
        pass

    def __str__(self):
        return self.title
