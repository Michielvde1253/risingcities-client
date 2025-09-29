package net.bigpoint.as3toolbox.mapfactory
{
   import flash.display.BitmapData;
   
   public class SimpleTile extends Tile
   {
      public static var bitmapDataCache:Array;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         bitmapDataCache = [];
      }
      
      public var bitmapData:BitmapData;
      
      public var cacheID:String;
      
      public function SimpleTile(param1:int, param2:BitmapData, param3:String = null)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            super(param1);
            if(_loc4_)
            {
               this.cacheID = param3;
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr64);
            }
            §§goto(addr60);
         }
         if(param3 != null)
         {
            if(_loc4_ || Boolean(this))
            {
               bitmapDataCache[param3] = param2;
               if(_loc4_)
               {
               }
            }
            addr60:
            §§goto(addr64);
         }
         else
         {
            this.bitmapData = param2;
         }
         addr64:
      }
   }
}

