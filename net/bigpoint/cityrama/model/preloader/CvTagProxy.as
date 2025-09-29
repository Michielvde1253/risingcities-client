package net.bigpoint.cityrama.model.preloader
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.DataLoader;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.data.XMLLoaderVars;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CvTagProxy extends Proxy
   {
      public static const NAME:String = "CvTagProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         NAME = "CvTagProxy";
      }
      
      private const LOCA_FILE_TYPE:String = "locale";
      
      private var _myLoader:DataLoader;
      
      private var _flashVarProxy:FlashVarsProxy;
      
      private var _resourceProxy:ResourceManagerPreloadProxy;
      
      private var _loaderQueue:LoaderMax;
      
      private var _myXML:XML;
      
      private var _cvTagDict:Dictionary;
      
      private var _cvLOCATagDict:Dictionary;
      
      public function CvTagProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            this._loaderQueue = new LoaderMax();
            if(!_loc4_)
            {
               super(param1,param2);
            }
         }
      }
      
      override public function onRegister() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._flashVarProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
            if(_loc3_)
            {
               this._cvTagDict = new Dictionary();
            }
         }
         var _loc1_:XMLLoaderVars = new XMLLoaderVars({
            "name":this._flashVarProxy.cvXmlPath,
            "noCache":false,
            "integrateProgress":false
         });
         if(!_loc2_)
         {
            this._myLoader = new DataLoader(this._flashVarProxy.cvXmlPath,_loc1_);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this._loaderQueue);
               if(_loc3_)
               {
                  §§pop().append(this._myLoader);
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr94:
               §§pop().load();
            }
            §§goto(addr95);
         }
         this.configureListener();
         if(_loc3_)
         {
            §§goto(addr94);
            §§push(this._loaderQueue);
         }
         addr95:
      }
      
      private function configureListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._loaderQueue);
            if(!_loc2_)
            {
               addr64:
               §§push(LoaderEvent.COMPLETE);
               if(!(_loc2_ && _loc1_))
               {
                  §§pop().addEventListener(§§pop(),this.onComplete);
                  if(_loc2_)
                  {
                  }
                  addr60:
                  §§push(this._loaderQueue);
                  §§push(LoaderEvent.SECURITY_ERROR);
               }
               §§pop().addEventListener(§§pop(),this.onError);
               §§goto(addr67);
            }
            addr51:
            §§push(LoaderEvent.IO_ERROR);
            if(_loc1_)
            {
               §§pop().addEventListener(§§pop(),this.onError);
               if(!_loc2_)
               {
                  §§goto(addr60);
               }
               addr67:
               return;
            }
            §§goto(addr64);
         }
         §§push(this._loaderQueue);
         if(_loc1_)
         {
            §§goto(addr51);
         }
         §§goto(addr60);
      }
      
      private function onError(param1:*) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(§§findproperty(sendNotification));
            §§push(ApplicationNotificationConstants.ERROR);
            §§push("CvTagProxy:onError(");
            if(_loc3_)
            {
               §§push(§§pop() + param1);
               if(_loc2_ && _loc3_)
               {
               }
               addr40:
               §§pop().sendNotification(§§pop(),§§pop());
            }
            §§goto(addr40);
            §§push(§§pop() + ")");
         }
      }
      
      private function get cvLOCATagDict() : Dictionary
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(this._cvLOCATagDict == null)
            {
               if(_loc1_ || Boolean(this))
               {
                  this._cvLOCATagDict = new Dictionary();
               }
            }
         }
         return this._cvLOCATagDict;
      }
      
      private function onComplete(param1:LoaderEvent) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:XML = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         if(_loc9_ || Boolean(this))
         {
            this._myXML = new XML(this._myLoader.content);
         }
         for each(_loc2_ in this._myXML..item)
         {
            if(_loc9_ || Boolean(_loc2_))
            {
               §§push(_loc2_.@name.toString());
               if(!(_loc10_ && Boolean(_loc3_)))
               {
                  _loc3_ = §§pop();
                  if(_loc10_ && Boolean(_loc2_))
                  {
                  }
                  addr105:
                  §§push(_loc2_.text().toString());
                  if(_loc9_)
                  {
                  }
                  addr134:
                  var _loc8_:* = §§pop();
                  if(_loc9_ || Boolean(param1))
                  {
                     addr154:
                     if(this.LOCA_FILE_TYPE !== _loc8_)
                     {
                        §§push(1);
                     }
                     switch(§§pop())
                     {
                        case 0:
                           this.cvLOCATagDict[_loc3_] = _loc5_;
                           if(_loc9_)
                           {
                           }
                           break;
                     }
                  }
                  §§push(0);
                  if(_loc10_)
                  {
                  }
                  §§goto(addr154);
               }
               _loc5_ = §§pop();
               if(!_loc10_)
               {
                  this._cvTagDict[_loc3_] = _loc5_;
                  if(!_loc9_)
                  {
                     continue;
                  }
               }
               §§goto(addr134);
               §§push(_loc4_);
            }
            §§push(_loc2_.@type.toString());
            if(_loc9_ || Boolean(_loc2_))
            {
               _loc4_ = §§pop();
               if(_loc10_ && Boolean(_loc3_))
               {
                  continue;
               }
            }
            §§goto(addr105);
         }
         if(_loc9_ || Boolean(_loc3_))
         {
            §§push(this._resourceProxy);
            if(_loc9_)
            {
               if(§§pop() == null)
               {
                  if(_loc9_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr202);
               }
               addr197:
               §§push(this._resourceProxy);
            }
            §§pop().buildLoadingQueqe(this.cvLOCATagDict);
            §§goto(addr202);
         }
         this._resourceProxy = facade.retrieveProxy(ResourceManagerPreloadProxy.NAME) as ResourceManagerPreloadProxy;
         if(!_loc10_)
         {
            §§goto(addr197);
         }
         addr202:
      }
      
      private function mapKey(param1:String) : String
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = null;
         var _loc3_:RegExp = new RegExp("/","g");
         if(!_loc4_)
         {
            §§push(param1);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§pop().replace(_loc3_,"#"));
               if(_loc5_ || Boolean(_loc2_))
               {
                  param1 = §§pop();
                  if(_loc5_ || Boolean(_loc3_))
                  {
                  }
                  addr77:
                  return _loc2_;
                  addr76:
               }
            }
            addr69:
            §§push(§§pop().replace(".","?"));
            if(!_loc4_)
            {
               addr75:
               _loc2_ = §§pop();
               §§goto(addr76);
            }
            §§goto(addr77);
         }
         §§push(param1);
         if(_loc5_)
         {
            §§goto(addr69);
         }
         §§goto(addr75);
      }
      
      public function getCvTagPath(param1:String) : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(this.mapKey(param1));
         if(_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc4_ || _loc2_)
         {
            if(this._cvTagDict[_loc2_])
            {
               if(_loc4_)
               {
                  return this._cvTagDict[_loc2_];
               }
            }
         }
         return param1;
      }
   }
}

