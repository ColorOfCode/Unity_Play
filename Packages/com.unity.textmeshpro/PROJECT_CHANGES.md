# Project modification: disable automatic TMP Importer

This is an embedded copy of Unity TextMeshPro 3.0.6. Unity resolves this
package ahead of the registry copy, so clearing Library preserves the fix.

Only automatic importer calls have been removed from:
- Scripts/Runtime/TMP_Settings.cs (TMP_Settings.instance)
- Scripts/Runtime/TMP_ResourcesManager.cs (GetTextSettings)

Text components, asset GUIDs, resource lookup behavior, and the manual
Window > TextMeshPro > Import TMP Essential Resources menu are preserved.
This change does not install missing font, shader, or settings resources.

When upgrading TextMeshPro, reapply these two changes to the new version
if automatic import prompts should remain disabled.