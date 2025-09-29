package net.bigpoint.cityrama.view.citysquare.ui.vo
{
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   
   public class EventSelectionVo
   {
      public static const STATE_RUNNING:String = "STATE_RUNNING";
      
      public static const STATE_AVAILABLE:String = "STATE_AVAILABLE";
      
      public static const EMPTY_SLOT:String = "EMPTY_SLOT";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         STATE_RUNNING = "STATE_RUNNING";
         if(_loc2_ || _loc2_)
         {
            STATE_AVAILABLE = "STATE_AVAILABLE";
            if(_loc1_)
            {
            }
            §§goto(addr89);
         }
      }
      
      public static const STATE_UPCOMING:String = "STATE_UPCOMING";
      
      if(_loc2_)
      {
         EMPTY_SLOT = "EMPTY_SLOT";
         if(_loc1_ && _loc1_)
         {
         }
         §§goto(addr89);
      }
      
      private static const stateValidation:Vector.<String> = new <String>[STATE_RUNNING,STATE_AVAILABLE,STATE_UPCOMING,EMPTY_SLOT];
      
      addr89:
      
      private var _state:String;
      
      private var _configId:Number;
      
      private var _gfxPackId:Number;
      
      private var _localePackId:String;
      
      private var _remainingTime:Number;
      
      private var _originalTime:Number;
      
      private var _currentProgress:Number;
      
      public function EventSelectionVo(param1:String, param2:Number, param3:int, param4:String, param5:Number, param6:Number, param7:Number)
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         if(_loc9_)
         {
            super();
            if(!_loc8_)
            {
               this._state = param1;
               if(_loc9_)
               {
                  this._configId = param2;
                  if(!(_loc8_ && Boolean(param2)))
                  {
                     this._gfxPackId = param3;
                     if(!_loc8_)
                     {
                        this._localePackId = param4;
                        if(_loc8_)
                        {
                        }
                     }
                  }
                  this._remainingTime = param6;
                  if(_loc9_)
                  {
                  }
               }
            }
            this._originalTime = param5;
            if(_loc9_)
            {
               this._currentProgress = param7;
               if(_loc8_)
               {
               }
               §§goto(addr82);
            }
            §§goto(addr93);
         }
         if(stateValidation.indexOf(this._state) == -1)
         {
            if(_loc9_)
            {
               addr82:
               §§push(§§findproperty(RamaCityError));
               §§push(this + "illegal state: ");
               if(_loc9_)
               {
                  §§push(§§pop() + this._state);
               }
               throw new §§pop().RamaCityError(§§pop());
            }
         }
         addr93:
      }
      
      public function get currentProgress() : Number
      {
         return this._currentProgress;
      }
      
      public function get remainingTime() : Number
      {
         return this._remainingTime;
      }
      
      public function get localePackId() : String
      {
         return this._localePackId;
      }
      
      public function get gfxPackId() : Number
      {
         return this._gfxPackId;
      }
      
      public function get state() : String
      {
         return this._state;
      }
      
      public function get configId() : Number
      {
         return this._configId;
      }
      
      public function get originalTime() : Number
      {
         return this._originalTime;
      }
      
      public function set remainingTime(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._remainingTime = param1;
         }
      }
   }
}

