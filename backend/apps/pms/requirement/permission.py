from core.permission import CustomPermission


class RequirementPermission(CustomPermission):
    statements = [
        {
            "action": ["create", "list", "retrieve", "history", "update", "treeselect"],
            "principal": "*",
            "effect": "allow",
        },
    ]
