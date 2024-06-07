from rest_framework import serializers
from django.core.exceptions import ObjectDoesNotExist


class WritableRelatedField(serializers.RelatedField):
    def get_queryset(self):
        return super().get_queryset()

    def to_internal_value(self, data):
        try:
            data = data.get('value', None) if isinstance(data, dict) else data
            if isinstance(self.parent, serializers.ManyRelatedField):
                self.source = self.parent.source
            field = getattr(self.root.Meta.model, self.source).field
            if (self.root.Meta.model == field.remote_field.model):
                return field.model._meta.concrete_model.objects.get(id=data)
            return field.remote_field.model._meta.concrete_model.objects.get(id=data)
        except ObjectDoesNotExist:
            self.fail('does_not_exist', source=self.source)
        except (TypeError, ValueError):
            self.fail('invalid')


class BaseNameWritableRelatedField(WritableRelatedField):
    def to_representation(self, value):
        return {
            'value': str(value.id),
            'label': value.name
        }


class UserNameWritableRelatedField(WritableRelatedField):
    def to_representation(self, value):
        return {
            'value': str(value.id),
            'label': value.name + "(" + value.username + ")"
        }


class IPNameWritableRelatedField(WritableRelatedField):
    def to_representation(self, value):
        return {
            'value': str(value.id),
            'label': value.name + "(" + value.address + ")"
        }
