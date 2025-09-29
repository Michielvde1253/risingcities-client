package net.bigpoint.cityrama.model.field.vo
{
   import net.bigpoint.field3d.vo.MatrixObject3dVo;
   
   public class ClientFieldObjectVo extends MatrixObject3dVo
   {
      private var _assetFrame:String;
      
      public function ClientFieldObjectVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public function get assetFrame() : String
      {
         return this._assetFrame;
      }
      
      public function set assetFrame(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._assetFrame = param1;
         }
      }
   }
}

