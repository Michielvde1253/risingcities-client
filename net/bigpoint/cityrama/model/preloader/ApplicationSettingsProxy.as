package net.bigpoint.cityrama.model.preloader
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.DataLoader;
   import com.greensock.loading.XMLLoader;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ApplicationSettingsProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "ApplicationSettingsProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "ApplicationSettingsProxy";
      }
      
      private var _flashVarsProxy:FlashVarsProxy;
      
      private var _xmlLoader:XMLLoader;
      
      private var _devUserId:uint;
      
      private var _cvRuntimeLinksLoader:DataLoader;
      
      private var _cvComplete:Boolean = false;
      
      private var _settingsComplete:Boolean = false;
      
      private var _kill:Boolean;
      
      private var _cvXML:XML;
      
      public function ApplicationSettingsProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            super(param1,param2);
            if(_loc4_ || Boolean(param2))
            {
               this._flashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
               if(!(_loc3_ && Boolean(param1)))
               {
                  this.load();
               }
            }
         }
      }
      
      private function load() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            this._settingsComplete = true;
            if(_loc2_)
            {
            }
            addr40:
            §§push(this._cvRuntimeLinksLoader);
            if(_loc2_ || Boolean(this))
            {
               §§push(LoaderEvent.COMPLETE);
               if(_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.onCompleteCV);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     addr70:
                     §§push(this._cvRuntimeLinksLoader);
                     if(_loc2_)
                     {
                        §§push(LoaderEvent.ERROR);
                        if(_loc2_)
                        {
                           §§pop().addEventListener(§§pop(),this.onError);
                           if(!_loc1_)
                           {
                              §§push(this._cvRuntimeLinksLoader);
                              if(_loc1_)
                              {
                              }
                           }
                        }
                     }
                     addr103:
                     §§pop().load();
                  }
                  §§goto(addr104);
               }
               §§goto(addr96);
            }
            addr96:
            §§pop().addEventListener(§§pop(),this.onError);
            if(_loc2_)
            {
               §§goto(addr103);
               §§push(this._cvRuntimeLinksLoader);
            }
            addr104:
            return;
            §§push(LoaderEvent.FAIL);
         }
         this._cvRuntimeLinksLoader = new DataLoader(this._flashVarsProxy.cvXmlRuntimePath);
         if(_loc2_ || _loc1_)
         {
            §§goto(addr40);
         }
         §§goto(addr70);
      }
      
      private function onCompleteCV(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._cvComplete = true;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr28);
         }
         this.onComplete(param1);
         addr28:
      }
      
      private function onCompleteSettings(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._settingsComplete = true;
            if(!_loc3_)
            {
               this.onComplete(param1);
            }
         }
      }
      
      private function onError(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!this._kill)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr43);
         }
         sendNotification(ApplicationNotificationConstants.SETTINGS_LOADED);
         if(_loc2_ || _loc2_)
         {
            §§goto(addr43);
         }
         addr43:
         this._kill = true;
      }
      
      private function onComplete(param1:LoaderEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._cvComplete);
            if(_loc3_ || _loc3_)
            {
               §§push(§§pop());
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr59:
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     addr74:
                     sendNotification(ApplicationNotificationConstants.SETTINGS_LOADED);
                     if(!_loc2_)
                     {
                        addr80:
                        this._cvXML = new XML(this._cvRuntimeLinksLoader.content);
                        if(_loc2_)
                        {
                        }
                     }
                     this._kill = true;
                  }
                  §§goto(addr92);
               }
               §§pop();
               if(!_loc2_)
               {
                  §§push(this._settingsComplete);
                  if(_loc2_ && Boolean(param1))
                  {
                  }
                  addr71:
                  if(!§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr74);
                     }
                     addr92:
                     return;
                  }
                  §§goto(addr80);
               }
            }
            §§push(§§pop());
            if(!_loc2_)
            {
               §§goto(addr59);
            }
         }
         §§goto(addr71);
         §§push(this._kill);
      }
      
      public function get cvRuntimeLinksXML() : XML
      {
         return this._cvXML;
      }
   }
}

