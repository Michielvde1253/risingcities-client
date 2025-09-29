package net.bigpoint.cityrama.constants
{
   public class EmergencyConstants
   {
      public static const EMERGENCY_STATUS_STARTED:String = "EMERGENCY";
      
      public static const EMERGENCY_STATUS_SUCCESS:String = "REWARD";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && EmergencyConstants))
      {
         EMERGENCY_STATUS_STARTED = "EMERGENCY";
         if(_loc1_)
         {
            EMERGENCY_STATUS_SUCCESS = "REWARD";
            if(_loc1_)
            {
            }
            §§goto(addr47);
         }
      }
      
      public static const EMERGENCY_STATUS_FAIL:String = "DAMAGED";
      
      if(!(_loc2_ && _loc1_))
      {
         §§goto(addr47);
      }
      addr47:
      
      public static const EMERGENCY_INPROGRESS:String = "PROGRESS";
      
      public function EmergencyConstants()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
         }
      }
   }
}

