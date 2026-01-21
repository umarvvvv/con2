from rest_framework import permissions

class IsOwner(permissions.BasePermission):
    """
    Кастомный permission, чтобы разрешить редактирование объекта только его владельцу.
    """
    def has_object_permission(self, request, view, obj):
        return obj.owner == request.user
