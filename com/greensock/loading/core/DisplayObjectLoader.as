package com.greensock.loading.core
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.LoaderStatus;
   import com.greensock.loading.display.ContentDisplay;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.net.LocalConnection;
   import flash.system.ApplicationDomain;
   import flash.system.Capabilities;
   import flash.system.LoaderContext;
   import flash.system.Security;
   import flash.system.SecurityDomain;
   
   public class DisplayObjectLoader extends LoaderItem
   {
      protected static var _gcDispatcher:Sprite;
      
      protected static var _gcCycles:uint = 0;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _gcCycles = 0;
      }
      
      protected var _initted:Boolean;
      
      protected var _stealthMode:Boolean;
      
      protected var _sprite:Sprite;
      
      protected var _context:LoaderContext;
      
      protected var _loader:Loader;
      
      public function DisplayObjectLoader(param1:*, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super(param1,param2);
            if(!(_loc4_ && _loc3_))
            {
               _refreshLoader(false);
               if(_loc3_)
               {
                  if(LoaderMax.contentDisplayClass is Class)
                  {
                     if(!(_loc4_ && param1))
                     {
                        _sprite = new LoaderMax.contentDisplayClass(this);
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  else
                  {
                     _sprite = new ContentDisplay(this);
                  }
                  §§goto(addr87);
               }
               §§goto(addr75);
            }
            §§goto(addr81);
         }
         if(!_sprite.hasOwnProperty("rawContent"))
         {
            if(!_loc4_)
            {
               addr75:
               throw new Error("LoaderMax.contentDisplayClass must be set to a class with a \'rawContent\' property, like com.greensock.loading.display.ContentDisplay");
            }
         }
         else
         {
            addr81:
            §§goto(addr87);
         }
         addr87:
      }
      
      protected static function _forceGCHandler(param1:Event) : void
      {
         var event:Event;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         event = param1;
         if(_loc6_)
         {
            if(_gcCycles == 0)
            {
               if(_loc6_ || DisplayObjectLoader)
               {
                  _gcDispatcher.removeEventListener(Event.ENTER_FRAME,_forceGCHandler);
                  if(!(_loc5_ && _loc2_))
                  {
                     _gcDispatcher = null;
                     if(_loc6_ || DisplayObjectLoader)
                     {
                     }
                  }
               }
               try
               {
                  new LocalConnection().connect("FORCE_GC");
                  addr83:
                  if(!_loc5_)
                  {
                     new LocalConnection().connect("FORCE_GC");
                  }
               }
               catch(error:Error)
               {
               }
               §§goto(addr114);
            }
            else
            {
               var _loc3_:* = §§findproperty(_gcCycles);
               var _loc4_:* = _loc3_._gcCycles - 1;
               if(!(_loc5_ && Boolean(param1)))
               {
                  _loc3_._gcCycles = _loc4_;
               }
               if(!_loc5_)
               {
                  §§goto(addr83);
               }
            }
            addr114:
            return;
         }
         §§goto(addr83);
      }
      
      public static function forceGC(param1:uint = 1) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(_gcCycles < param1)
            {
               if(_loc3_ || _loc3_)
               {
                  _gcCycles = param1;
                  if(_loc3_ || DisplayObjectLoader)
                  {
                     if(_gcDispatcher == null)
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               addr66:
               _gcDispatcher.addEventListener(Event.ENTER_FRAME,_forceGCHandler,false,0,true);
            }
            §§goto(addr74);
         }
         _gcDispatcher = new Sprite();
         if(_loc3_)
         {
            §§goto(addr66);
         }
         addr74:
      }
      
      protected function _securityErrorHandler(param1:ErrorEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(_context == null);
            if(_loc2_)
            {
               §§push(!§§pop());
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr42:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || _loc3_)
                     {
                        addr51:
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(this.vars.context is LoaderContext);
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr69:
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        _context = new LoaderContext(false);
                        if(_loc2_)
                        {
                           _scriptAccessDenied = true;
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           addr126:
                        }
                        addr112:
                        _errorHandler(param1);
                        if(!(_loc3_ && _loc3_))
                        {
                           _load();
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr126);
                     }
                     dispatchEvent(new LoaderEvent(LoaderEvent.SCRIPT_ACCESS_DENIED,this,param1.text));
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr112);
                     }
                  }
                  else
                  {
                     _failHandler(param1);
                  }
               }
               §§pop();
               if(_loc2_ || Boolean(param1))
               {
                  §§push(_context.checkPolicyFile);
                  if(!_loc3_)
                  {
                     §§goto(addr42);
                  }
                  §§goto(addr51);
               }
               §§goto(addr126);
            }
            §§goto(addr69);
            §§push(!§§pop());
         }
      }
      
      override protected function _dump(param1:int = 0, param2:int = 0, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            if(!_stealthMode)
            {
               if(_loc5_ || Boolean(param2))
               {
                  _refreshLoader(Boolean(param1 != 2));
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr131:
               super._dump(param1,param2,param3);
               addr136:
               return;
               addr105:
            }
            §§push(param1);
            if(!(_loc4_ && param3))
            {
               §§push(1);
               if(!_loc4_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        (_sprite as Object).rawContent = null;
                        if(_loc4_)
                        {
                        }
                        §§goto(addr136);
                     }
                  }
                  else
                  {
                     §§push(param1);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     addr114:
                     §§push(3);
                  }
                  §§goto(addr131);
               }
               addr115:
               if(§§pop() == §§pop())
               {
                  if(!_loc4_)
                  {
                     addr118:
                     (_sprite as Object).dispose(false,false);
                     if(_loc5_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr131);
            }
            §§push(2);
            if(_loc5_ || Boolean(param2))
            {
               if(§§pop() == §§pop())
               {
                  if(_loc5_)
                  {
                  }
                  §§goto(addr118);
               }
               else
               {
                  §§goto(addr114);
                  §§push(param1);
               }
               §§goto(addr131);
            }
            §§goto(addr115);
         }
         (_sprite as Object).loader = null;
         if(_loc5_ || Boolean(this))
         {
            §§goto(addr105);
         }
         else
         {
            §§goto(addr118);
         }
      }
      
      protected function _determineScriptAccess() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(!_scriptAccessDenied)
            {
               if(!(_loc2_ && _loc1_))
               {
                  if(!_loader.contentLoaderInfo.childAllowsParent)
                  {
                     if(_loc1_)
                     {
                        _scriptAccessDenied = true;
                        if(_loc2_ && _loc1_)
                        {
                        }
                     }
                  }
               }
               dispatchEvent(new LoaderEvent(LoaderEvent.SCRIPT_ACCESS_DENIED,this,"Error #2123: Security sandbox violation: " + this + ". No policy files granted access."));
            }
         }
      }
      
      override protected function _load() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            _prepRequest();
            if(!_loc2_)
            {
               if(this.vars.context is LoaderContext)
               {
                  if(_loc1_)
                  {
                     _context = this.vars.context;
                     if(_loc2_)
                     {
                     }
                     addr109:
                     Security.allowDomain(_url);
                     if(_loc1_)
                     {
                        addr114:
                        _loader.load(_request,_context);
                     }
                     §§goto(addr118);
                  }
               }
               else if(_context == null)
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
                  §§goto(addr58);
               }
               addr103:
               if(Capabilities.playerType != "Desktop")
               {
                  if(!_loc2_)
                  {
                     §§goto(addr109);
                  }
               }
               §§goto(addr114);
            }
         }
         if(LoaderMax.defaultContext != null)
         {
            if(_loc1_)
            {
               §§goto(addr58);
            }
            §§goto(addr69);
         }
         else if(!_isLocal)
         {
            if(_loc1_)
            {
               addr58:
               _context = LoaderMax.defaultContext;
               if(_loc1_ || _loc2_)
               {
                  addr69:
                  if(_isLocal)
                  {
                     if(_loc1_)
                     {
                        _context.securityDomain = null;
                        if(_loc1_)
                        {
                        }
                        §§goto(addr118);
                     }
                  }
               }
               _context = new LoaderContext(true,new ApplicationDomain(ApplicationDomain.currentDomain),SecurityDomain.currentDomain);
               if(_loc1_)
               {
               }
               addr118:
               return;
            }
            §§goto(addr114);
         }
         §§goto(addr103);
      }
      
      public function get rawContent() : *
      {
         return _content;
      }
      
      protected function _refreshLoader(param1:Boolean = true) : void
      {
         var unloadContent:Boolean;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         unloadContent = param1;
         if(!(_loc4_ && param1))
         {
            if(_loader != null)
            {
               if(_loc5_)
               {
                  if(_status == LoaderStatus.LOADING)
                  {
                  }
                  §§goto(addr60);
               }
            }
            _initted = false;
            if(_loc5_ || _loc3_)
            {
               §§goto(addr282);
            }
            §§goto(addr304);
         }
         try
         {
            _loader.close();
            if(_loc5_ || Boolean(this))
            {
               §§goto(addr60);
            }
            §§goto(addr152);
         }
         catch(error:Error)
         {
            var _loc3_:* = error;
            addr60:
            _loader.contentLoaderInfo.removeEventListener(ProgressEvent.PROGRESS,_progressHandler);
            if(_loc5_)
            {
               _loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,_completeHandler);
               if(_loc5_)
               {
                  _loader.contentLoaderInfo.removeEventListener("ioError",_failHandler);
                  if(_loc5_)
                  {
                     _loader.contentLoaderInfo.removeEventListener("securityError",_securityErrorHandler);
                     if(_loc5_ || param1)
                     {
                        _loader.contentLoaderInfo.removeEventListener("httpStatus",_httpStatusHandler);
                        if(_loc5_)
                        {
                           _loader.contentLoaderInfo.removeEventListener(Event.INIT,_initHandler);
                           if(!(_loc4_ && _loc2_))
                           {
                              if(_loader.hasOwnProperty("uncaughtErrorEvents"))
                              {
                                 if(!_loc4_)
                                 {
                                    Object(_loader).uncaughtErrorEvents.removeEventListener("uncaughtError",_errorHandler);
                                    if(_loc5_)
                                    {
                                    }
                                    §§goto(addr394);
                                 }
                                 addr350:
                                 _loader.contentLoaderInfo.addEventListener(Event.INIT,_initHandler,false,0,true);
                                 if(_loc4_ && Boolean(this))
                                 {
                                 }
                              }
                              §§push(unloadContent);
                              if(!_loc4_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§goto(addr137);
                                    }
                                    §§goto(addr288);
                                 }
                                 §§goto(addr248);
                              }
                              §§goto(addr152);
                           }
                           if(_loader.hasOwnProperty("unloadAndStop"))
                           {
                              if(!(_loc4_ && _loc2_))
                              {
                                 (_loader as Object).unloadAndStop();
                                 if(_loc4_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr394);
                              }
                           }
                           else
                           {
                              _loader.unload();
                              if(_loc5_ || _loc2_)
                              {
                              }
                              §§goto(addr242);
                           }
                           §§goto(addr219);
                        }
                        addr282:
                        _loader = new Loader();
                        if(!_loc4_)
                        {
                           §§goto(addr152);
                        }
                        §§goto(addr350);
                     }
                     §§goto(addr384);
                  }
                  §§goto(addr232);
               }
               §§goto(addr373);
            }
            _loader.contentLoaderInfo.addEventListener("httpStatus",_httpStatusHandler,false,0,true);
            if(_loc5_)
            {
               §§goto(addr350);
            }
            addr373:
            if(_loader.hasOwnProperty("uncaughtErrorEvents"))
            {
               if(!(_loc4_ && _loc2_))
               {
                  addr384:
                  Object(_loader).uncaughtErrorEvents.addEventListener("uncaughtError",_errorHandler,false,0,true);
                  §§goto(addr394);
               }
            }
            §§goto(addr394);
         }
         addr394:
         try
         {
            addr137:
            §§push(_loader.parent == null);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(_loc5_ || param1)
                  {
                     addr152:
                     §§pop();
                     if(_loc5_ || _loc3_)
                     {
                        §§push(_sprite == null);
                        if(_loc4_)
                        {
                        }
                     }
                     addr288:
                     _loader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,_progressHandler,false,0,true);
                     if(_loc5_ || _loc2_)
                     {
                        addr304:
                        _loader.contentLoaderInfo.addEventListener(Event.COMPLETE,_completeHandler,false,0,true);
                        if(!(_loc4_ && param1))
                        {
                           _loader.contentLoaderInfo.addEventListener("ioError",_failHandler,false,0,true);
                           if(_loc5_)
                           {
                              _loader.contentLoaderInfo.addEventListener("securityError",_securityErrorHandler,false,0,true);
                              if(_loc5_)
                              {
                              }
                           }
                        }
                     }
                  }
               }
               addr166:
               if(§§pop())
               {
                  if(!(_loc4_ && _loc2_))
                  {
                     _sprite.addChild(_loader);
                     if(_loc4_)
                     {
                     }
                  }
               }
            }
            §§goto(addr166);
         }
         catch(error:Error)
         {
            addr219:
            _loc3_ = error;
            addr232:
            if(_loader.parent)
            {
               if(_loc5_ || param1)
               {
                  addr242:
                  _loader.parent.removeChild(_loader);
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr288);
            }
            addr248:
            §§push(§§findproperty(forceGC));
            if(_loc5_)
            {
               addr263:
               if(!this.hasOwnProperty("getClass"))
               {
                  §§push(1);
               }
               §§pop().forceGC(§§pop());
               if(_loc4_ && _loc2_)
               {
               }
            }
            §§push(3);
            if(_loc5_)
            {
               §§push(§§pop());
               if(_loc4_)
               {
               }
            }
            else
            {
               §§goto(addr263);
            }
            §§goto(addr263);
         }
         !§§pop();
      }
      
      override public function get content() : *
      {
         return _sprite;
      }
      
      public function setContentDisplay(param1:Sprite) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            _sprite = param1;
         }
      }
      
      protected function _initHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!_initted)
            {
               if(_loc2_)
               {
                  _initted = true;
                  if(_loc2_)
                  {
                  }
                  addr66:
                  dispatchEvent(new LoaderEvent(LoaderEvent.INIT,this));
               }
               if(_content == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr57:
               (_sprite as Object).rawContent = _content as DisplayObject;
               if(_loc2_)
               {
                  §§goto(addr66);
               }
            }
            return;
         }
         §§push(§§findproperty(_content));
         if(_loc2_)
         {
            addr54:
            if(!_scriptAccessDenied)
            {
               §§push(_loader.content);
            }
            §§pop()._content = §§pop();
            if(!_loc3_)
            {
               §§goto(addr57);
            }
            §§goto(addr66);
         }
         §§goto(addr54);
         §§push(_loader);
      }
   }
}

