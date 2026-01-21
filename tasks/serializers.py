from rest_framework import serializers
from .models import Task

class TaskSerializer(serializers.ModelSerializer):
    short_title = serializers.SerializerMethodField()

    class Meta:
        model = Task
        fields = ['id', 'title', 'short_title', 'description', 'is_completed', 'owner', 'created_at']
        read_only_fields = ['id', 'owner', 'created_at']

    def get_short_title(self, obj):
        return obj.title[:10] + "..." if len(obj.title) > 10 else obj.title

    def validate_title(self, value):
        if not value.strip():
            raise serializers.ValidationError("Title cannot be empty")
        if len(value) < 3:
            raise serializers.ValidationError("Title must be at least 3 characters long")
        return value
