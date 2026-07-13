# Mermaid Conventions

Use Mermaid only when a diagram materially improves understanding and the repository supports Mermaid rendering.

## General rules

- Follow nearby diagrams for direction, node shapes, connector arrows, labels, subgraphs, and styling.
- Choose the diagram type that matches the relationship: flowchart for decisions, sequence for interactions, state diagram for transitions, and journey or timeline for user experience over time.
- Use short, behavior-focused node labels. Put detailed explanation in surrounding Markdown.
- Keep identifiers stable and simple; quote labels that contain punctuation or special characters.
- Label decision branches clearly, such as `Yes`, `No`, `Allowed`, or `Rejected`.
- Keep connectors directional and avoid crossing lines where a subgraph or reordered flow improves readability.
- Do not introduce custom styling, alternate arrows, or a different diagram type without a clear documentation need.
- Validate Mermaid syntax and ensure all referenced nodes and subgraphs exist.

## Product behavior

Show the observable path and meaningful states rather than implementation details. Mark external systems, user actions, errors, retries, and terminal states clearly. If a path is inferred or unresolved, label it instead of presenting it as confirmed behavior.
