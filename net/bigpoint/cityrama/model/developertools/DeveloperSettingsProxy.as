package net.bigpoint.cityrama.model.developertools
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.DataLoader;
   import flash.events.Event;
   import net.bigpoint.cityrama.MainApplication;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class DeveloperSettingsProxy extends Proxy
   {
      public static const NAME:String = "DeveloperSettingsProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && DeveloperSettingsProxy))
      {
         NAME = "DeveloperSettingsProxy";
      }
      
      private var _application:MainApplication;
      
      private var _xmlLoader:DataLoader;
      
      private var _devUserId:Number;
      
      private var _devServer:String;
      
      private var _devPort:Number;
      
      private var _language:String;
      
      public function DeveloperSettingsProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._xmlLoader = new DataLoader("xml/settings.xml");
            if(_loc2_ || Boolean(this))
            {
               §§push(this._xmlLoader);
               if(_loc2_ || _loc2_)
               {
                  §§push(LoaderEvent.COMPLETE);
                  if(!(_loc1_ && _loc1_))
                  {
                     §§pop().addEventListener(§§pop(),this.onComplete);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(this._xmlLoader);
                        if(!(_loc1_ && _loc2_))
                        {
                           §§push(LoaderEvent.IO_ERROR);
                        }
                     }
                  }
                  §§pop().addEventListener(§§pop(),this.onError);
                  if(_loc1_ && _loc2_)
                  {
                  }
                  §§goto(addr94);
               }
               §§goto(addr93);
            }
         }
         addr93:
         §§pop().load();
         addr94:
         this._xmlLoader;
      }
      
      private function onError(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            facade.removeProxy(this.getProxyName());
            if(_loc2_ || _loc2_)
            {
               this.proceed();
            }
         }
      }
      
      private function onComplete(param1:LoaderEvent) : void
      {
         var event:LoaderEvent;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         event = param1;
         try
         {
            this.parseConfigXML(new XML(this._xmlLoader.content));
         }
         catch(e:Error)
         {
            if(!_loc5_)
            {
               proceed();
            }
         }
      }
      
      private function parseConfigXML(param1:XML) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1.language[0].toString() != "")
            {
               if(_loc2_)
               {
                  this._language = param1.language[0].toString();
                  if(_loc3_)
                  {
                  }
                  addr168:
                  this._devServer = String(param1.server[0].toString());
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr208:
                  addr230:
                  §§push(param1.port[0].toString() == "");
                  if(_loc2_ || Boolean(this))
                  {
                     addr229:
                     §§push(!§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr249);
               }
               §§goto(addr238);
            }
            §§push(Boolean(param1.uid[0]));
            if(_loc2_ || Boolean(param1))
            {
               §§push(§§pop());
               if(_loc2_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(param1.uid[0].toString() == "");
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(!§§pop());
                              if(_loc3_ && Boolean(param1))
                              {
                              }
                           }
                        }
                     }
                     addr200:
                     §§pop();
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr208);
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || Boolean(param1))
                     {
                        this._devUserId = Number(param1.uid[0].toString());
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr208);
                  }
                  §§push(Boolean(param1.server[0]));
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(§§pop());
                     if(_loc2_ || _loc3_)
                     {
                     }
                     addr192:
                     if(§§pop())
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr200);
                        }
                        §§goto(addr229);
                     }
                  }
                  addr191:
                  §§goto(addr192);
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§pop();
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(param1.server[0].toString() == "");
                        if(_loc3_)
                        {
                        }
                     }
                     addr238:
                     this._devPort = Number(param1.port[0].toString());
                     if(_loc2_)
                     {
                        §§goto(addr249);
                     }
                     addr249:
                     this.proceed();
                     return;
                  }
                  §§push(!§§pop());
                  if(_loc2_)
                  {
                  }
                  §§goto(addr200);
               }
               if(§§pop())
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
                  §§goto(addr168);
               }
            }
            §§goto(addr230);
         }
         §§push(Boolean(param1.port[0]));
         if(_loc2_)
         {
            §§goto(addr191);
         }
         §§goto(addr168);
      }
      
      private function proceed() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.STARTUP,this._application);
         }
      }
      
      public function set application(param1:MainApplication) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._application = param1;
         }
      }
      
      public function get devUserId() : Number
      {
         return this._devUserId;
      }
      
      public function get language() : String
      {
         return this._language;
      }
      
      public function get devPort() : Number
      {
         return this._devPort;
      }
      
      public function get devServer() : String
      {
         return this._devServer;
      }
   }
}

