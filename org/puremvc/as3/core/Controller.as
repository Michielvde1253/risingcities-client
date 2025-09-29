package org.puremvc.as3.core
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.IController;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.interfaces.IView;
   import org.puremvc.as3.patterns.observer.Observer;
   
   public class Controller implements IController
   {
      protected static var instance:IController;
      
      protected var commandMap:Array;
      
      protected var view:IView;
      
      protected const SINGLETON_MSG:String = "Controller Singleton already constructed!";
      
      public function Controller()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
               if(instance != null)
               {
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               addr71:
               initializeController();
               §§goto(addr73);
            }
            instance = this;
            if(_loc2_)
            {
               commandMap = new Array();
               if(_loc2_)
               {
               }
               addr73:
               return;
            }
            §§goto(addr71);
         }
         throw Error(SINGLETON_MSG);
      }
      
      public static function getInstance() : IController
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(instance);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr26:
               §§push(instance);
            }
            return §§pop();
         }
         instance = new Controller();
         §§goto(addr26);
      }
      
      public function removeCommand(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(hasCommand(param1))
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr43);
         }
         view.removeObserver(param1,this);
         if(!_loc3_)
         {
            commandMap[param1] = null;
         }
         addr43:
      }
      
      public function registerCommand(param1:String, param2:Class) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(commandMap);
            if(_loc4_ || _loc3_)
            {
               §§goto(addr67);
            }
            addr67:
            §§push(param1);
            if(_loc4_)
            {
               if(§§pop()[§§pop()] == null)
               {
                  if(_loc3_ && Boolean(param2))
                  {
                  }
               }
               addr65:
               §§push(commandMap);
            }
            §§pop()[§§pop()] = param2;
            return;
            §§push(param1);
         }
         view.registerObserver(param1,new Observer(executeCommand,this));
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr65);
         }
         §§goto(addr67);
      }
      
      protected function initializeController() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            view = View.getInstance();
         }
      }
      
      public function hasCommand(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(commandMap[param1] == null);
         if(!_loc3_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function executeCommand(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Class = commandMap[param1.getName()];
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ == null)
            {
               if(_loc5_)
               {
               }
            }
            var _loc3_:ICommand = new _loc2_();
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               _loc3_.execute(param1);
            }
            return;
         }
      }
   }
}

