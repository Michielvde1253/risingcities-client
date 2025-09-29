package net.bigpoint.cityrama.model.field.vo.event
{
   import net.bigpoint.event.SimpleEvent;
   
   public class DecorationObjectVoEvent extends SimpleEvent
   {
      public static const DATA_CHANGED:String = "DATA_CHANGED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || DecorationObjectVoEvent)
      {
         DATA_CHANGED = "DATA_CHANGED";
         if(_loc2_ || DecorationObjectVoEvent)
         {
         }
         §§goto(addr41);
      }
      
      public static const OFFSET_CHANGED:String = "OFFSET_CHANGED";
      
      addr41:
      
      public function DecorationObjectVoEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!(_loc6_ && Boolean(this)))
         {
            super(param1,param2,param3,param4);
         }
      }
   }
}

