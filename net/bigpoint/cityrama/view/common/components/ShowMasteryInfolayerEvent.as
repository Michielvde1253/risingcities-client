package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   
   public class ShowMasteryInfolayerEvent extends Event
   {
      public static const SHOW:String = "SHOW";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         SHOW = "SHOW";
      }
      
      public var index:int = -1;
      
      public function ShowMasteryInfolayerEvent(param1:int)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.index = param1;
            if(_loc2_)
            {
            }
            §§goto(addr30);
         }
         super(SHOW,false,true);
         addr30:
      }
   }
}

