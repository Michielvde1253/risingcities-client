package org.puremvc.as3.patterns.mediator
{
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.interfaces.INotifier;
   import org.puremvc.as3.patterns.observer.Notifier;
   
   public class Mediator extends Notifier implements IMediator, INotifier
   {
      public static const NAME:String = "Mediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "Mediator";
      }
      
      protected var viewComponent:Object;
      
      protected var mediatorName:String;
      
      public function Mediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            super();
            if(!(_loc4_ && Boolean(param2)))
            {
               §§push(this);
               if(_loc3_)
               {
                  §§push(param1);
                  if(!_loc4_)
                  {
                     addr77:
                     if(§§pop() == null)
                     {
                        §§push(NAME);
                        if(!(_loc4_ && _loc3_))
                        {
                           addr76:
                           §§push(§§pop());
                        }
                     }
                     §§pop().mediatorName = §§pop();
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
                  addr67:
                  §§goto(addr77);
               }
               §§push(param1);
               if(_loc3_ || Boolean(param2))
               {
                  §§push(§§pop());
                  if(_loc3_ || Boolean(param1))
                  {
                     §§goto(addr67);
                  }
                  §§goto(addr77);
               }
               §§goto(addr76);
            }
            §§goto(addr88);
         }
         this.viewComponent = param2;
         addr88:
      }
      
      public function listNotificationInterests() : Array
      {
         return [];
      }
      
      public function onRegister() : void
      {
      }
      
      public function onRemove() : void
      {
      }
      
      public function getViewComponent() : Object
      {
         return viewComponent;
      }
      
      public function handleNotification(param1:INotification) : void
      {
      }
      
      public function getMediatorName() : String
      {
         return mediatorName;
      }
      
      public function setViewComponent(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.viewComponent = param1;
         }
      }
   }
}

