from rest_framework import serializers


class BaseNameField(serializers.RelatedField):
    def to_representation(self, value):
        return {'value': value.id, 'label': value.name}


class UserNameField(serializers.RelatedField):
    def to_representation(self, value):
        return {'value': value.id, 'label': value.name + "(" + value.username + ")"}


class IPNameField(serializers.RelatedField):
    def to_representation(self, value):
        return {'value': value.id, 'label': value.name + "(" + value.ip + ")"}
