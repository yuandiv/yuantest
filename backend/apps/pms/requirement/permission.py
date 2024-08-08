from core.permission import CustomPermission


class RequirementPermission(CustomPermission):
    statements = [
        {
            "action": ["list", "retrieve", "history", "update"],
            "principal": "*",
            "effect": "allow",
        },
    ]
