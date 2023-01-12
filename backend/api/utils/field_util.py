from rest_framework import serializers


class BaseInfoField(serializers.RelatedField):
    def to_representation(self, value):
        return {'value': value.id, 'label': value.name}
