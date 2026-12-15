from django.contrib.auth.models import AnonymousUser, Group
from rest_framework import permissions
from rest_framework.permissions import IsAuthenticated


class GroupPermission(permissions.BasePermission):
    def has_permission(self, request, view):
        if request.user is AnonymousUser:
            return True
        if request.user.is_superuser:
            return True

        if request.method in permissions.SAFE_METHODS:
            return True

        if request.user.groups.filter(name="onwer").exists():
            return True

        if request.user.groups.filter(name="onwer").exists():
            return True

        return False
