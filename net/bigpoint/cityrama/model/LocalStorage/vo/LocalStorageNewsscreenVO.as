package net.bigpoint.cityrama.model.LocalStorage.vo
{
   public class LocalStorageNewsscreenVO
   {
      private var _timestamp:Number;
      
      public function LocalStorageNewsscreenVO(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super();
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr29);
         }
         this._timestamp = param1.timestamp;
         addr29:
      }
      
      public function get timestamp() : Number
      {
         return this._timestamp;
      }
      
      public function set timestamp(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._timestamp = param1;
         }
      }
   }
}

