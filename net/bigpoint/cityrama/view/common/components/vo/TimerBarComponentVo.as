package net.bigpoint.cityrama.view.common.components.vo
{
   public class TimerBarComponentVo
   {
      private var _cycleLength:Number = 0;
      
      private var _targetTime:Number = 0;
      
      private var _currentTime:Number = 0;
      
      private var _startTime:Number = 0;
      
      private var _userMayStart:Boolean = true;
      
      private var _waitingForStart:Boolean = false;
      
      public function TimerBarComponentVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      public function get currentTime() : Number
      {
         return this._currentTime;
      }
      
      public function set currentTime(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._currentTime = param1;
         }
      }
      
      public function get waitingForStart() : Boolean
      {
         return this._waitingForStart;
      }
      
      public function get timerRanOut() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._waitingForStart);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(false);
                     if(_loc1_ || Boolean(this))
                     {
                        return §§pop();
                     }
                  }
               }
            }
            §§goto(addr48);
         }
         addr48:
         this._currentTime >= this._targetTime;
         return §§pop();
      }
      
      public function get userMayStart() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr48);
         }
         §§push(true);
         if(!(_loc1_ && Boolean(this)))
         {
            addr48:
            §§push(this.waitingForStart);
            if(_loc2_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr51);
               }
               addr51:
               return §§pop();
               return this._userMayStart;
            }
         }
         §§goto(addr51);
      }
      
      public function get startTime() : Number
      {
         return this._startTime;
      }
      
      public function get targetTime() : Number
      {
         return this._targetTime;
      }
      
      public function get cycleLength() : Number
      {
         return this._cycleLength;
      }
      
      public function set waitingForStart(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._waitingForStart = param1;
         }
      }
      
      public function set startTime(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._startTime = param1;
         }
      }
      
      public function set cycleLength(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._cycleLength = param1;
         }
      }
      
      public function set userMayStart(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._userMayStart = param1;
         }
      }
      
      public function set targetTime(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._targetTime = param1;
         }
      }
   }
}

