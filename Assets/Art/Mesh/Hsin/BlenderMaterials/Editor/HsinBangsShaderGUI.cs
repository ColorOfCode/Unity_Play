using System.Collections.Generic;
using UnityEditor;
using UnityEngine;

// Keep the imported _Pxx vectors and their saved values intact, while exposing
// their scalar/color meaning as normal material controls. No hidden migration.
public sealed class HsinBangsShaderGUI:ShaderGUI {
 readonly HashSet<string> drawn=new HashSet<string>();
 MaterialEditor editor;MaterialProperty[] props;
 public override void OnGUI(MaterialEditor materialEditor,MaterialProperty[] properties){
  editor=materialEditor;props=properties;drawn.Clear();
  Header("Blender Original Highlight");
  Standard("_HairOriginalEnabled");Standard("_HairOriginalStrength");Standard("_HairOriginalWidth");Standard("_HairSourceSpecularGain");
  EditorGUILayout.HelpBox("宽度：0 更窄，1 更宽，0.5 保留原粗糙度。Calibration 会影响色阶覆盖范围；Strength 调整最终高光混合强度。",MessageType.None);
  Header("Original Highlight Color");
  foreach(int i in new[]{21,22,23,24,25,26})Scalar("_P"+i);
  Header("Original Specular BSDF");
  foreach(int i in new[]{32,33,39})Standard("_P"+i);Scalar("_P40");
  Standard("_HairOriginalCoat");Standard("_HairOriginalCoatRoughness");Standard("_HairOriginalCoatNormal");
  Header("Original Highlight Normal and UV");
  foreach(string name in new[]{"_HairOriginalNormalStrength","_HairOriginalUV","_HairOriginalUVTransform","_HairOriginalHNRed","_HairOriginalHNGreen","_HairOriginalHNInvert","_HairOriginalHNBlue"})Standard(name);
  Header("Original Roughness From HM");
  Standard("_P34");Scalar("_P35");Scalar("_P36");Standard("_P37");Standard("_P38");
  Header("Original Specular Color Ramp");
  Scalar("_P41");Scalar("_P42");Standard("_P43");Standard("_P44");
  Header("Original HM Red Mask");
  Standard("_P27");Scalar("_P28");Scalar("_P29");Standard("_P30");Standard("_P31");Scalar("_P45");
  Header("Original HM Blue Mask");
  Standard("_P46");Scalar("_P47");Scalar("_P48");Standard("_P49");Standard("_P50");Scalar("_P51");
  EditorGUILayout.Space(12);
  foreach(var prop in props){
   if(drawn.Contains(prop.name)||(prop.flags&MaterialProperty.PropFlags.HideInInspector)!=0)continue;
   editor.ShaderProperty(prop,prop.displayName);
  }
  editor.RenderQueueField();editor.EnableInstancingField();editor.DoubleSidedGIField();
 }
 void Header(string label){EditorGUILayout.Space(8);EditorGUILayout.LabelField(label,EditorStyles.boldLabel);}
 void Standard(string name){var p=FindProperty(name,props,false);if(p==null)return;drawn.Add(name);editor.ShaderProperty(p,p.displayName);}
 void Scalar(string name){var p=FindProperty(name,props,false);if(p==null)return;drawn.Add(name);var v=p.vectorValue;EditorGUI.showMixedValue=p.hasMixedValue;EditorGUI.BeginChangeCheck();float x=EditorGUILayout.FloatField(p.displayName,v.x);if(EditorGUI.EndChangeCheck()){editor.RegisterPropertyChangeUndo(p.displayName);v.x=x;p.vectorValue=v;}EditorGUI.showMixedValue=false;}
}
