using System.Linq;
using UnityEngine;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;
using UDSUnity;
using UDSUnity.Editor;
using ObscuredByClouds.Gameplay;

namespace ObscuredByClouds.EditorTools
{
    [InitializeOnLoad]
    public static class TimeOfDayCloudModeInspector
    {
        static readonly string[] Labels={"Volumetric Clouds","2D Dynamic Clouds","HDRI"};
        static Material savedSky;
        static TimeOfDayCloudModeInspector(){
            UDSCloudModesInspector.DrawSkyModeOverride=Draw;
            EditorSceneManager.sceneSaving+=BeforeSave;
            EditorSceneManager.sceneSaved+=scene=>RestoreSky();
        }
        static void BeforeSave(Scene scene,string path)
        {
            if(scene!=SceneManager.GetActiveScene())return;
            var owner=scene.GetRootGameObjects().SelectMany(r=>r.GetComponentsInChildren<TimeOfDay>(true))
                .FirstOrDefault(t=>t.isActiveAndEnabled && t.SelectedSkyMode==TimeOfDay.CloudSkyMode.HDRI && t.HDRISkybox);
            if(!owner || !RenderSettings.skybox || (RenderSettings.skybox.hideFlags&HideFlags.DontSave)==0)return;
            savedSky=RenderSettings.skybox;RenderSettings.skybox=owner.HDRISkybox;
            EditorApplication.delayCall+=RestoreSky;
        }
        static void RestoreSky(){if(savedSky){RenderSettings.skybox=savedSky;savedSky=null;}}
        static bool Draw(UnityEditor.Editor editor)
        {
            var clouds=editor.targets.Cast<UDSVolumetricClouds>().ToArray();
            var owners=clouds.Select(c=>c.GetComponentsInParent<TimeOfDay>(true).FirstOrDefault(t=>t.VolumetricClouds==c)).ToArray();
            if(owners.Any(t=>!t))return false;
            var mode=owners[0].SelectedSkyMode;
            EditorGUI.showMixedValue=owners.Any(t=>t.SelectedSkyMode!=mode);
            EditorGUI.BeginChangeCheck();int selected=EditorGUILayout.Popup("Sky Mode",(int)mode,Labels);
            bool changed=EditorGUI.EndChangeCheck();EditorGUI.showMixedValue=false;
            EditorGUILayout.BeginHorizontal();
            if(GUILayout.Button("体积云")){selected=0;changed=true;}
            if(GUILayout.Button("2D 动态云")){selected=1;changed=true;}
            if(GUILayout.Button("HDRI")){selected=2;changed=true;}
            EditorGUILayout.EndHorizontal();
            if(changed){
                Undo.RecordObjects(owners.Cast<Object>().Concat(clouds.Cast<Object>()).Distinct().ToArray(),"切换昼夜天空模式");
                foreach(var owner in owners.Distinct()){
                    owner.SetCloudSkyMode((TimeOfDay.CloudSkyMode)selected);
                    EditorUtility.SetDirty(owner);EditorUtility.SetDirty(owner.VolumetricClouds);
                    PrefabUtility.RecordPrefabInstancePropertyModifications(owner);PrefabUtility.RecordPrefabInstancePropertyModifications(owner.VolumetricClouds);
                    UnityEditor.SceneManagement.EditorSceneManager.MarkSceneDirty(owner.gameObject.scene);
                }
                editor.serializedObject.Update();
            }
            if(owners.Length==1 && owners[0].SelectedSkyMode==TimeOfDay.CloudSkyMode.HDRI){
                var so=new SerializedObject(owners[0]);so.Update();EditorGUILayout.PropertyField(so.FindProperty("HDRISkybox"),new GUIContent("HDRI Skybox"));so.ApplyModifiedProperties();
                if(!owners[0].HDRISkybox)EditorGUILayout.HelpBox("请选择 HDRI 天空材质。",MessageType.Warning);
            }
            return true;
        }
    }
}
