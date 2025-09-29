package net.bigpoint.cityrama.view.preloader
{
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.init.SystemManager;
   import net.bigpoint.cityrama.init.preloader.PreloaderView;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PreloaderMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "PreloaderMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "PreloaderMediator";
      }
      
      private var _preloaderPlayed:Boolean;
      
      private var _preloadServiceLoaded:Boolean;
      
      public function PreloaderMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
            if(!(_loc4_ && Boolean(param2)))
            {
               SystemManager.rawStage.addEventListener(Event.RESIZE,this.resizeEventHandler,false,0,true);
            }
         }
      }
      
      private function resizeEventHandler(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(_loc4_)
         {
            §§push(this.preloader);
            if(!_loc5_)
            {
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     §§push(Math.round((SystemManager.rawStage.stageWidth - this.preloader.width) / 2));
                     if(_loc4_ || Boolean(param1))
                     {
                        _loc2_ = §§pop();
                        if(_loc4_)
                        {
                        }
                        addr82:
                        §§push(this.preloader);
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§push(_loc2_);
                           if(!_loc5_)
                           {
                              §§pop().x = §§pop();
                              if(_loc4_)
                              {
                              }
                           }
                           addr100:
                           §§pop().y = §§pop();
                        }
                     }
                     addr67:
                     _loc3_ = §§pop();
                     if(_loc4_ || Boolean(param1))
                     {
                        §§goto(addr82);
                     }
                  }
                  §§goto(addr67);
                  §§push(Math.round((SystemManager.rawStage.stageHeight - this.preloader.height) / 2));
               }
               return;
            }
            addr99:
            §§goto(addr100);
            §§push(_loc3_);
         }
         §§goto(addr99);
         §§push(this.preloader);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.onRegister();
            if(_loc1_)
            {
               this.preloader.addEventListener(ApplicationNotificationConstants.PRELOADER_VIEW_ANIMATION_COMPLETE,this.onPreloaderViewed);
            }
         }
      }
      
      private function onPreloaderViewed(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            param1.stopPropagation();
            if(_loc3_)
            {
            }
            §§goto(addr53);
         }
         this.preloader.removeEventListener(ApplicationNotificationConstants.PRELOADER_VIEW_ANIMATION_COMPLETE,this.onPreloaderViewed);
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr53);
         }
         addr53:
         this._preloaderPlayed = true;
         if(_loc3_ || _loc2_)
         {
            this.checkContinuation();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.FILE_PRELOAD_SERVICE_PROGRESS,ApplicationNotificationConstants.FILE_PRELOAD_SERVICE_LOADED,ServerNotificationConstants.SERVER_MESSAGE_PROGRESS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(_loc4_ || Boolean(param1))
         {
            §§push(ServerNotificationConstants.SERVER_MESSAGE_PROGRESS);
            if(_loc4_ || Boolean(param1))
            {
               §§push(_loc2_);
               if(!(_loc3_ && _loc3_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.FILE_PRELOAD_SERVICE_PROGRESS);
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     addr185:
                     if(§§pop() !== _loc2_)
                     {
                        §§push(3);
                     }
                  }
                  §§goto(addr200);
                  if(_loc4_ || Boolean(param1))
                  {
                     addr195:
                  }
                  §§goto(addr200);
               }
               addr169:
               if(§§pop() === §§pop())
               {
                  if(_loc4_)
                  {
                     §§push(1);
                     if(_loc3_)
                     {
                        §§goto(addr195);
                     }
                  }
                  §§goto(addr200);
               }
               else
               {
                  §§goto(addr185);
                  §§push(ApplicationNotificationConstants.FILE_PRELOAD_SERVICE_LOADED);
               }
               §§goto(addr187);
            }
            §§push(_loc2_);
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr169);
            }
            §§goto(addr185);
         }
         §§push(0);
         if(_loc3_)
         {
         }
         addr200:
         switch(§§pop())
         {
            case 0:
               §§push(this.preloader);
               if(_loc4_)
               {
                  §§push(PreloaderView.STATE_LOAD_SERVER_MESSAGE);
                  if(_loc4_)
                  {
                     §§pop().preloadState = §§pop();
                     addr90:
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        addr78:
                        §§push(this.preloader);
                        if(!(_loc4_ || Boolean(this)))
                        {
                           addr54:
                           §§push(PreloaderView.STATE_PRELOAD_ASSETS);
                        }
                        break;
                     }
                     SystemManager.rawStage.removeEventListener(Event.RESIZE,this.resizeEventHandler);
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        addr111:
                        this.checkContinuation();
                        if(_loc3_)
                        {
                        }
                     }
                     break;
                  }
                  §§pop().preloadState = §§pop();
                  if(_loc4_ || Boolean(this))
                  {
                     addr66:
                     this.preloader.setProgress(param1.getBody() as Number);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr78);
                     }
                     else
                     {
                        §§goto(addr90);
                     }
                  }
                  §§goto(addr90);
               }
               §§pop().setProgress(param1.getBody() as Number);
               if(_loc4_)
               {
                  break;
               }
               §§goto(addr78);
               break;
            case 1:
               §§push(this.preloader);
               if(_loc4_)
               {
                  §§goto(addr54);
               }
               §§goto(addr66);
            case 2:
               this._preloadServiceLoaded = true;
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr90);
               }
               §§goto(addr111);
         }
      }
      
      private function checkContinuation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._preloaderPlayed);
            if(_loc1_ || _loc1_)
            {
               §§push(§§pop());
               if(_loc1_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop();
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(this._preloadServiceLoaded);
                           if(_loc2_)
                           {
                           }
                        }
                        addr81:
                        sendNotification(ApplicationNotificationConstants.PRELOADER_VIEW_ANIMATION_COMPLETE);
                     }
                  }
               }
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr81);
               }
            }
         }
      }
      
      private function get preloader() : PreloaderView
      {
         return viewComponent as PreloaderView;
      }
   }
}

