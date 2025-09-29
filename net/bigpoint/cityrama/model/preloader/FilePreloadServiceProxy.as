package net.bigpoint.cityrama.model.preloader
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.services.filePreloadService.FilePreloadService;
   import net.bigpoint.services.filePreloadService.FilePreloadServiceEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FilePreloadServiceProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "FilePreloadServiceProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         NAME = "FilePreloadServiceProxy";
      }
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      private var _filePreloadService:FilePreloadService;
      
      public function FilePreloadServiceProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
            if(!_loc4_)
            {
               this._flashVarsProxy = facade.retrieveProxy("FlashVarsProxy") as FlashVarsProxy;
               if(_loc3_)
               {
               }
               addr79:
               §§push(this._filePreloadService);
               if(_loc3_)
               {
                  §§push(FilePreloadServiceEvent.CHILD_COMPLETE);
                  if(_loc3_)
                  {
                     §§pop().addEventListener(§§pop(),this.onChildComplete);
                     if(_loc3_ || Boolean(param1))
                     {
                        addr97:
                        §§push(this._filePreloadService);
                        if(_loc3_ || Boolean(param2))
                        {
                        }
                        addr131:
                        §§pop().addEventListener(FilePreloadServiceEvent.FAIL,this.onError);
                        addr129:
                     }
                     §§goto(addr134);
                  }
                  §§goto(addr122);
               }
               §§push(FilePreloadServiceEvent.ERROR);
               if(!(_loc4_ && Boolean(this)))
               {
                  addr122:
                  §§pop().addEventListener(§§pop(),this.onError);
                  if(_loc3_)
                  {
                     §§goto(addr129);
                     §§push(this._filePreloadService);
                  }
                  §§goto(addr134);
               }
               §§goto(addr131);
            }
            this._filePreloadService = new FilePreloadService();
            if(_loc3_)
            {
               §§push(this._filePreloadService);
               if(_loc3_ || _loc3_)
               {
                  §§push(FilePreloadServiceEvent.PROGRESS);
                  if(!_loc4_)
                  {
                     §§pop().addEventListener(§§pop(),this.onProgress);
                     if(_loc4_ && Boolean(param1))
                     {
                     }
                     §§goto(addr134);
                  }
                  §§goto(addr74);
               }
               §§goto(addr131);
            }
            §§goto(addr97);
         }
         §§push(this._filePreloadService);
         if(_loc3_)
         {
            §§push(FilePreloadServiceEvent.COMPLETE);
            if(_loc3_)
            {
               addr74:
               §§pop().addEventListener(§§pop(),this.onComplete);
               if(_loc3_)
               {
                  §§goto(addr79);
               }
               addr134:
               return;
            }
         }
         §§goto(addr97);
      }
      
      public function loadXML(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._filePreloadService.initLoadWithXml(param1);
         }
      }
      
      public function load() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._filePreloadService.initLoad();
         }
      }
      
      private function onError(param1:FilePreloadServiceEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§push(§§findproperty(sendNotification));
            §§push(ApplicationNotificationConstants.ERROR);
            §§push("FilePreloadServiceProxy, ");
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop() + param1.text);
            }
            §§pop().sendNotification(§§pop(),§§pop());
         }
      }
      
      private function onComplete(param1:FilePreloadServiceEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.FILE_PRELOAD_SERVICE_LOADED);
         }
      }
      
      private function onChildComplete(param1:FilePreloadServiceEvent) : void
      {
      }
      
      private function onProgress(param1:FilePreloadServiceEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.FILE_PRELOAD_SERVICE_PROGRESS,param1.progress);
         }
      }
      
      public function get service() : FilePreloadService
      {
         return this._filePreloadService;
      }
   }
}

