package net.bigpoint.cityrama.model.server.vo.server
{
   import flash.geom.Point;
   
   public class ConfigGroundRestrictionShapePointDTO extends Point
   {
      private var _id:Number;
      
      private var _shapePosition:Number;
      
      public function ConfigGroundRestrictionShapePointDTO(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super();
            if(!(_loc3_ && _loc2_))
            {
               this._id = param1.id;
               if(_loc2_)
               {
               }
               addr60:
               super.x = param1.x;
               if(_loc2_)
               {
                  addr66:
                  super.y = param1.y;
               }
            }
            this._shapePosition = param1.o;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
            §§goto(addr66);
         }
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get shapePosition() : Number
      {
         return this._shapePosition;
      }
   }
}

