package net.bigpoint.cityrama.init.preloader
{
   public class PreloaderProgressSingleton
   {
      private static var _instance:PreloaderProgressSingleton;
      
      public static const STATE_POINTER_SWFLOADING_PROGRESS:uint = 0;
      
      public static const STATE_POINTER_SWFLOADING_COMPLETE:uint = 1;
      
      public static const STATE_POINTER_LOCALE_FILES_LOADED:uint = 2;
      
      public static const STATE_POINTER_SOCKET_CONNECTED:uint = 4;
      
      public static const STATE_POINTER_SOCKET_ERROR:uint = 5;
      
      public static const STATE_POINTER_SERVER_LOGIN_SUCESS:uint = 6;
      
      public static const STATE_POINTER_FIELD_BUILD_STARTED:uint = 7;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && PreloaderProgressSingleton))
      {
         STATE_POINTER_SWFLOADING_PROGRESS = 0;
         if(!_loc2_)
         {
            STATE_POINTER_SWFLOADING_COMPLETE = 1;
            if(_loc1_ || PreloaderProgressSingleton)
            {
               STATE_POINTER_LOCALE_FILES_LOADED = 2;
               if(_loc2_ && PreloaderProgressSingleton)
               {
               }
            }
            addr62:
            STATE_POINTER_SOCKET_CONNECTED = 4;
            if(!(_loc2_ && PreloaderProgressSingleton))
            {
               addr79:
               STATE_POINTER_SOCKET_ERROR = 5;
               if(_loc1_ || PreloaderProgressSingleton)
               {
               }
               §§goto(addr97);
            }
            STATE_POINTER_SERVER_LOGIN_SUCESS = 6;
            if(_loc1_)
            {
            }
            §§goto(addr97);
         }
         STATE_POINTER_FIELD_BUILD_STARTED = 7;
         addr97:
         return;
      }
      
      public static const STATE_POINTER_CONNECT_PHP:uint = 3;
      
      if(_loc1_ || _loc1_)
      {
         §§goto(addr62);
      }
      §§goto(addr79);
      
      private var _states:Vector.<Boolean>;
      
      public function PreloaderProgressSingleton()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr27);
         }
         this._states = new Vector.<Boolean>(8,true);
         addr27:
      }
      
      public static function get instance() : PreloaderProgressSingleton
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(_instance);
            if(_loc2_ || PreloaderProgressSingleton)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr44:
               §§push(_instance);
            }
            return §§pop();
         }
         _instance = new PreloaderProgressSingleton();
         §§goto(addr44);
      }
      
      public static function kill() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            _instance = null;
         }
      }
      
      public function setProgress(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._states[param1] = true;
         }
      }
      
      public function get state() : int
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:* = false;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:* = this._states;
         for each(_loc3_ in _loc4_)
         {
            §§push(_loc3_);
            if(_loc5_ || Boolean(this))
            {
               _loc2_ = §§pop();
               addr70:
               if(!_loc6_)
               {
                  §§push(_loc2_);
               }
               continue;
            }
            if(!§§pop())
            {
               return _loc1_;
            }
            if(!(_loc6_ && Boolean(_loc1_)))
            {
               _loc1_++;
               if(_loc6_ && Boolean(this))
               {
                  continue;
               }
            }
            §§goto(addr70);
         }
         return _loc1_;
      }
   }
}

