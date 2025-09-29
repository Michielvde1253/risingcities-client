package net.bigpoint.cityrama.constants
{
   public class ServerResConst
   {
      public static const RESOURCE_EXPERIENCE:String = "RES_XP";
      
      public static const RESOURCE_VIRTUALCURRENCY:String = "CURR_VIRT";
      
      public static const RESOURCE_REALCURRENCY:String = "CURR_REAL";
      
      public static const RESOURCE_ENERGY_POSITIVE:String = "RES_ENERGY_POSITIVE";
      
      public static const RESOURCE_HAPPINESS_POSITIVE:String = "RES_MOOD_POSITIVE";
      
      public static const RESOURCE_HAPPINESS_NEGATIVE:String = "RES_MOOD_NEGATIVE";
      
      public static const RESOURCE_POPULATION:String = "POPULATION";
      
      public static const RESOURCE_WORKERS:String = "POP_WORKER";
      
      public static const RESOURCE_RICHMEN:String = "POP_RICH";
      
      public static const RESOURCE_ACADEMICS:String = "POP_TEACHER";
      
      public static const RESOURCE_PRODUCTIONPOINTS:String = "CURR_PROD";
      
      public static const RESOURCE_EDUCATIONPOINTS:String = "CURR_EDUC";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         RESOURCE_EXPERIENCE = "RES_XP";
         if(!(_loc1_ && _loc1_))
         {
            RESOURCE_VIRTUALCURRENCY = "CURR_VIRT";
            if(!_loc1_)
            {
               RESOURCE_REALCURRENCY = "CURR_REAL";
               if(_loc2_ || _loc2_)
               {
                  RESOURCE_ENERGY_POSITIVE = "RES_ENERGY_POSITIVE";
                  if(_loc1_)
                  {
                  }
               }
            }
            addr120:
            RESOURCE_PRODUCTIONPOINTS = "CURR_PROD";
            if(!(_loc1_ && _loc2_))
            {
               addr130:
               RESOURCE_EDUCATIONPOINTS = "CURR_EDUC";
            }
         }
         §§goto(addr133);
      }
      
      public static const RESOURCE_ENERGY_NEGATIVE:String = "RES_ENERGY_NEGATIVE";
      
      if(_loc2_ || ServerResConst)
      {
         RESOURCE_HAPPINESS_POSITIVE = "RES_MOOD_POSITIVE";
         if(!(_loc1_ && ServerResConst))
         {
            RESOURCE_HAPPINESS_NEGATIVE = "RES_MOOD_NEGATIVE";
            if(_loc1_ && ServerResConst)
            {
            }
         }
         RESOURCE_POPULATION = "POPULATION";
         if(_loc2_ || _loc1_)
         {
            RESOURCE_WORKERS = "POP_WORKER";
            if(_loc2_)
            {
            }
            §§goto(addr120);
         }
         RESOURCE_RICHMEN = "POP_RICH";
         if(!(_loc1_ && _loc2_))
         {
            RESOURCE_ACADEMICS = "POP_TEACHER";
            if(!_loc1_)
            {
               §§goto(addr120);
            }
            §§goto(addr130);
         }
      }
      addr133:
      
      public function ServerResConst()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
   }
}

