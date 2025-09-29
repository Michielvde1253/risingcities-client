package net.bigpoint.cityrama.model.field
{
   import flash.geom.Matrix3D;
   import flash.geom.Vector3D;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MatrixProxy extends Proxy
   {
      public static const NAME:String = "MatrixProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         NAME = "MatrixProxy";
      }
      
      private var _matrix:Matrix3D;
      
      private var _tempVector:Vector3D;
      
      public function MatrixProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super(param1,param2);
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr42);
         }
         this._tempVector = new Vector3D();
         addr42:
      }
      
      public function get matrix() : Matrix3D
      {
         return this._matrix;
      }
      
      public function set matrix(param1:Matrix3D) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._matrix = param1;
         }
      }
      
      public function getPositionVector(param1:int, param2:int) : Vector3D
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param2))
         {
            this._tempVector.x = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               this._tempVector.y = param2;
               if(_loc3_ && _loc3_)
               {
               }
            }
            this._tempVector.z = 0;
         }
         return this._matrix.transformVector(this._tempVector);
      }
   }
}

