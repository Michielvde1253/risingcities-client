package net.bigpoint.cityrama.init
{
   public class PreloaderConstants
   {
      public static const FLEX_PRELOADING_COMPLETE:String = "FLEX_PRELOADING_COMPLETE";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         FLEX_PRELOADING_COMPLETE = "FLEX_PRELOADING_COMPLETE";
      }
      
      public function PreloaderConstants()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
   }
}

