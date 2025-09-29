package net.bigpoint.cityrama.model.optionsMenu
{
   public class OptionsMenuNavigationConstants
   {
      public static const TOGGLE_MUSIC:String = "TOGGLE_MUSIC";
      
      public static const TOGGLE_SOUND:String = "TOGGLE_SOUND";
      
      public static const TOGGLE_PERFORMACE:String = "TOGGLE_PERFORMACE";
      
      public static const TOGGLE_SETTINGS:String = "TOGGLE_SETTINGS";
      
      public static const TOGGLE_ZOOM_IN:String = "TOGGLE_ZOOM_IN";
      
      public static const TOGGLE_ZOOM_OUT:String = "TOGGLE_ZOOM_OUT";
      
      public static const TOGGLE_BASES:String = "TOGGLE_BASES";
      
      public static const TOGGLE_ZOOM:String = "TOGGLE_ZOOM";
      
      public static const OPTIONS_LIST_SPARSE_TRAFFIC:String = "rcl.optionslayer.paperPopup.lowCitizens";
      
      public static const OPTIONS_LIST_LOW_QUALITY_GRAPHICS:String = "rcl.optionslayer.paperPopup.lowGraphics";
      
      public static const OPTIONS_LIST_INCREASING_TIPS:String = "rcl.optionslayer.paperPopup.floater";
      
      public static const OPTIONS_LIST_INCREASING_SIMBOLS:String = "rcl.optionslayer.paperPopup.dropIcons";
      
      public static const OPTIONS_LIST_DELAY_NOTIFICATION:String = "rcl.optionslayer.paperPopup.fieldLayerDelay";
      
      public static const OPTIONS_LIST_FULLSCREEN_ACTIVE:String = "rcl.optionslayer.paperPopup.fullscreen";
      
      public static const OPTIONS_LIST_RC_VERIFICATION:String = "rcl.optionslayer.paperPopup.rcVerification";
      
      public static const TOGGLE_AUTOMATIC_DECISION:String = "TOGGLE_AUTOMATIC_DECISION";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || OptionsMenuNavigationConstants)
      {
         TOGGLE_MUSIC = "TOGGLE_MUSIC";
         if(!_loc2_)
         {
            TOGGLE_SOUND = "TOGGLE_SOUND";
            if(!(_loc2_ && _loc2_))
            {
               TOGGLE_PERFORMACE = "TOGGLE_PERFORMACE";
               if(_loc1_)
               {
               }
               addr65:
               TOGGLE_ZOOM_OUT = "TOGGLE_ZOOM_OUT";
               if(_loc1_ || OptionsMenuNavigationConstants)
               {
                  addr82:
                  TOGGLE_BASES = "TOGGLE_BASES";
                  if(!_loc2_)
                  {
                     TOGGLE_ZOOM = "TOGGLE_ZOOM";
                     if(_loc2_)
                     {
                     }
                     addr149:
                     OPTIONS_LIST_RC_VERIFICATION = "rcl.optionslayer.paperPopup.rcVerification";
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr162);
                  }
                  OPTIONS_LIST_SPARSE_TRAFFIC = "rcl.optionslayer.paperPopup.lowCitizens";
                  if(_loc1_ || _loc1_)
                  {
                     OPTIONS_LIST_LOW_QUALITY_GRAPHICS = "rcl.optionslayer.paperPopup.lowGraphics";
                     if(_loc2_ && OptionsMenuNavigationConstants)
                     {
                     }
                     §§goto(addr122);
                  }
                  addr144:
                  OPTIONS_LIST_FULLSCREEN_ACTIVE = "rcl.optionslayer.paperPopup.fullscreen";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr149);
               }
               OPTIONS_LIST_INCREASING_TIPS = "rcl.optionslayer.paperPopup.floater";
               if(_loc1_ || _loc1_)
               {
                  addr122:
                  OPTIONS_LIST_INCREASING_SIMBOLS = "rcl.optionslayer.paperPopup.dropIcons";
                  if(_loc2_ && OptionsMenuNavigationConstants)
                  {
                  }
                  addr162:
                  return;
               }
            }
            OPTIONS_LIST_DELAY_NOTIFICATION = "rcl.optionslayer.paperPopup.fieldLayerDelay";
            if(!_loc2_)
            {
               §§goto(addr144);
            }
            §§goto(addr149);
         }
         TOGGLE_AUTOMATIC_DECISION = "TOGGLE_AUTOMATIC_DECISION";
         §§goto(addr149);
      }
      
      public static const TOGGLE_FULLSCREEN:String = "TOGGLE_FULLSCREEN";
      
      if(_loc1_)
      {
         TOGGLE_SETTINGS = "TOGGLE_SETTINGS";
         if(!(_loc2_ && _loc2_))
         {
            TOGGLE_ZOOM_IN = "TOGGLE_ZOOM_IN";
            if(_loc1_ || OptionsMenuNavigationConstants)
            {
               §§goto(addr65);
            }
         }
         §§goto(addr149);
      }
      §§goto(addr82);
      
      public function OptionsMenuNavigationConstants()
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

