package net.bigpoint.as3toolbox.pathwalkmanager.events
{
   import flash.events.Event;
   
   public class PathEvent extends Event
   {
      public static const DIRECTION_CHANGED:String = "directionChanged";
      
      public static const PATH_NOT_POSSIBLE:String = "pathNotPossible";
      
      public static const PATH_PAUSED:String = "pathPaused";
      
      public static const PATH_RESUMED:String = "pathResumed";
      
      public static const FRIEND_FOUND:String = "friendFound";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         DIRECTION_CHANGED = "directionChanged";
         if(_loc2_)
         {
         }
         §§goto(addr67);
      }
      
      public static const PATH_COMPLETE:String = "pathComplete";
      
      if(_loc1_)
      {
         PATH_NOT_POSSIBLE = "pathNotPossible";
         if(!_loc2_)
         {
            PATH_PAUSED = "pathPaused";
            if(_loc2_ && PathEvent)
            {
            }
         }
         PATH_RESUMED = "pathResumed";
         if(_loc2_)
         {
         }
         §§goto(addr64);
      }
      
      public static const PATH_FOUND:String = "pathFound";
      
      if(_loc1_)
      {
         addr64:
         FRIEND_FOUND = "friendFound";
         §§goto(addr67);
      }
      addr67:
      
      public function PathEvent(param1:String, param2:Boolean = false, param3:Boolean = true)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            super(param1,param2,param3);
         }
      }
      
      override public function clone() : Event
      {
         return new PathEvent(type,bubbles,cancelable);
      }
      
      override public function toString() : String
      {
         return formatToString("PathEvent","type","bubbles","cancelable","eventPhase");
      }
   }
}

