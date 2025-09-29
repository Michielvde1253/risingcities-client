package net.bigpoint.cityrama.model.emergencyLayer.vo
{
   public class GradeVo
   {
      public var locaID:String;
      
      public var gfxID:uint;
      
      public var requiredGrade:Number;
      
      public var currentGrade:Number;
      
      public function GradeVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
   }
}

