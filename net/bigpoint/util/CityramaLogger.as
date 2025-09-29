package net.bigpoint.util
{
   import mx.logging.ILogger;
   import mx.logging.Log;
   
   public class CityramaLogger
   {
      private static var _logger:ILogger;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         _logger = Log.getLogger("Main");
         if(_loc2_)
         {
         }
         §§goto(addr31);
      }
      
      private static var init:Boolean = false;
      
      addr31:
      
      public function CityramaLogger()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      public static function get logger() : ILogger
      {
         return _logger;
      }
      
      public static function generatesSpaces(param1:int) : String
      {
         return "";
      }
   }
}

