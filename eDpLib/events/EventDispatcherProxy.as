package eDpLib.events
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.FocusEvent;
   import flash.events.IEventDispatcher;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class EventDispatcherProxy implements IEventDispatcher, IEventDispatcherProxy
   {
      private var _proxyTarget:IEventDispatcher;
      
      private var _proxy:IEventDispatcher;
      
      private var listenerHashTable:Object;
      
      protected var interceptedEventHash:Dictionary;
      
      public var deleteQueueAfterUpdate:Boolean = true;
      
      private var _proxyTargetListenerQueue:Array;
      
      private var eventDispatcher:EventDispatcher;
      
      public function EventDispatcherProxy()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.listenerHashTable = {};
            if(_loc2_)
            {
               this.interceptedEventHash = new Dictionary(true);
               if(_loc2_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr76);
         }
         this._proxyTargetListenerQueue = [];
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr76);
         }
         this.proxy = this;
         if(_loc2_ || Boolean(this))
         {
            addr76:
            this.interceptedEventTypes = this.generateEventTypes();
            §§goto(addr80);
         }
         addr80:
      }
      
      public function get proxyTarget() : IEventDispatcher
      {
         return this._proxyTarget;
      }
      
      public function set proxyTarget(param1:IEventDispatcher) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._proxyTarget != param1)
            {
               if(!(_loc2_ && _loc3_))
               {
                  this._proxyTarget = param1;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         this.updateProxyListeners();
         addr46:
      }
      
      public function get proxy() : IEventDispatcher
      {
         return this._proxy;
      }
      
      public function set proxy(param1:IEventDispatcher) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._proxy != param1)
            {
               if(_loc3_)
               {
                  this._proxy = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr40);
         }
         this.eventDispatcher = new EventDispatcher(this._proxy);
         addr40:
      }
      
      private function setListenerHashProperty(param1:String, param2:Function) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:ListenerHash = null;
         if(_loc4_)
         {
            if(this.listenerHashTable.hasOwnProperty(param1))
            {
               _loc3_ = ListenerHash(this.listenerHashTable[param1]);
               if(!(_loc5_ && Boolean(param1)))
               {
                  _loc3_.addListener(param2);
               }
            }
            §§goto(addr77);
         }
         _loc3_ = new ListenerHash();
         if(!_loc5_)
         {
            _loc3_.addListener(param2);
            if(_loc4_ || Boolean(param2))
            {
            }
            §§goto(addr58);
         }
         this.listenerHashTable[param1] = _loc3_;
         addr58:
         addr77:
      }
      
      private function hasListenerHashProperty(param1:String) : Boolean
      {
         return this.listenerHashTable.hasOwnProperty(param1);
      }
      
      private function getListenersForEventType(param1:String) : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this.listenerHashTable.hasOwnProperty(param1))
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            return [];
         }
         return ListenerHash(this.listenerHashTable[param1]).listeners;
      }
      
      private function removeListenerHashProperty(param1:String, param2:Function) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:ListenerHash = null;
         if(_loc5_)
         {
            if(!this.listenerHashTable.hasOwnProperty(param1))
            {
            }
            §§goto(addr65);
         }
         _loc3_ = ListenerHash(this.listenerHashTable[param1]);
         if(_loc5_ || Boolean(param2))
         {
            _loc3_.removeListener(param2);
            if(_loc4_ && Boolean(this))
            {
               addr65:
               return false;
            }
         }
         return true;
      }
      
      public function get interceptedEventTypes() : Array
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         var _loc1_:Array = [];
         for(_loc2_ in this.interceptedEventHash)
         {
            if(_loc5_)
            {
               _loc1_.push(this.interceptedEventHash[_loc2_]);
            }
         }
         return _loc1_;
      }
      
      public function set interceptedEventTypes(param1:Array) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:String = null;
         var _loc2_:Dictionary = new Dictionary(true);
         for each(_loc3_ in param1)
         {
            if(!_loc6_)
            {
               _loc2_[_loc3_] = _loc3_;
            }
         }
         if(!_loc6_)
         {
            this.interceptedEventHash = _loc2_;
         }
      }
      
      protected function generateEventTypes() : Array
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Array = [];
         if(_loc2_ || _loc3_)
         {
            _loc1_.push(Event.ADDED,Event.ADDED_TO_STAGE,Event.ENTER_FRAME,Event.REMOVED,Event.REMOVED_FROM_STAGE,Event.RENDER,Event.TAB_CHILDREN_CHANGE,Event.TAB_ENABLED_CHANGE,Event.TAB_INDEX_CHANGE,FocusEvent.FOCUS_IN,FocusEvent.FOCUS_OUT,FocusEvent.KEY_FOCUS_CHANGE,FocusEvent.MOUSE_FOCUS_CHANGE,MouseEvent.CLICK,MouseEvent.DOUBLE_CLICK,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_MOVE,MouseEvent.MOUSE_OUT,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_WHEEL,MouseEvent.ROLL_OUT,MouseEvent.ROLL_OVER,KeyboardEvent.KEY_DOWN,KeyboardEvent.KEY_UP);
         }
         return _loc1_;
      }
      
      private function checkForInteceptedEventType(param1:String) : Boolean
      {
         return this.interceptedEventHash.hasOwnProperty(param1);
      }
      
      protected function eventDelegateFunction(param1:Event) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:Function = null;
         var _loc4_:Array = null;
         if(!_loc8_)
         {
            param1.stopImmediatePropagation();
         }
         var _loc2_:ProxyEvent = new ProxyEvent(this.proxy,param1);
         if(!_loc8_)
         {
            _loc2_.proxyTarget = this.proxyTarget;
            if(!(_loc8_ && Boolean(param1)))
            {
               if(this.hasListenerHashProperty(param1.type))
               {
               }
               §§goto(addr90);
            }
         }
         _loc4_ = this.getListenersForEventType(param1.type);
         for each(_loc3_ in _loc4_)
         {
            if(_loc7_)
            {
               _loc3_.call(this,_loc2_);
            }
         }
         addr90:
      }
      
      protected function updateProxyListeners() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:Object = null;
         for each(_loc1_ in this._proxyTargetListenerQueue)
         {
            if(!_loc4_)
            {
               this.proxyTarget.addEventListener(_loc1_.type,this.eventDelegateFunction,_loc1_.useCapture,_loc1_.priority,_loc1_.useWeakReference);
            }
         }
         if(_loc5_ || Boolean(_loc1_))
         {
            if(this.deleteQueueAfterUpdate)
            {
               if(!_loc4_)
               {
                  this._proxyTargetListenerQueue = [];
               }
            }
         }
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this.checkForInteceptedEventType(param1));
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     if(this.proxyTarget)
                     {
                        if(_loc3_)
                        {
                           return this.proxyTarget.hasEventListener(param1);
                        }
                     }
                     return false;
                  }
               }
            }
         }
         return this.eventDispatcher.hasEventListener(param1);
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(this.checkForInteceptedEventType(param1));
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(this.proxyTarget)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     return false;
                  }
               }
               else
               {
                  return this.eventDispatcher.willTrigger(param1);
               }
            }
         }
         return this.proxyTarget.willTrigger(param1);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc6_:Object = null;
         if(!_loc7_)
         {
            if(this.checkForInteceptedEventType(param1))
            {
               if(!_loc7_)
               {
                  this.setListenerHashProperty(param1,param2);
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     if(this.proxyTarget)
                     {
                        if(_loc7_)
                        {
                        }
                     }
                     else
                     {
                        _loc6_ = {
                           "type":param1,
                           "useCapture":param3,
                           "priority":param4,
                           "useWeakReference":param5
                        };
                        if(_loc8_)
                        {
                           this._proxyTargetListenerQueue.push(_loc6_);
                        }
                     }
                     addr89:
                  }
               }
               this.proxyTarget.addEventListener(param1,this.eventDelegateFunction,param3,param4,param5);
               if(_loc8_ || Boolean(this))
               {
               }
            }
            else
            {
               this.eventDispatcher.addEventListener(param1,param2,param3,param4,param5);
            }
            return;
         }
         §§goto(addr89);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:Object = null;
         var _loc5_:* = 0;
         var _loc6_:uint = 0;
         if(_loc7_ || param3)
         {
            §§push(this.checkForInteceptedEventType(param1));
            if(!(_loc8_ && Boolean(this)))
            {
               if(§§pop())
               {
                  addr71:
                  if(!_loc8_)
                  {
                     §§push(this.hasListenerHashProperty(param1));
                  }
                  _loc6_ = this._proxyTargetListenerQueue.length;
               }
               else
               {
                  this.eventDispatcher.removeEventListener(param1,param2,param3);
               }
               §§goto(addr140);
            }
            if(§§pop())
            {
               if(_loc7_ || Boolean(this))
               {
                  this.removeListenerHashProperty(param1,param2);
                  if(_loc7_)
                  {
                  }
                  §§goto(addr71);
               }
               if(!this.proxyTarget)
               {
                  if(_loc7_)
                  {
                     §§goto(addr71);
                  }
               }
            }
            §§goto(addr133);
         }
         while(_loc5_ < _loc6_)
         {
            _loc4_ = this._proxyTargetListenerQueue[_loc5_];
            if(_loc4_.type == param1)
            {
               if(!(_loc8_ && param3))
               {
                  this._proxyTargetListenerQueue.splice(_loc5_,1);
                  if(_loc7_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
            else
            {
               §§push(_loc5_);
               if(!_loc8_)
               {
                  §§push(uint(§§pop() + 1));
               }
               _loc5_ = §§pop();
            }
         }
         if(!(_loc8_ && Boolean(param1)))
         {
            addr133:
            §§goto(addr140);
         }
         addr140:
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(param1.bubbles);
            if(!_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr58);
            }
            §§pop();
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr61);
         }
         §§push(this.checkForInteceptedEventType(param1.type));
         if(!(_loc3_ && _loc3_))
         {
            §§push(§§pop());
         }
         addr58:
         if(§§pop())
         {
            if(_loc2_)
            {
               addr61:
               return this.proxyTarget.dispatchEvent(new ProxyEvent(this,param1));
            }
         }
         return this.eventDispatcher.dispatchEvent(param1);
      }
   }
}

