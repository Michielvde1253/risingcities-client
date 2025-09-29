package org.puremvc.as3.core
{
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.interfaces.IObserver;
   import org.puremvc.as3.interfaces.IView;
   import org.puremvc.as3.patterns.observer.Observer;
   
   public class View implements IView
   {
      protected static var instance:IView;
      
      protected const SINGLETON_MSG:String = "View Singleton already constructed!";
      
      protected var observerMap:Array;
      
      protected var mediatorMap:Array;
      
      public function View()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               if(instance != null)
               {
                  if(_loc1_)
                  {
                     throw Error(SINGLETON_MSG);
                  }
               }
               else
               {
                  instance = this;
                  if(_loc1_)
                  {
                     mediatorMap = new Array();
                     if(_loc1_ || _loc2_)
                     {
                        observerMap = new Array();
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     initializeView();
                  }
               }
            }
         }
      }
      
      public static function getInstance() : IView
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
                  if(_loc1_ || _loc2_)
                  {
                     instance = new View();
                  }
               }
            }
            §§goto(addr39);
         }
         addr39:
         instance;
         return §§pop();
      }
      
      public function removeObserver(param1:String, param2:Object) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:Array = observerMap[param1] as Array;
         var _loc4_:int = 0;
         while(true)
         {
            if(_loc4_ >= _loc3_.length)
            {
               if(_loc5_)
               {
               }
               §§goto(addr88);
            }
            §§push(Observer(_loc3_[_loc4_]).compareNotifyContext(param2));
            if(!(_loc5_ && Boolean(this)))
            {
               if(§§pop() == true)
               {
                  if(!_loc5_)
                  {
                     _loc3_.splice(_loc4_,1);
                     if(_loc6_ || Boolean(param1))
                     {
                     }
                     addr84:
                     §§push(delete observerMap[param1]);
                     break;
                  }
               }
               else
               {
                  _loc4_++;
                  if(_loc6_)
                  {
                     continue;
                  }
               }
            }
            break;
            if(_loc3_.length == 0)
            {
               if(_loc6_)
               {
                  §§goto(addr84);
               }
            }
            §§goto(addr88);
         }
         §§pop();
         addr88:
      }
      
      public function hasMediator(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(mediatorMap[param1] == null);
         if(_loc3_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function notifyObservers(param1:INotification) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:IObserver = null;
         var _loc5_:* = NaN;
         if(_loc6_)
         {
            §§push(observerMap);
            if(_loc6_ || Boolean(this))
            {
               §§push(param1.getName());
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  if(§§pop()[§§pop()] != null)
                  {
                  }
                  §§goto(addr187);
               }
               §§goto(addr49);
            }
            addr47:
            addr49:
            _loc2_ = §§pop()[§§pop()] as Array;
            _loc3_ = new Array();
            if(!(_loc7_ && Boolean(param1)))
            {
               _loc5_ = 0;
            }
            loop0:
            while(true)
            {
               §§push(_loc5_);
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  if(§§pop() >= _loc2_.length)
                  {
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        §§push(0);
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           _loc5_ = §§pop();
                           if(_loc6_ || Boolean(_loc2_))
                           {
                              while(true)
                              {
                                 §§push(_loc5_);
                                 break loop0;
                              }
                           }
                        }
                        break;
                     }
                     §§goto(addr187);
                  }
                  else
                  {
                     _loc4_ = _loc2_[_loc5_] as IObserver;
                     if(_loc6_)
                     {
                        _loc3_.push(_loc4_);
                        if(!_loc6_)
                        {
                           continue;
                        }
                     }
                     §§push(_loc5_);
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        §§push(§§pop() + 1);
                        if(_loc6_ || Boolean(param1))
                        {
                        }
                        addr108:
                        _loc5_ = §§pop();
                        continue;
                     }
                     §§goto(addr108);
                     §§push(§§pop());
                  }
               }
               break;
            }
            while(§§pop() < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_] as IObserver;
               _loc4_.notifyObserver(param1);
               if(_loc7_ && Boolean(this))
               {
                  continue;
               }
               §§push(_loc5_);
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§push(§§pop() + 1);
                  if(_loc6_)
                  {
                  }
                  addr182:
                  _loc5_ = §§pop();
                  continue;
               }
               §§goto(addr182);
               §§push(§§pop());
            }
            addr187:
            return;
            §§push(param1.getName());
         }
         §§goto(addr47);
         §§push(observerMap);
      }
      
      protected function initializeView() : void
      {
      }
      
      public function registerMediator(param1:IMediator) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:Observer = null;
         var _loc4_:* = NaN;
         if(_loc6_)
         {
            §§push(mediatorMap);
            if(!(_loc5_ && _loc2_))
            {
               §§push(param1.getMediatorName());
               if(!_loc5_)
               {
                  if(§§pop()[§§pop()] != null)
                  {
                     if(_loc6_ || Boolean(this))
                     {
                        return;
                     }
                  }
                  §§push(mediatorMap);
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(param1.getMediatorName());
                  }
               }
               §§pop()[§§pop()] = param1;
            }
            addr67:
            var _loc2_:Array = §§pop();
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               if(_loc2_.length > 0)
               {
               }
               param1.onRegister();
               return;
            }
            _loc3_ = new Observer(param1.handleNotification,param1);
            if(!_loc5_)
            {
               _loc4_ = 0;
            }
            loop0:
            while(true)
            {
               §§push(_loc4_);
               while(§§pop() < _loc2_.length)
               {
                  registerObserver(_loc2_[_loc4_],_loc3_);
                  if(!_loc6_)
                  {
                     break;
                  }
                  §§push(_loc4_);
                  if(!_loc5_)
                  {
                     §§push(§§pop() + 1);
                     if(!_loc5_)
                     {
                        §§push(§§pop());
                        if(_loc5_ && Boolean(this))
                        {
                           continue;
                        }
                     }
                  }
                  _loc4_ = §§pop();
                  if(_loc5_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  continue loop0;
               }
               §§goto(addr135);
            }
         }
         §§goto(addr67);
         §§push(param1.listNotificationInterests());
      }
      
      public function removeMediator(param1:String) : IMediator
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:Array = null;
         var _loc4_:* = NaN;
         var _loc2_:IMediator = mediatorMap[param1] as IMediator;
         if(_loc6_ || Boolean(this))
         {
            if(!_loc2_)
            {
            }
            return _loc2_;
         }
         _loc3_ = _loc2_.listNotificationInterests();
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            _loc4_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc4_);
            while(true)
            {
               if(§§pop() >= _loc3_.length)
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     break;
                  }
               }
               else
               {
                  removeObserver(_loc3_[_loc4_],_loc2_);
                  if(!_loc6_)
                  {
                     break;
                  }
                  §§push(_loc4_);
                  if(_loc5_)
                  {
                     continue;
                  }
                  §§push(§§pop() + 1);
                  if(_loc5_ && Boolean(_loc3_))
                  {
                     continue;
                  }
                  §§push(§§pop());
                  if(_loc5_)
                  {
                     continue;
                  }
                  _loc4_ = §§pop();
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     continue loop0;
                  }
               }
               §§goto(addr119);
            }
            delete mediatorMap[param1];
            if(_loc6_ || Boolean(this))
            {
               _loc2_.onRemove();
            }
            §§goto(addr119);
         }
      }
      
      public function registerObserver(param1:String, param2:IObserver) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:Array = observerMap[param1];
         if(_loc4_ || Boolean(_loc3_))
         {
            if(_loc3_)
            {
               if(_loc5_)
               {
               }
               addr41:
            }
            else
            {
               observerMap[param1] = [param2];
            }
            §§goto(addr47);
         }
         _loc3_.push(param2);
         if(_loc4_)
         {
            §§goto(addr41);
         }
         addr47:
      }
      
      public function retrieveMediator(param1:String) : IMediator
      {
         return mediatorMap[param1];
      }
   }
}

