package eDpLib.events
{
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   
   public class ProxyEvent extends Event
   {
      public var proxy:IEventDispatcher;
      
      public var proxyTarget:IEventDispatcher;
      
      public var targetEvent:Event;
      
      public function ProxyEvent(param1:IEventDispatcher, param2:Event)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            super(param2.type,param2.bubbles,param2.cancelable);
            if(_loc3_)
            {
            }
            §§goto(addr85);
         }
         this.proxy = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this);
            if(!(_loc3_ && Boolean(this)))
            {
               addr77:
               if(!Object(param1).hasOwnProperty("proxyTarget"))
               {
                  §§push(null);
               }
               §§pop().proxyTarget = §§pop();
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr85);
               }
            }
            §§goto(addr77);
            §§push(Object(param1).proxyTarget);
         }
         addr85:
         this.targetEvent = param2;
      }
      
      override public function get target() : Object
      {
         return this.proxy;
      }
      
      override public function clone() : Event
      {
         return new ProxyEvent(this.proxy,this.targetEvent);
      }
   }
}

