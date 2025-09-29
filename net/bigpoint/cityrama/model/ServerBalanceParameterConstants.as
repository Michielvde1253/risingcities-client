package net.bigpoint.cityrama.model
{
   public class ServerBalanceParameterConstants
   {
      public static const EDUCATION_EXTENSION_TIME:String = "eet";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         EDUCATION_EXTENSION_TIME = "eet";
         if(_loc1_ || _loc2_)
         {
         }
         §§goto(addr40);
      }
      
      public static const UPSELLING_OVERTIME:String = "upsellingOvertime";
      
      addr40:
      
      public function ServerBalanceParameterConstants()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
   }
}

