package net.bigpoint.cityrama.model.game
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.interfaces.ITimerInterest;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class TimerProxy extends Proxy
   {
      public static const NAME:String = "TimerProxy";
      
      private static const TIMER_INTERVALL:int = 1000;
      
      private static const TIMER_RENDER_INTERVALL:int = 66;
      
      private static const TIMER_KEEPALIVE_INTERVALL:Number = 300000;
      
      private static var instance:TimerProxy;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || TimerProxy)
      {
         NAME = "TimerProxy";
         if(_loc1_)
         {
            TIMER_INTERVALL = 1000;
            if(!(_loc2_ && _loc1_))
            {
               TIMER_RENDER_INTERVALL = 1000 / 15;
               if(_loc2_ && _loc1_)
               {
               }
            }
         }
         TIMER_KEEPALIVE_INTERVALL = 300000;
      }
      
      private var _serverTimeStamp:Number = 0;
      
      private var _timer:Timer;
      
      private var _playfieldObjetcsProxy:PlayfieldObjectsProxy;
      
      private var _eventProxy:EventProxy;
      
      private var _serverUpdateTime:Number;
      
      private var _renderTimer:Timer;
      
      private var _keepAliveTimer:Timer;
      
      private var _eventTimer:Number = 0;
      
      private var _render:Boolean = true;
      
      private var _stopRenderTimer:Boolean;
      
      public function TimerProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._timer = new Timer(TimerProxy.TIMER_INTERVALL,0);
            if(!(_loc1_ && Boolean(this)))
            {
               this._timer.addEventListener(TimerEvent.TIMER,this.onTick);
               if(!(_loc1_ && _loc2_))
               {
                  this._timer.start();
                  if(!_loc1_)
                  {
                     this._renderTimer = new Timer(TimerProxy.TIMER_RENDER_INTERVALL,0);
                     if(_loc2_)
                     {
                     }
                  }
                  this._renderTimer.addEventListener(TimerEvent.TIMER,this.onRenderTick);
                  if(_loc2_)
                  {
                  }
                  addr100:
                  this._keepAliveTimer.addEventListener(TimerEvent.TIMER,this.onKeepaliveTick);
                  if(_loc2_ || _loc1_)
                  {
                     this._keepAliveTimer.start();
                  }
               }
               this._renderTimer.start();
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr100);
            }
            this._keepAliveTimer = new Timer(TimerProxy.TIMER_KEEPALIVE_INTERVALL,0);
            if(!_loc1_)
            {
               §§goto(addr100);
            }
         }
      }
      
      private function onKeepaliveTick(param1:TimerEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            facade.sendNotification(ApplicationNotificationConstants.SESSION_KEEPALIVE);
         }
      }
      
      private function onRenderTick(param1:TimerEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._render)
            {
               if(!_loc2_)
               {
                  facade.sendNotification(ApplicationNotificationConstants.RENDER_TICK);
               }
            }
         }
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ITimerInterest = null;
         if(!(_loc6_ && Boolean(this)))
         {
            var _loc3_:* = this;
            §§push(_loc3_._eventTimer);
            if(_loc5_ || Boolean(param1))
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(!_loc6_)
            {
               _loc3_._eventTimer = _loc4_;
            }
            if(!_loc6_)
            {
               §§push(this._playfieldObjetcsProxy);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§push(null);
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!_loc6_)
                        {
                           this._playfieldObjetcsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
                           if(_loc6_ && Boolean(param1))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr90);
               }
               addr89:
               addr90:
               if(§§pop() != §§pop())
               {
               }
               addr129:
               if(this._render)
               {
                  if(!_loc6_)
                  {
                     addr134:
                     facade.sendNotification(ApplicationNotificationConstants.TIMER_TICK,this.currentTimeStamp);
                  }
               }
               return;
               §§push(null);
            }
            §§goto(addr89);
            §§push(this._playfieldObjetcsProxy);
         }
         for each(_loc2_ in this._playfieldObjetcsProxy.timerList)
         {
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               _loc2_.tick(this.currentTimeStamp);
            }
         }
         if(!_loc6_)
         {
            §§goto(addr129);
         }
         §§goto(addr134);
      }
      
      public function set currentTimeStamp(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._serverUpdateTime = getTimer();
            if(!(_loc2_ && _loc2_))
            {
               this._serverTimeStamp = param1;
               if(_loc2_ && _loc3_)
               {
               }
            }
            sendNotification(ApplicationNotificationConstants.TIMESTAMP_SET);
         }
      }
      
      public function get currentTimeStamp() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._serverTimeStamp);
            if(!_loc1_)
            {
               §§push(§§pop());
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        §§pop();
                        if(!(_loc1_ && _loc1_))
                        {
                           §§push(this._serverUpdateTime);
                           if(_loc1_)
                           {
                           }
                           addr82:
                           return §§pop() + (getTimer() - this._serverUpdateTime);
                           addr76:
                        }
                     }
                  }
               }
               §§goto(addr64);
            }
            addr64:
            if(§§pop())
            {
               if(_loc2_)
               {
               }
            }
            return 0;
            §§push(§§pop());
         }
         §§push(this._serverTimeStamp);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr76);
         }
         §§goto(addr82);
      }
      
      public function get userTimeStamp() : Number
      {
         var _loc1_:Date = new Date();
         return _loc1_.time;
      }
      
      public function get eventTimer() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._eventProxy);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this._eventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr87);
               }
               §§push(this._eventProxy);
            }
            if(§§pop().runningEventQuest != null)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            addr87:
            return this._eventTimer;
         }
         return Math.floor((this._eventProxy.runningEventQuest.quests[0].config.runtimeFull - this._eventProxy.runningEventQuestTimeLeft) / 1000);
      }
      
      public function set eventTimer(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._eventTimer = param1;
         }
      }
      
      public function get render() : Boolean
      {
         return this._render;
      }
      
      public function set render(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._render = param1;
         }
      }
      
      public function set stopRenderTimer(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._stopRenderTimer = param1;
            if(_loc3_)
            {
               if(this._stopRenderTimer)
               {
                  if(!_loc2_)
                  {
                     this._renderTimer.stop();
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               else
               {
                  this._renderTimer.start();
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr69);
            }
            this._render = false;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr69);
         }
         this._render = true;
         addr69:
      }
      
      public function get stopRenderTimer() : Boolean
      {
         return this._stopRenderTimer;
      }
   }
}

