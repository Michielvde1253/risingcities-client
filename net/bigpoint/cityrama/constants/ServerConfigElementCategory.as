package net.bigpoint.cityrama.constants
{
   public class ServerConfigElementCategory
   {
      public static const GOOD:String = "GOOD";
      
      public static const PLAYFIELD_ITEM_PERMISSION:String = "PLAYFIELD_ITEM_PERMISSION";
      
      public static const RESOURCE:String = "RESOURCE";
      
      public static const PLAYFIELD_ITEM_IMPROVEMENT:String = "PLAYFIELD_ITEM_IMPROVEMENT";
      
      public static const PLAYFIELD_ITEM:String = "PLAYFIELD_ITEM";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         GOOD = "GOOD";
         if(_loc1_)
         {
            PLAYFIELD_ITEM_PERMISSION = "PLAYFIELD_ITEM_PERMISSION";
            if(_loc2_ && _loc1_)
            {
            }
            addr54:
            PLAYFIELD_ITEM_IMPROVEMENT = "PLAYFIELD_ITEM_IMPROVEMENT";
            if(!_loc2_)
            {
               addr59:
               PLAYFIELD_ITEM = "PLAYFIELD_ITEM";
            }
         }
         RESOURCE = "RESOURCE";
         if(!_loc2_)
         {
            §§goto(addr54);
         }
         §§goto(addr59);
      }
      
      public function ServerConfigElementCategory()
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

