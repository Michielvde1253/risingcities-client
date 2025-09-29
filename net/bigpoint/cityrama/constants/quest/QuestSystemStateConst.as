package net.bigpoint.cityrama.constants.quest
{
   public class QuestSystemStateConst
   {
      public static const NEW:String = "NEW";
      
      public static const INACTIVE:String = "INACTIVE";
      
      public static const ACTIVE:String = "ACTIVE";
      
      public static const VALID:String = "VALID";
      
      public static const SUBMITTED:String = "SUBMITTED";
      
      public static const DELETED:String = "DELETED";
      
      public static const CANCELLED:String = "CANCELLED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || QuestSystemStateConst)
      {
         NEW = "NEW";
         if(_loc2_ || QuestSystemStateConst)
         {
            INACTIVE = "INACTIVE";
            if(!_loc1_)
            {
               ACTIVE = "ACTIVE";
               if(_loc2_ || QuestSystemStateConst)
               {
                  VALID = "VALID";
                  if(_loc1_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr90);
            }
         }
         addr75:
         SUBMITTED = "SUBMITTED";
         if(_loc2_ || _loc1_)
         {
            DELETED = "DELETED";
            if(!_loc1_)
            {
               §§goto(addr90);
            }
         }
         §§goto(addr95);
      }
      
      public static const DONE:String = "DONE";
      
      if(!(_loc1_ && _loc2_))
      {
         §§goto(addr75);
      }
      addr90:
      
      public static const EXPIRED:String = "EXPIRED";
      
      if(_loc2_)
      {
         addr95:
         CANCELLED = "CANCELLED";
      }
      addr98:
      
      public function QuestSystemStateConst()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
   }
}

