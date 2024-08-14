from core.permission import CustomPermission


class RequirementPermission(CustomPermission):
    statements = [
        {
            "action": ["create", "list", "retrieve", "history", "update"],
            "principal": "*",
            "effect": "allow",
        },
    ]
