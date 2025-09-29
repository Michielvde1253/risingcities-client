package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigEventLevel
   {
      private var _maximum:Number;
      
      private var _minimum:Number;
      
      public function ConfigEventLevel(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr43);
         }
         this._minimum = param1.mi;
         if(!_loc2_)
         {
            §§goto(addr43);
         }
         addr43:
         this._maximum = param1.ma;
      }
      
      public function get minimum() : Number
      {
         return this._minimum;
      }
      
      public function get maximum() : Number
      {
         return this._maximum;
      }
   }
}

