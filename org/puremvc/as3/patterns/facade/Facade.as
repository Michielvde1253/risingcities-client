package org.puremvc.as3.patterns.facade
{
   import org.puremvc.as3.core.Controller;
   import org.puremvc.as3.core.Model;
   import org.puremvc.as3.core.View;
   import org.puremvc.as3.interfaces.IController;
   import org.puremvc.as3.interfaces.IFacade;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.IModel;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.interfaces.IView;
   import org.puremvc.as3.patterns.observer.Notification;
   
   public class Facade implements IFacade
   {
      protected static var instance:IFacade;
      
      protected const SINGLETON_MSG:String = "Facade Singleton already constructed!";
      
      protected var controller:IController;
      
      protected var view:IView;
      
      protected var model:IModel;
      
      public function Facade()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr67);
         }
         if(instance != null)
         {
            if(!(_loc1_ && _loc1_))
            {
               throw Error(SINGLETON_MSG);
            }
         }
         instance = this;
         if(!(_loc1_ && _loc2_))
         {
            initializeFacade();
         }
         addr67:
      }
      
      public static function getInstance() : IFacade
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(instance);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                     instance = new Facade();
                  }
               }
            }
            §§goto(addr27);
         }
         addr27:
         instance;
         return §§pop();
      }
      
      public function removeProxy(param1:String) : IProxy
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:IProxy = null;
         if(_loc3_ || Boolean(this))
         {
            §§push(model);
            if(_loc3_ || Boolean(_loc2_))
            {
               if(§§pop() != null)
               {
               }
               §§goto(addr45);
            }
            §§goto(addr41);
         }
         addr41:
         _loc2_ = §§pop().removeProxy(param1);
         addr45:
         model;
         return _loc2_;
      }
      
      public function registerProxy(param1:IProxy) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            model.registerProxy(param1);
         }
      }
      
      protected function initializeController() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(controller != null)
            {
               if(_loc2_ || Boolean(this))
               {
                  return;
               }
            }
            controller = Controller.getInstance();
         }
      }
      
      protected function initializeFacade() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            initializeModel();
            if(_loc2_)
            {
               initializeController();
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr31);
         }
         initializeView();
         addr31:
      }
      
      public function retrieveProxy(param1:String) : IProxy
      {
         return model.retrieveProxy(param1);
      }
      
      public function sendNotification(param1:String, param2:Object = null, param3:String = null) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param2)))
         {
            notifyObservers(new Notification(param1,param2,param3));
         }
      }
      
      public function notifyObservers(param1:INotification) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            §§push(view);
            if(_loc2_ || _loc3_)
            {
               if(§§pop() != null)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(view);
                  }
               }
            }
            §§pop().notifyObservers(param1);
         }
      }
      
      protected function initializeView() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(view != null)
            {
               if(_loc1_)
               {
                  return;
               }
            }
         }
         view = View.getInstance();
      }
      
      public function retrieveMediator(param1:String) : IMediator
      {
         return view.retrieveMediator(param1) as IMediator;
      }
      
      public function removeMediator(param1:String) : IMediator
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:IMediator = null;
         if(_loc3_)
         {
            §§push(view);
            if(!_loc4_)
            {
               if(§§pop() != null)
               {
               }
               §§goto(addr28);
            }
            §§goto(addr24);
         }
         addr24:
         _loc2_ = §§pop().removeMediator(param1);
         addr28:
         view;
         return _loc2_;
      }
      
      public function hasCommand(param1:String) : Boolean
      {
         return controller.hasCommand(param1);
      }
      
      public function removeCommand(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            controller.removeCommand(param1);
         }
      }
      
      public function registerCommand(param1:String, param2:Class) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param2))
         {
            controller.registerCommand(param1,param2);
         }
      }
      
      public function hasMediator(param1:String) : Boolean
      {
         return view.hasMediator(param1);
      }
      
      public function registerMediator(param1:IMediator) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(view);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop() != null)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr43);
            }
            §§goto(addr41);
         }
         addr41:
         §§pop().registerMediator(param1);
         addr43:
         view;
      }
      
      protected function initializeModel() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(model != null)
            {
               if(_loc1_ || _loc2_)
               {
                  return;
               }
            }
            §§goto(addr44);
         }
         model = Model.getInstance();
         addr44:
      }
      
      public function hasProxy(param1:String) : Boolean
      {
         return model.hasProxy(param1);
      }
   }
}

