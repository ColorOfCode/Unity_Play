using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Unity_SH_face : MonoBehaviour
{
    public Transform headTransform;
    public Transform headForward;
    public Transform headRight;
    public Material[] faceMaterials;
    // Start is called before the first frame update
    void Start()
    {
        headTransform = transform.Find("Bip001/Bip001 Pelvis/Bip001 Spine/Bip001 Spine1/Bip001 Spine2/Bip001 Neck/Bip001 Head").GetComponent<Transform>();
        headForward = transform.Find("Bip001/Bip001 Pelvis/Bip001 Spine/Bip001 Spine1/Bip001 Spine2/Bip001 Neck/Bip001 Head/HeadForward").GetComponent<Transform>();
        headRight = transform.Find("Bip001/Bip001 Pelvis/Bip001 Spine/Bip001 Spine1/Bip001 Spine2/Bip001 Neck/Bip001 Head/HeadRight").GetComponent<Transform>();
        SkinnedMeshRenderer render = transform.Find("Face").GetComponent<SkinnedMeshRenderer>();
        Material[] allmeterials = render.materials;
        
        faceMaterials = new Material[1];
        faceMaterials[0] = allmeterials[0];
        
        Update();
    }

    // Update is called once per frame
    void Update()
    {
        Vector3 forwardVector = headForward.position - headTransform.position;
        Vector3 rightVector = headRight.position - headTransform.position;

        forwardVector = forwardVector.normalized;
        rightVector = rightVector.normalized;

        Vector4 forwardVector4 = new Vector4(forwardVector.x, forwardVector.y, forwardVector.z);
        Vector4 rightVector4 = new Vector4(rightVector.x, rightVector.y, rightVector.z);

        for (int i = 0; i < faceMaterials.Length; i++)
        {
            Material material = faceMaterials[i];
            material.SetVector("_ForwardVector", forwardVector4);
            material.SetVector("_RightVector", rightVector4);
        }
        
        // print(forwardVector4);
        // print(rightVector4);
        
    }
}
