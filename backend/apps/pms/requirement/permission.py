from core.permission import CustomPermission


class RequirementPermission(CustomPermission):
    statements = [
        {
            "action": ["list", "retrieve"],
            "principal": "role:tester",
            "effect": "allow",
        },
    ]
