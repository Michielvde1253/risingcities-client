package net.bigpoint.as3toolbox.mapfactory
{
   import flash.display.BitmapData;
   
   public class ReloadableTile extends SimpleTile
   {
      public var fileKey:String;
      
      public var timestamp:int = -1;
      
      public var loading:Boolean;
      
      public function ReloadableTile(param1:int, param2:String, param3:String = null)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            super(param1,null,param3);
            if(_loc4_)
            {
            }
            §§goto(addr25);
         }
         this.fileKey = param2;
         addr25:
      }
      
      final public function updateBitmapData(param1:BitmapData) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(cacheID != null)
            {
               if(!_loc2_)
               {
                  bitmapDataCache[cacheID] = param1;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            else
            {
               this.bitmapData = param1;
            }
         }
      }
      
      final public function removeBitmapData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(cacheID != null)
            {
               if(!_loc2_)
               {
                  if(bitmapDataCache[cacheID] as BitmapData != null)
                  {
                     if(_loc1_ || Boolean(this))
                     {
                        (bitmapDataCache[cacheID] as BitmapData).dispose();
                        if(!(_loc2_ && Boolean(this)))
                        {
                           bitmapDataCache[cacheID] = null;
                           if(_loc1_)
                           {
                           }
                        }
                     }
                  }
               }
               addr78:
               bitmapData.dispose();
               if(_loc1_)
               {
                  addr82:
                  bitmapData = null;
               }
            }
            else if(bitmapData != null)
            {
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr78);
               }
               §§goto(addr82);
            }
            §§goto(addr85);
         }
         addr85:
      }
   }
}

