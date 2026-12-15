from django.db import models
from django.utils.timezone import now
from django.utils.translation import gettext_lazy as _

from .manager import BaseManager


class BaseModel(models.Model):
    created_at = models.DateTimeField(verbose_name=_("created date"), auto_now_add=True)
    updated_at = models.DateTimeField(verbose_name=_("updated date"), auto_now=True)
    deleted_at = models.DateTimeField(
        verbose_name=_("deleted date"),
        blank=True,
        null=True,
        default=None,
        editable=False,
    )

    class Meta:
        abstract = True

    objects = BaseManager()

    @classmethod
    def get_deleted_value(cls):
        return now()

    def delete(self, using=None, keep_parents=False, hard=False):
        if hard:
            return super().delete(using=using, keep_parents=keep_parents)
        self.deleted_at = self.get_deleted_value()
        return self.save()

    def revive(self, force_update=False, using=None):
        self.deleted_at = None
        return self.save()

    def is_dead(self):
        return self.deleted_at is not None

    def is_alive(self):
        return self.deleted_at is None
