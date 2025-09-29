package net.bigpoint.cityrama.constants
{
   public class ServerRestrictionConstants
   {
      public static const RIVER:String = "RIVER";
      
      public static const BUILDINGLAND:String = "BUILDINGLAND";
      
      public static const FARMLAND:String = "FARMLAND";
      
      public static const CLAYPIT:String = "CLAYPIT";
      
      public static const SPRING:String = "SPRING";
      
      public static const SEA:String = "SEA";
      
      public static const FISHINGGROUND:String = "FISHINGGROUND";
      
      public static const SNOW:String = "SNOW";
      
      public static const MOUNTAIN:String = "MOUNTAIN";
      
      public static const BLOCKED:String = "BLOCKED";
      
      public static const FARMLAND_BLACKLIST:String = "FARMLAND_BLACKLIST";
      
      public static const FARMLAND_WHITELIST:String = "FARMLAND_WHITELIST";
      
      public static const BUILDINGLAND_BLACKLIST:String = "BUILDINGLAND_BLACKLIST";
      
      public static const BUILDINGLAND_WHITELIST:String = "BUILDINGLAND_WHITELIST";
      
      public static const CLAYPIT_BLACKLIST:String = "CLAYPIT_BLACKLIST";
      
      public static const RIVER_BLACKLIST:String = "RIVER_BLACKLIST";
      
      public static const RIVER_WHITELIST:String = "RIVER_WHITELIST";
      
      public static const SPRING_BLACKLIST:String = "SPRING_BLACKLIST";
      
      public static const SPRING_WHITELIST:String = "SPRING_WHITELIST";
      
      public static const COAST_BLACKLIST:String = "COAST_BLACKLIST";
      
      public static const COAST_WHITELIST:String = "COAST_WHITELIST";
      
      public static const SEA_BLACKLIST:String = "SEA_BLACKLIST";
      
      public static const SEA_WHITELIST:String = "SEA_WHITELIST";
      
      public static const FISHINGGROUND_BLACKLIST:String = "FISHINGGROUND_BLACKLIST";
      
      public static const FISHINGGROUND_WHITELIST:String = "FISHINGGROUND_WHITELIST";
      
      public static const SNOW_BLACKLIST:String = "SNOW_BLACKLIST";
      
      public static const SNOW_WHITELIST:String = "SNOW_WHITELIST";
      
      public static const MOUNTAIN_BLACKLIST:String = "MOUNTAIN_BLACKLIST";
      
      public static const MOUNTAIN_WHITELIST:String = "MOUNTAIN_WHITELIST";
      
      public static const BLOCKED_BLACKLIST:String = "BLOCKED_BLACKLIST";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         RIVER = "RIVER";
         if(_loc2_)
         {
            BUILDINGLAND = "BUILDINGLAND";
            if(_loc2_ || _loc2_)
            {
               FARMLAND = "FARMLAND";
               if(!(_loc1_ && ServerRestrictionConstants))
               {
                  CLAYPIT = "CLAYPIT";
                  if(_loc2_ || _loc1_)
                  {
                     SPRING = "SPRING";
                     if(_loc2_ || ServerRestrictionConstants)
                     {
                     }
                  }
                  §§goto(addr248);
               }
               addr178:
               COAST_BLACKLIST = "COAST_BLACKLIST";
               if(!_loc1_)
               {
                  addr183:
                  COAST_WHITELIST = "COAST_WHITELIST";
                  if(!(_loc1_ && _loc2_))
                  {
                     SEA_BLACKLIST = "SEA_BLACKLIST";
                     if(!_loc1_)
                     {
                        SEA_WHITELIST = "SEA_WHITELIST";
                        if(_loc2_)
                        {
                        }
                        addr225:
                        SNOW_BLACKLIST = "SNOW_BLACKLIST";
                        if(_loc1_)
                        {
                        }
                        MOUNTAIN_BLACKLIST = "MOUNTAIN_BLACKLIST";
                        if(_loc2_)
                        {
                           addr240:
                           MOUNTAIN_WHITELIST = "MOUNTAIN_WHITELIST";
                           if(_loc2_)
                           {
                           }
                           §§goto(addr248);
                        }
                     }
                     addr203:
                     FISHINGGROUND_BLACKLIST = "FISHINGGROUND_BLACKLIST";
                     if(_loc2_)
                     {
                        FISHINGGROUND_WHITELIST = "FISHINGGROUND_WHITELIST";
                        if(_loc2_ || ServerRestrictionConstants)
                        {
                           §§goto(addr225);
                        }
                     }
                     §§goto(addr225);
                  }
               }
               BLOCKED_BLACKLIST = "BLOCKED_BLACKLIST";
               §§goto(addr248);
            }
            addr71:
            FISHINGGROUND = "FISHINGGROUND";
            if(_loc2_ || _loc1_)
            {
               SNOW = "SNOW";
               if(!(_loc1_ && _loc1_))
               {
                  MOUNTAIN = "MOUNTAIN";
                  if(_loc2_)
                  {
                     BLOCKED = "BLOCKED";
                     if(!_loc1_)
                     {
                        FARMLAND_BLACKLIST = "FARMLAND_BLACKLIST";
                        if(_loc2_)
                        {
                           FARMLAND_WHITELIST = "FARMLAND_WHITELIST";
                           if(!(_loc1_ && ServerRestrictionConstants))
                           {
                              BUILDINGLAND_BLACKLIST = "BUILDINGLAND_BLACKLIST";
                              if(!_loc1_)
                              {
                                 BUILDINGLAND_WHITELIST = "BUILDINGLAND_WHITELIST";
                                 if(!(_loc1_ && ServerRestrictionConstants))
                                 {
                                    CLAYPIT_BLACKLIST = "CLAYPIT_BLACKLIST";
                                    if(_loc2_)
                                    {
                                       §§goto(addr143);
                                    }
                                 }
                              }
                           }
                           RIVER_WHITELIST = "RIVER_WHITELIST";
                           if(_loc2_)
                           {
                              SPRING_BLACKLIST = "SPRING_BLACKLIST";
                              if(_loc1_ && ServerRestrictionConstants)
                              {
                              }
                           }
                        }
                        §§goto(addr178);
                     }
                     §§goto(addr203);
                  }
                  SPRING_WHITELIST = "SPRING_WHITELIST";
                  if(!_loc1_)
                  {
                     §§goto(addr178);
                  }
                  §§goto(addr183);
               }
               §§goto(addr240);
            }
            §§goto(addr225);
         }
         SNOW_WHITELIST = "SNOW_WHITELIST";
         if(!_loc1_)
         {
            §§goto(addr225);
         }
         §§goto(addr178);
      }
      
      public static const COAST:String = "COAST";
      
      if(_loc2_)
      {
         SEA = "SEA";
         if(_loc2_)
         {
            §§goto(addr71);
         }
         §§goto(addr225);
      }
      addr143:
      
      public static const CLAYPIT_WHITELIST:String = "CLAYPIT_WHITELIST";
      
      if(_loc2_ || _loc1_)
      {
         RIVER_BLACKLIST = "RIVER_BLACKLIST";
         if(_loc1_)
         {
         }
         §§goto(addr225);
      }
      addr248:
      
      public function ServerRestrictionConstants()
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

