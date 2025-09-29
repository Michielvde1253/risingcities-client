package net.bigpoint.services.fileRuntimeLoadService
{
   import flash.events.Event;
   
   public class FileRuntimeLoaderEvent extends Event
   {
      public static const COMPLETE:String = "COMPLETE";
      
      public static const ERROR:String = "ERROR";
      
      public static const CANCEL:String = "CANCEL";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         COMPLETE = "COMPLETE";
         if(_loc2_ && FileRuntimeLoaderEvent)
         {
         }
         §§goto(addr37);
      }
      
      public static const FAIL:String = "FAIL";
      
      if(_loc1_)
      {
         addr37:
         ERROR = "ERROR";
         if(_loc1_ || FileRuntimeLoaderEvent)
         {
            addr47:
            CANCEL = "CANCEL";
         }
         return;
      }
      §§goto(addr47);
      
      public var instance:*;
      
      public var text:String;
      
      public function FileRuntimeLoaderEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && param2))
         {
            super(param1,param2,param3);
         }
      }
   }
}

