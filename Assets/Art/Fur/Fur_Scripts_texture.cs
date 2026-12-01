using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Fur_Scripts_texture : MonoBehaviour
{
    // Start is called before the first frame update
    public Material material;
    public Texture2D MainTexture;
    private float  RuturnTime = 10;
    void Start()
    {
        material.SetTexture("_MainTex", MainTexture);
        //gameObject.GetComponent<MeshRenderer>().material.SetTexture("_MainTex", MainTexture);
        
        
    }

    void Time_count()

        {  

            if (RuturnTime > 0) 
            {
                RuturnTime--;
            } 
        if (this.RuturnTime <= 0)
        {
            //倒计时结束后执行的业务
            
            //MainTexture = Texture2D.Find("Face_Face").GetComponent<SkinnedMeshRenderer>();
        }
    }

    // Update is called once per frame
    void Update()
    {
        material.SetTexture("_MainTex", MainTexture);
    }
}
