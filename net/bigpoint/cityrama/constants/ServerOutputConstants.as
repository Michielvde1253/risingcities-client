package net.bigpoint.cityrama.constants
{
   public class ServerOutputConstants
   {
      public static const RESOURCE:String = "RESOURCE";
      
      public static const GOOD:String = "GOOD";
      
      public static const PERMISSION:String = "PLAYFIELD_ITEM_PERMISSION";
      
      public static const TAG:String = "TAG";
      
      public static const ASSIST:String = "ASSIST";
      
      public static const IMPROVEMENT:String = "PLAYFIELD_ITEM_IMPROVEMENT";
      
      public static const PLAYFIELD_ITEM:String = "PLAYFIELD_ITEM";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc2_)
      {
         RESOURCE = "RESOURCE";
         if(_loc1_ || ServerOutputConstants)
         {
            GOOD = "GOOD";
            if(_loc1_)
            {
               PERMISSION = "PLAYFIELD_ITEM_PERMISSION";
               if(_loc1_)
               {
                  TAG = "TAG";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            ASSIST = "ASSIST";
            if(_loc1_)
            {
            }
            §§goto(addr74);
         }
         IMPROVEMENT = "PLAYFIELD_ITEM_IMPROVEMENT";
         if(_loc2_)
         {
         }
         §§goto(addr74);
      }
      
      public static const BEHAVIOUR_TYPE:String = "BEHAVIOUR_TYPE";
      
      if(!_loc2_)
      {
         addr74:
         PLAYFIELD_ITEM = "PLAYFIELD_ITEM";
         §§goto(addr77);
      }
      addr77:
      
      public function ServerOutputConstants()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
   }
}

