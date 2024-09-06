from core.permission import CustomPermission


class RequirementPermission(CustomPermission):
    statements = [
        {
            "action": [
                "create",
                "list",
                "retrieve",
                "history",
                "update",
                "treeselect",
                "import_data",
                "export_data",
            ],
            "principal": "*",
            "effect": "allow",
        },
    ]
