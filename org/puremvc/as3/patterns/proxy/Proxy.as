package org.puremvc.as3.patterns.proxy
{
   import org.puremvc.as3.interfaces.INotifier;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.observer.Notifier;
   
   public class Proxy extends Notifier implements IProxy, INotifier
   {
      public static var NAME:String = "Proxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         NAME = "Proxy";
      }
      
      protected var data:Object;
      
      protected var proxyName:String;
      
      public function Proxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param2))
         {
            super();
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(this);
               if(!_loc3_)
               {
                  §§push(param1);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr78);
                  }
                  §§goto(addr73);
               }
               §§push(param1);
               if(!(_loc3_ && Boolean(param2)))
               {
                  §§push(§§pop());
                  if(!(_loc3_ && Boolean(param2)))
                  {
                     addr73:
                     §§goto(addr78);
                  }
               }
               else
               {
                  §§goto(addr77);
               }
               addr78:
               if(§§pop() == null)
               {
                  §§push(NAME);
                  if(!_loc3_)
                  {
                     addr77:
                     §§push(§§pop());
                  }
               }
               §§pop().proxyName = §§pop();
               if(_loc4_)
               {
               }
               §§goto(addr91);
            }
         }
         if(param2 != null)
         {
            if(_loc4_ || _loc3_)
            {
               addr91:
               setData(param2);
               return;
            }
         }
         §§goto(addr78);
      }
      
      public function getData() : Object
      {
         return data;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.data = param1;
         }
      }
      
      public function onRegister() : void
      {
      }
      
      public function getProxyName() : String
      {
         return proxyName;
      }
      
      public function onRemove() : void
      {
      }
   }
}

