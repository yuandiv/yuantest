# -*- coding: utf-8 -*-

from rest_framework import serializers
from core.serializers import CustomModelSerializer
from .analysis_models import RequirementAnalysis, AnalysisFeedback


class RequirementAnalysisListSerializer(CustomModelSerializer):
    """需求分析记录-列表序列化器"""

    product_name = serializers.CharField(read_only=True, source="product.name")
    requirement_count = serializers.SerializerMethodField()

    def get_requirement_count(self, instance):
        return instance.requirements.count()

    class Meta:
        model = RequirementAnalysis
        fields = [
            "id", "product", "product_name", "analysis_types",
            "quality_score", "summary", "status",
            "requirement_count", "creator_name", "create_time",
        ]
        read_only_fields = ["id"]


class RequirementAnalysisDetailSerializer(CustomModelSerializer):
    """需求分析记录-详情序列化器"""

    product_name = serializers.CharField(read_only=True, source="product.name")
    requirement_names = serializers.SerializerMethodField()

    def get_requirement_names(self, instance):
        return [
            {"id": str(req.id), "name": req.name}
            for req in instance.requirements.all()
        ]

    class Meta:
        model = RequirementAnalysis
        fields = "__all__"
        read_only_fields = ["id"]


class RequirementAnalysisCreateSerializer(CustomModelSerializer):
    """需求分析记录-创建序列化器"""

    class Meta:
        model = RequirementAnalysis
        fields = ["product", "analysis_types", "items", "report", "quality_score", "summary", "status"]
        read_only_fields = ["id"]


class AnalysisFeedbackSerializer(CustomModelSerializer):
    """分析反馈序列化器"""

    class Meta:
        model = AnalysisFeedback
        fields = "__all__"
        read_only_fields = ["id"]


class AnalysisFeedbackCreateSerializer(CustomModelSerializer):
    """分析反馈-创建序列化器"""

    class Meta:
        model = AnalysisFeedback
        fields = ["analysis", "requirement", "feedback_type", "issue_index", "comment"]
        read_only_fields = ["id"]
