using UnityEditor;
using UnityEngine;
public sealed class HsinFurShaderGUI:ShaderGUI {
 public override void OnGUI(MaterialEditor editor,MaterialProperty[] props){
  bool core=((Material)editor.target).IsKeywordEnabled("_FUR_CORE");
  EditorGUILayout.LabelField(core?"Blender Fur / Solid Core":"Blender Fur / Transparent Feather",EditorStyles.boldLabel);
  foreach(var p in props){if((p.flags&MaterialProperty.PropFlags.HideInInspector)!=0)continue;if(core&&(p.name=="_CoverageMap"||p.name=="_Opacity"))continue;editor.ShaderProperty(p,p.displayName);}
  editor.RenderQueueField();editor.EnableInstancingField();
 }
}
