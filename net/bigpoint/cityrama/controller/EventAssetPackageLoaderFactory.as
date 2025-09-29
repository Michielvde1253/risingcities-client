package net.bigpoint.cityrama.controller
{
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   
   public class EventAssetPackageLoaderFactory
   {
      private static var listOfEventSwfPackageIds:Array;
      
      public static const SWF_LOADER_EVENT_PREFIX:String = "EventPack_";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && EventAssetPackageLoaderFactory))
      {
         listOfEventSwfPackageIds = [80000,80001,80002,80003,80004,80005,80006,80007,80008,80009,80010,80011,80012,80013,80014,80015,80016,80017,80018,80019,80020,80021];
         if(!(_loc2_ && EventAssetPackageLoaderFactory))
         {
            SWF_LOADER_EVENT_PREFIX = "EventPack_";
         }
      }
      
      public function EventAssetPackageLoaderFactory()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      public static function getLoaderXML(param1:String, param2:CvTagProxy) : String
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:int = 0;
         var _loc3_:* = "";
         for each(_loc4_ in listOfEventSwfPackageIds)
         {
            if(_loc8_)
            {
               §§push(_loc3_);
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  §§push("<SWFLoader noCache=\"false\" name=\"");
                  if(!(_loc7_ && EventAssetPackageLoaderFactory))
                  {
                     addr125:
                     §§push(SWF_LOADER_EVENT_PREFIX);
                     if(!_loc7_)
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc7_ && Boolean(param1))
                        {
                        }
                        addr133:
                        §§push(§§pop() + (§§pop() + "\" />"));
                     }
                     §§push(§§pop() + §§pop());
                     if(_loc8_ || Boolean(param1))
                     {
                     }
                     §§goto(addr133);
                  }
                  §§push(§§pop() + _loc4_);
                  if(!_loc7_)
                  {
                     §§push("\" url=\"");
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() + §§pop());
                        if(!(_loc7_ && EventAssetPackageLoaderFactory))
                        {
                           §§push(param1);
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              §§push(§§pop() + §§pop());
                              if(!(_loc7_ && Boolean(param2)))
                              {
                                 §§push(param2);
                                 §§push("swf/events/");
                                 if(_loc8_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop() + _loc4_);
                                    if(_loc8_)
                                    {
                                    }
                                    addr124:
                                    §§push(§§pop().getCvTagPath(§§pop()));
                                 }
                                 §§goto(addr124);
                                 §§push(§§pop() + ".swf");
                              }
                           }
                           §§goto(addr125);
                        }
                     }
                  }
                  §§goto(addr133);
               }
               _loc3_ = §§pop();
            }
         }
         return _loc3_;
      }
   }
}

