package org.puremvc.as3.patterns.observer
{
   import org.puremvc.as3.interfaces.IFacade;
   import org.puremvc.as3.interfaces.INotifier;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class Notifier implements INotifier
   {
      protected var facade:IFacade;
      
      public function Notifier()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            facade = Facade.getInstance();
            if(_loc2_)
            {
            }
            §§goto(addr24);
         }
         super();
         addr24:
      }
      
      public function sendNotification(param1:String, param2:Object = null, param3:String = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param2)))
         {
            facade.sendNotification(param1,param2,param3);
         }
      }
   }
}

