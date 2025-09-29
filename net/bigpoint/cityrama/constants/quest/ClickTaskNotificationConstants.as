package net.bigpoint.cityrama.constants.quest
{
   public class ClickTaskNotificationConstants
   {
      public static const FULLSCREEN:String = "FULLSCREEN";
      
      public static const BASEMENT_ENABLED:String = "BASEMENT_ENABLED";
      
      public static const STORAGE:String = "STORAGE";
      
      public static const TOWNHALL_CLICKED:String = "TOWNHALL_CLICKED";
      
      public static const TOWNHALL_ANIMATION_HANDLER:String = "TOWNHALL_ANIMATION_HANDLER";
      
      public static const MASTERY_TRAIT_SELECTED:String = "MASTERY_TRAIT_SELECTED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         FULLSCREEN = "FULLSCREEN";
         if(!_loc1_)
         {
            BASEMENT_ENABLED = "BASEMENT_ENABLED";
            if(!_loc1_)
            {
               STORAGE = "STORAGE";
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
            addr55:
            TOWNHALL_CLICKED = "TOWNHALL_CLICKED";
            if(_loc1_)
            {
            }
            §§goto(addr68);
         }
         TOWNHALL_ANIMATION_HANDLER = "TOWNHALL_ANIMATION_HANDLER";
         if(_loc2_)
         {
            addr65:
            MASTERY_TRAIT_SELECTED = "MASTERY_TRAIT_SELECTED";
         }
         addr68:
         return;
      }
      
      public static const CITYSQUARE_EVENT_STARTED:String = "CITYSQUARE_EVENT_STARTED";
      
      if(!(_loc1_ && ClickTaskNotificationConstants))
      {
         §§goto(addr55);
      }
      §§goto(addr65);
      
      public function ClickTaskNotificationConstants()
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

