# -*- coding: utf-8 -*-

from django.urls import path, include
from rest_framework import routers
from .views import (
    KnowledgeBaseViewSet,
    KnowledgeDocumentViewSet,
    DocumentChunkViewSet,
    KnowledgeBaseAgentViewSet,
    KnowledgeSearchView,
    EmbeddingTestView,
)

router = routers.SimpleRouter()
router.register(r"bases", KnowledgeBaseViewSet)
router.register(r"documents", KnowledgeDocumentViewSet)
router.register(r"chunks", DocumentChunkViewSet)
router.register(r"agent_bindings", KnowledgeBaseAgentViewSet)

urlpatterns = [
    path("search/", KnowledgeSearchView.as_view(), name="knowledge-search"),
    path("embedding/test/", EmbeddingTestView.as_view(), name="embedding-test"),
]
urlpatterns += router.urls
