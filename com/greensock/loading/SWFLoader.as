package com.greensock.loading
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.core.DisplayObjectLoader;
   import com.greensock.loading.core.LoaderCore;
   import flash.display.AVM1Movie;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.media.SoundTransform;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   
   public class SWFLoader extends DisplayObjectLoader
   {
      private static var _classActivated:Boolean;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         _classActivated = _activateClass("SWFLoader",SWFLoader,"swf");
      }
      
      protected var _queue:LoaderMax;
      
      protected var _loaderFailed:Boolean;
      
      protected var _rslAddedCount:uint;
      
      protected var _loadOnExitStealth:Boolean;
      
      protected var _hasRSL:Boolean;
      
      protected var _loaderCompleted:Boolean;
      
      protected var _lastPTUncaughtError:Event;
      
      public function SWFLoader(param1:*, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            super(param1,param2);
            if(!_loc4_)
            {
               _preferEstimatedBytesInAudit = true;
               if(!(_loc4_ && Boolean(param2)))
               {
                  _type = "SWFLoader";
               }
            }
         }
      }
      
      override public function set url(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(_url != param1)
            {
               if(!_loc3_)
               {
                  §§push(_status == LoaderStatus.LOADING);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(§§pop());
                     if(_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        addr68:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           addr87:
                           if(_loc2_)
                           {
                              addr75:
                              §§push(_loaderFailed);
                              if(!_loc3_)
                              {
                                 addr78:
                                 §§push(!§§pop());
                              }
                           }
                           super.url = param1;
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr87);
                  }
                  §§pop();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr75);
               }
               _loadOnExitStealth = true;
               if(!_loc3_)
               {
                  §§goto(addr87);
               }
            }
            return;
         }
         §§push(!_initted);
         if(_loc2_)
         {
            §§goto(addr68);
         }
         §§goto(addr78);
      }
      
      override protected function _errorHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!_suppressUncaughtError(param1))
            {
               if(!_loc2_)
               {
                  super._errorHandler(param1);
               }
            }
         }
      }
      
      override protected function _determineScriptAccess() : void
      {
         var mc:DisplayObject;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         mc = null;
         try
         {
            mc = _loader.content;
            if(!_loc3_)
            {
               if(_loader.content is AVM1Movie)
               {
                  if(_loc3_ && _loc1_)
                  {
                  }
               }
               §§goto(addr98);
            }
         }
         catch(error:Error)
         {
            if(_loc4_)
            {
               _scriptAccessDenied = true;
            }
            dispatchEvent(new LoaderEvent(LoaderEvent.SCRIPT_ACCESS_DENIED,this,error.message));
            return;
         }
         _scriptAccessDenied = true;
         if(!_loc3_)
         {
            dispatchEvent(new LoaderEvent(LoaderEvent.SCRIPT_ACCESS_DENIED,this,"AVM1Movie denies script access"));
         }
         addr98:
      }
      
      override protected function _load() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(_stealthMode)
            {
               if(!_loc1_)
               {
                  _stealthMode = _loadOnExitStealth;
                  if(_loc1_)
                  {
                     addr57:
                     super._load();
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
               addr91:
               §§push(_queue);
            }
            else if(!_initted)
            {
               if(_loc1_ && Boolean(this))
               {
               }
               §§goto(addr91);
            }
            else
            {
               §§push(_queue);
               if(!(_loc1_ && _loc1_))
               {
                  if(§§pop() != null)
                  {
                     if(_loc2_)
                     {
                        addr81:
                        _changeQueueListeners(true);
                        if(!(_loc1_ && _loc2_))
                        {
                           §§goto(addr91);
                        }
                     }
                  }
                  §§goto(addr94);
               }
            }
            §§pop().load(false);
            §§goto(addr94);
         }
         _loader.visible = false;
         if(_loc2_)
         {
            _sprite.addChild(_loader);
            if(_loc2_)
            {
               §§goto(addr57);
            }
            else
            {
               §§goto(addr81);
            }
         }
         addr94:
      }
      
      public function getClass(param1:String) : Class
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:* = 0;
         if(!_loc6_)
         {
            §§push(_content == null);
            if(!(_loc6_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc6_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr47);
            }
            §§pop();
            if(_loc5_)
            {
               addr47:
               if(§§pop())
               {
                  if(_loc5_ || Boolean(param1))
                  {
                     return null;
                  }
               }
               else if(_content.loaderInfo.applicationDomain.hasDefinition(param1))
               {
                  if(_loc5_)
                  {
                  }
               }
               return _content.loaderInfo.applicationDomain.getDefinition(param1);
               §§push(_scriptAccessDenied);
            }
            §§goto(addr47);
         }
         §§push(_queue);
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§goto(addr188);
         }
         _loc3_ = §§pop().getChildren(true,true);
         if(!_loc6_)
         {
            _loc4_ = int(_loc3_.length);
         }
         while(true)
         {
            §§push(_loc4_);
            if(!_loc6_)
            {
               §§push(§§pop() - 1);
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§push(§§pop());
                  if(_loc5_ || Boolean(param1))
                  {
                     §§push(§§pop());
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        _loc4_ = §§pop();
                     }
                  }
                  addr187:
                  if(§§pop() <= §§pop())
                  {
                     break;
                  }
                  if(_loc3_[_loc4_] is SWFLoader)
                  {
                     if(!(_loc5_ || Boolean(_loc3_)))
                     {
                        break;
                     }
                     _loc2_ = (_loc3_[_loc4_] as SWFLoader).getClass(param1);
                     if(!_loc6_)
                     {
                        if(_loc2_ != null)
                        {
                           if(!_loc6_)
                           {
                              return _loc2_ as Class;
                           }
                        }
                     }
                  }
                  continue;
               }
            }
            §§goto(addr187);
         }
         addr188:
         if(§§pop() != null)
         {
            §§push(_queue);
         }
         return null;
      }
      
      public function getContent(param1:String) : *
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            §§push(param1);
            if(!_loc4_)
            {
               §§push(§§pop() == this.name);
               if(!_loc4_)
               {
                  if(!§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr52:
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        return this.content;
                     }
                  }
               }
               §§pop();
               if(_loc3_)
               {
                  §§push(param1);
               }
            }
            §§goto(addr52);
            §§push(§§pop() == _url);
         }
         var _loc2_:LoaderCore = this.getLoader(param1);
         if(!_loc4_)
         {
            §§goto(addr74);
         }
         addr74:
         if(_loc2_ == null)
         {
            §§push(null);
         }
         _loc2_.content;
         return §§pop();
      }
      
      override protected function _failHandler(param1:Event, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(param1.type == "ioError");
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(§§pop());
               if(_loc4_)
               {
                  if(!§§pop())
                  {
                     if(_loc4_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(param1.type == "securityError");
                           if(_loc4_)
                           {
                           }
                           §§goto(addr56);
                        }
                        _loaderFailed = true;
                        if(_loc4_)
                        {
                           §§goto(addr64);
                        }
                        §§goto(addr129);
                     }
                  }
               }
               §§goto(addr43);
            }
            addr43:
            if(§§pop())
            {
               if(_loc4_)
               {
                  §§pop();
                  if(!_loc3_)
                  {
                     §§push(param1.target == _loader.contentLoaderInfo);
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr110);
               }
               §§goto(addr65);
            }
            addr56:
            if(§§pop())
            {
               if(_loc3_)
               {
               }
               addr64:
               addr65:
               if(_loadOnExitStealth)
               {
                  if(_loc4_)
                  {
                     _dump(1,_status,true);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        _load();
                        if(_loc4_)
                        {
                           return;
                        }
                        addr129:
                        dispatchEvent(new LoaderEvent(LoaderEvent.CANCEL,this));
                        if(_loc4_)
                        {
                        }
                     }
                     dispatchEvent(new LoaderEvent(LoaderEvent.FAIL,this,this.toString() + " > " + (param1 as Object).text));
                     if(_loc4_)
                     {
                        return;
                     }
                  }
                  §§goto(addr170);
               }
               §§goto(addr166);
            }
            if(param1.target == _queue)
            {
               if(_loc4_ || _loc3_)
               {
                  addr110:
                  _status = LoaderStatus.FAILED;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr129);
               }
            }
            addr166:
            super._failHandler(param1,param2);
            addr170:
            return;
            §§push(§§pop());
         }
         _time = getTimer() - _time;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr129);
         }
         §§goto(addr64);
      }
      
      override protected function _refreshLoader(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            super._refreshLoader(param1);
            if(_loc3_)
            {
            }
            §§goto(addr28);
         }
         _loaderCompleted = false;
         addr28:
      }
      
      public function getLoader(param1:String) : *
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(_queue);
            if(_loc3_ || _loc3_)
            {
               §§goto(addr40);
            }
            addr34:
            addr40:
            if(§§pop() == null)
            {
               §§push(null);
            }
            return §§pop();
            §§push(§§pop().getLoader(param1));
         }
         §§goto(addr34);
         §§push(_queue);
      }
      
      override protected function _dump(param1:int = 0, param2:int = 0, param3:Boolean = false) : void
      {
         var newStatus:int;
         var scrubLevel:int;
         var content:*;
         var suppressEvents:Boolean;
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         §§push(§§newactivation());
         if(_loc6_)
         {
            §§pop().§§slot[4] = undefined;
            if(!(_loc7_ && param3))
            {
               §§push(§§newactivation());
               if(!_loc7_)
               {
                  addr53:
                  §§push(param1);
                  if(!_loc7_)
                  {
                     §§pop().§§slot[1] = §§pop();
                     if(_loc6_ || Boolean(param2))
                     {
                        §§push(§§newactivation());
                        if(_loc7_ && Boolean(param1))
                        {
                        }
                     }
                     addr61:
                     §§push(§§newactivation());
                     if(_loc7_ && Boolean(this))
                     {
                     }
                     addr222:
                     §§push(§§pop().§§slot[1]);
                     if(_loc6_)
                     {
                        §§push(2);
                        if(_loc6_)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc6_)
                           {
                              addr231:
                              §§push(!§§pop());
                              if(_loc6_ || param3)
                              {
                              }
                              addr254:
                              if(§§pop())
                              {
                                 if(_loc6_)
                                 {
                                    addr257:
                                    _queue = LoaderMax(_rootLookup[_loader.content]);
                                    if(!_loc7_)
                                    {
                                       §§goto(addr267);
                                    }
                                 }
                              }
                              if(_stealthMode)
                              {
                                 §§goto(addr315);
                              }
                              §§goto(addr338);
                           }
                           addr239:
                           if(§§pop())
                           {
                              if(_loc6_)
                              {
                                 addr242:
                                 _stopMovieClips(_loader.content);
                                 if(_loc6_)
                                 {
                                    §§push(_loader.content in _rootLookup);
                                    if(!_loc7_)
                                    {
                                       §§goto(addr254);
                                    }
                                    addr299:
                                    §§pop();
                                    if(!_loc7_)
                                    {
                                       addr303:
                                       _queue.dispose(Boolean(scrubLevel != 2));
                                       if(_loc7_)
                                       {
                                       }
                                       §§goto(addr315);
                                    }
                                 }
                              }
                              §§goto(addr257);
                           }
                           §§goto(addr254);
                        }
                        addr280:
                        if(§§pop() == §§pop())
                        {
                           if(!_loc7_)
                           {
                              addr283:
                              §§push(_queue);
                              if(_loc6_)
                              {
                                 §§pop().cancel();
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    §§goto(addr257);
                                 }
                              }
                              else
                              {
                                 §§goto(addr303);
                              }
                              §§goto(addr315);
                           }
                        }
                        else
                        {
                           §§goto(addr299);
                           §§push(delete _rootLookup[_loader.content]);
                        }
                        §§goto(addr254);
                     }
                     §§goto(addr280);
                     §§push(0);
                  }
                  §§pop().§§slot[2] = §§pop();
                  if(!(_loc7_ && param3))
                  {
                     §§goto(addr61);
                  }
                  §§goto(addr257);
               }
               §§pop().§§slot[3] = param3;
               if(_loc7_)
               {
               }
               addr140:
               _stealthMode = true;
               if(!(_loc7_ && param3))
               {
                  super._dump(scrubLevel,newStatus,suppressEvents);
                  if(_loc6_)
                  {
                     §§goto(addr160);
                  }
                  else
                  {
                     §§goto(addr283);
                  }
               }
               else
               {
                  addr186:
                  §§push(!_scriptAccessDenied);
                  if(!(_loc7_ && param3))
                  {
                     addr196:
                     if(§§pop())
                     {
                        if(_loc6_ || param3)
                        {
                           §§pop();
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              §§push(§§newactivation());
                              if(_loc6_)
                              {
                                 §§goto(addr222);
                              }
                              §§goto(addr278);
                           }
                           §§goto(addr242);
                        }
                        §§goto(addr299);
                     }
                     §§goto(addr239);
                  }
                  §§goto(addr254);
               }
               §§goto(addr254);
            }
            _loaderCompleted = false;
            if(!_loc7_)
            {
               §§push(_status == LoaderStatus.LOADING);
               if(_loc6_)
               {
                  §§push(§§pop());
                  if(_loc6_)
                  {
                     if(§§pop())
                     {
                        if(_loc6_ || Boolean(this))
                        {
                           §§pop();
                           if(_loc6_)
                           {
                              §§push(!_initted);
                              if(_loc6_)
                              {
                              }
                           }
                           addr160:
                           return;
                        }
                        addr137:
                        if(§§pop())
                        {
                           if(!_loc7_)
                           {
                              §§goto(addr140);
                           }
                           addr267:
                           _changeQueueListeners(false);
                           if(_loc6_ || Boolean(param2))
                           {
                              addr278:
                              §§push(scrubLevel);
                           }
                           try
                           {
                              addr315:
                              _loader.close();
                              if(_loc6_ || Boolean(param2))
                              {
                                 addr338:
                                 _loadOnExitStealth = false;
                                 if(_loc6_)
                                 {
                                    var _loc5_:*;
                                    _loaderFailed = _loc5_ = false;
                                    §§push(§§findproperty(_stealthMode));
                                    §§push(§§findproperty(_hasRSL));
                                    §§push(_loc5_);
                                    if(_loc6_ || param3)
                                    {
                                       _loc5_ = §§pop();
                                       §§push(_loc5_);
                                    }
                                    §§pop()._hasRSL = §§pop();
                                    §§pop()._stealthMode = _loc5_;
                                    if(_loc6_)
                                    {
                                       _cacheIsDirty = true;
                                       if(!_loc7_)
                                       {
                                          §§push(§§newactivation());
                                          if(!_loc7_)
                                          {
                                             if(§§pop().§§slot[1] >= 1)
                                             {
                                                if(!(_loc7_ && Boolean(param2)))
                                                {
                                                   _queue = null;
                                                   if(!(_loc7_ && param3))
                                                   {
                                                      _initted = false;
                                                      if(!_loc7_)
                                                      {
                                                         super._dump(scrubLevel,newStatus,suppressEvents);
                                                         if(_loc7_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(§§newactivation());
                                             }
                                          }
                                          §§pop().§§slot[4] = _content;
                                          if(_loc7_ && Boolean(param2))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 addr444:
                                 _content = content;
                              }
                              super._dump(scrubLevel,newStatus,suppressEvents);
                              if(_loc6_ || Boolean(this))
                              {
                                 §§goto(addr444);
                              }
                           }
                           catch(error:Error)
                           {
                              §§goto(addr338);
                           }
                           return;
                        }
                        addr168:
                        §§push(_initted);
                        if(_loc7_)
                        {
                        }
                        §§pop();
                        if(!_loc7_)
                        {
                           §§goto(addr186);
                        }
                     }
                     §§push(§§pop());
                     if(_loc6_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              §§pop();
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§push(_loaderFailed);
                                 if(_loc6_ || param3)
                                 {
                                    §§push(!§§pop());
                                    if(_loc6_ || Boolean(param2))
                                    {
                                    }
                                    §§goto(addr239);
                                 }
                                 §§goto(addr254);
                              }
                           }
                           §§goto(addr168);
                        }
                        §§goto(addr137);
                     }
                     §§goto(addr196);
                  }
                  addr180:
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        §§goto(addr168);
                     }
                     §§goto(addr231);
                  }
                  §§goto(addr196);
               }
               §§push(§§pop());
               if(!(_loc7_ && Boolean(param2)))
               {
                  §§goto(addr180);
               }
               §§goto(addr196);
            }
            §§goto(addr257);
         }
         §§goto(addr53);
         §§push(param2);
      }
      
      protected function _stopMovieClips(param1:DisplayObject) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:MovieClip = param1 as MovieClip;
         if(_loc4_)
         {
            if(_loc2_ == null)
            {
               if(_loc5_ && _loc3_)
               {
               }
            }
            else
            {
               _loc2_.stop();
            }
            var _loc3_:* = _loc2_.numChildren;
            do
            {
               §§push(_loc3_);
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§push(§§pop() - 1);
                  if(_loc4_)
                  {
                  }
                  addr96:
                  if(§§pop() <= -1)
                  {
                     break;
                  }
                  continue;
               }
               §§push(§§pop());
               if(!_loc5_)
               {
                  §§push(§§pop());
                  if(_loc5_ && Boolean(_loc2_))
                  {
                  }
                  §§goto(addr96);
               }
               _loc3_ = §§pop();
               §§goto(addr96);
            }
            while(_stopMovieClips(_loc2_.getChildAt(_loc3_)), _loc4_ || Boolean(_loc2_));
            
            return;
         }
      }
      
      protected function _checkRequiredLoaders() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(_queue);
            if(_loc2_ || _loc1_)
            {
               §§push(null);
               if(_loc2_ || _loc1_)
               {
                  §§push(§§pop() == §§pop());
                  if(!_loc1_)
                  {
                     §§push(§§pop());
                     if(!_loc1_)
                     {
                        if(§§pop())
                        {
                           addr96:
                           if(!_loc1_)
                           {
                              §§pop();
                              if(!_loc1_)
                              {
                                 §§push(this.vars.integrateProgress == false);
                                 if(!_loc1_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc2_)
                                    {
                                    }
                                    addr77:
                                    §§pop();
                                    if(_loc2_)
                                    {
                                    }
                                    addr91:
                                    §§push(_content == null);
                                    if(_loc1_)
                                    {
                                    }
                                    §§goto(addr97);
                                 }
                              }
                              §§push(_queue);
                              if(!_loc1_)
                              {
                                 §§push(null);
                              }
                           }
                           addr97:
                           if(§§pop())
                           {
                              if(_loc2_ || _loc2_)
                              {
                                 _queue = _rootLookup[_content];
                                 if(_loc2_ || Boolean(this))
                                 {
                                 }
                              }
                              addr131:
                              _changeQueueListeners(true);
                              if(_loc2_)
                              {
                                 §§push(_queue);
                              }
                           }
                           return;
                           §§push(!§§pop());
                        }
                        §§push(§§pop());
                        if(!_loc1_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§goto(addr77);
                              }
                           }
                        }
                     }
                     addr85:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc2_)
                           {
                              §§goto(addr91);
                           }
                           §§goto(addr77);
                        }
                        §§goto(addr96);
                     }
                     §§goto(addr77);
                  }
                  addr84:
                  §§goto(addr85);
                  §§push(§§pop());
               }
               if(§§pop() != §§pop())
               {
                  if(!_loc1_)
                  {
                     §§goto(addr131);
                  }
               }
               §§goto(addr77);
            }
            §§pop().load(false);
            if(!_loc1_)
            {
               _cacheIsDirty = true;
            }
            §§goto(addr77);
         }
         §§push(!_scriptAccessDenied);
         if(_loc2_)
         {
            §§goto(addr84);
         }
         §§goto(addr77);
      }
      
      override protected function _completeHandler(param1:Event = null) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:SoundTransform = null;
         if(_loc4_)
         {
            _loaderCompleted = true;
            if(!_loc3_)
            {
               _checkRequiredLoaders();
               if(!_loc3_)
               {
                  _calculateProgress();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr128);
               }
               if(this.progress == 1)
               {
                  if(!_loc3_)
                  {
                     §§push(!_scriptAccessDenied);
                     if(!_loc3_)
                     {
                        §§push(§§pop());
                        if(_loc4_)
                        {
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                              }
                              addr85:
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    addr88:
                                    _loc2_ = _content.soundTransform;
                                    if(_loc4_ || Boolean(this))
                                    {
                                       _loc2_.volume = 1;
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    _content.soundTransform = _loc2_;
                                 }
                                 addr124:
                                 super._determineScriptAccess();
                                 if(_loc4_)
                                 {
                                    §§goto(addr128);
                                 }
                              }
                              _changeQueueListeners(false);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§goto(addr124);
                              }
                           }
                           addr75:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              §§pop();
                              if(_loc4_)
                              {
                              }
                              §§goto(addr128);
                           }
                        }
                        §§goto(addr85);
                     }
                     §§pop();
                     if(_loc4_ || Boolean(param1))
                     {
                     }
                     §§goto(addr88);
                  }
               }
               addr128:
               super._completeHandler(param1);
               return;
            }
            §§goto(addr85);
            §§push(_content is MovieClip);
         }
         §§push(this.vars.autoPlay == false);
         if(_loc4_ || Boolean(param1))
         {
            §§goto(addr75);
         }
         §§goto(addr85);
      }
      
      protected function _changeQueueListeners(param1:Boolean) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:* = null;
         if(_loc5_)
         {
            if(_queue != null)
            {
               if(!_loc6_)
               {
                  addr68:
                  §§push(param1);
                  if(_loc5_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(!(_loc6_ && param1))
                     {
                        if(§§pop())
                        {
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§pop();
                              if(_loc6_ && _loc3_)
                              {
                              }
                           }
                        }
                     }
                     addr69:
                     if(!§§pop())
                     {
                        §§push(_queue);
                        if(!_loc6_)
                        {
                           §§push(LoaderEvent.COMPLETE);
                           if(!(_loc6_ && _loc3_))
                           {
                              §§pop().removeEventListener(§§pop(),_completeHandler);
                              if(_loc5_)
                              {
                                 addr266:
                                 §§push(_queue);
                                 if(!(_loc6_ && _loc3_))
                                 {
                                    addr274:
                                    §§push(LoaderEvent.PROGRESS);
                                    if(_loc6_)
                                    {
                                    }
                                    addr285:
                                    §§pop().removeEventListener(§§pop(),_failHandler);
                                    if(_loc6_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                              addr294:
                              var _loc3_:int = 0;
                              if(!(_loc6_ && param1))
                              {
                                 var _loc4_:* = _listenerTypes;
                                 if(!(_loc6_ && Boolean(this)))
                                 {
                                    loop0:
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc4_,_loc3_));
                                       addr391:
                                       while(true)
                                       {
                                          if(!§§pop())
                                          {
                                             break loop0;
                                          }
                                          §§push(§§nextname(_loc3_,_loc4_));
                                          if(_loc5_)
                                          {
                                             _loc2_ = §§pop();
                                             if(_loc5_)
                                             {
                                                §§push(_loc2_);
                                                if(_loc6_ && Boolean(_loc3_))
                                                {
                                                }
                                                addr359:
                                                §§push(§§pop() == "onInit");
                                                if(_loc5_ || Boolean(this))
                                                {
                                                   addr375:
                                                   §§push(!§§pop());
                                                }
                                                if(!§§pop())
                                                {
                                                   continue;
                                                }
                                                if(!(_loc5_ || Boolean(this)))
                                                {
                                                   continue;
                                                }
                                             }
                                             addr358:
                                             §§goto(addr359);
                                             §§push(_loc2_);
                                          }
                                          §§push("onProgress");
                                          if(_loc5_ || param1)
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc5_ || Boolean(_loc3_))
                                             {
                                                §§push(!§§pop());
                                                if(_loc5_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc5_)
                                                      {
                                                         §§pop();
                                                         if(!_loc5_)
                                                         {
                                                            continue;
                                                         }
                                                         §§goto(addr358);
                                                      }
                                                   }
                                                }
                                                §§goto(addr375);
                                             }
                                          }
                                          §§goto(addr359);
                                          continue loop0;
                                       }
                                    }
                                    addr390:
                                 }
                                 while(true)
                                 {
                                    _queue.removeEventListener(_listenerTypes[_loc2_],_passThroughEvent);
                                    §§goto(addr390);
                                 }
                              }
                           }
                           addr278:
                           §§pop().removeEventListener(§§pop(),_progressHandler);
                           if(_loc5_)
                           {
                              §§push(_queue);
                           }
                        }
                     }
                     §§goto(addr285);
                     §§push(LoaderEvent.FAIL);
                  }
                  §§goto(addr69);
                  §§push(!§§pop());
               }
               _loc3_ = 0;
               _loc4_ = _listenerTypes;
               while(true)
               {
                  §§push(§§hasnext(_loc4_,_loc3_));
                  if(!(_loc6_ && Boolean(_loc3_)))
                  {
                     if(!§§pop())
                     {
                        if(!(_loc6_ && param1))
                        {
                           if(_loc5_)
                           {
                              if(_loc5_)
                              {
                                 §§push(_queue);
                                 if(_loc5_ || param1)
                                 {
                                    §§push(LoaderEvent.COMPLETE);
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       §§pop().addEventListener(§§pop(),_completeHandler,false,-100,true);
                                       if(!(_loc6_ && Boolean(this)))
                                       {
                                          §§push(_queue);
                                          if(_loc5_)
                                          {
                                             §§push(LoaderEvent.PROGRESS);
                                             if(!_loc6_)
                                             {
                                                §§pop().addEventListener(§§pop(),_progressHandler,false,-100,true);
                                                if(!_loc6_)
                                                {
                                                   §§push(_queue);
                                                   if(_loc5_ || param1)
                                                   {
                                                      §§push(LoaderEvent.FAIL);
                                                      if(_loc5_ || Boolean(_loc2_))
                                                      {
                                                      }
                                                      §§goto(addr285);
                                                   }
                                                }
                                             }
                                             §§goto(addr278);
                                          }
                                          §§goto(addr69);
                                       }
                                       §§goto(addr294);
                                    }
                                    §§pop().addEventListener(§§pop(),_failHandler,false,-100,true);
                                    if(_loc6_)
                                    {
                                       §§goto(addr266);
                                    }
                                 }
                                 §§goto(addr274);
                              }
                           }
                           §§goto(addr294);
                        }
                        §§goto(addr390);
                     }
                     else
                     {
                        §§push(§§nextname(_loc3_,_loc4_));
                        if(_loc5_)
                        {
                           _loc2_ = §§pop();
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              §§push(_loc2_);
                              if(_loc6_ && Boolean(_loc3_))
                              {
                              }
                              addr131:
                              §§push(§§pop() == "onInit");
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 addr140:
                                 §§push(!§§pop());
                              }
                              if(§§pop())
                              {
                                 if(!_loc6_)
                                 {
                                    _queue.addEventListener(_listenerTypes[_loc2_],_passThroughEvent,false,-100,true);
                                 }
                              }
                           }
                           continue;
                        }
                        §§push("onProgress");
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc5_)
                           {
                              §§push(!§§pop());
                              if(!(_loc6_ && Boolean(this)))
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc6_)
                                    {
                                       §§pop();
                                       if(_loc6_ && Boolean(this))
                                       {
                                          continue;
                                       }
                                       §§goto(addr131);
                                       §§push(_loc2_);
                                    }
                                 }
                              }
                              §§goto(addr140);
                           }
                        }
                        §§goto(addr131);
                     }
                  }
                  break;
               }
               §§goto(addr391);
            }
            return;
         }
         §§push(this.vars.integrateProgress == false);
         if(_loc5_ || Boolean(_loc3_))
         {
            §§goto(addr68);
         }
         §§goto(addr69);
      }
      
      override protected function _initHandler(param1:Event) : void
      {
         var awaitingLoad:Boolean;
         var className:String;
         var tempContent:DisplayObject;
         var event:Event;
         var rslPreloader:Object;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc5_ && _loc2_))
         {
            §§push(false);
            if(_loc4_)
            {
               §§pop().§§slot[2] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(null);
                     if(_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(!(_loc5_ && _loc3_))
                        {
                           §§push(§§newactivation());
                           if(_loc5_)
                           {
                           }
                           addr75:
                           §§pop().§§slot[5] = null;
                           §§goto(addr74);
                        }
                        addr66:
                        §§push(§§newactivation());
                        if(_loc4_ || Boolean(param1))
                        {
                           addr74:
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(§§newactivation());
                              if(_loc4_ || Boolean(this))
                              {
                                 §§pop().§§slot[1] = param1;
                                 if(_loc5_)
                                 {
                                 }
                                 addr167:
                                 _load();
                                 if(!_loc5_)
                                 {
                                    §§goto(addr178);
                                 }
                                 else
                                 {
                                    §§goto(addr181);
                                 }
                              }
                              §§goto(addr163);
                           }
                           §§push(§§newactivation());
                           if(!(_loc5_ && _loc2_))
                           {
                              addr118:
                              §§push(_loadOnExitStealth);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(§§pop());
                              }
                           }
                           §§goto(addr163);
                        }
                        §§goto(addr118);
                     }
                     addr62:
                     §§pop().§§slot[4] = §§pop();
                     if(!_loc5_)
                     {
                        §§goto(addr66);
                     }
                     addr135:
                     §§push(§§findproperty(_dump));
                     if(_loc4_ || Boolean(param1))
                     {
                        §§goto(addr157);
                     }
                     §§push(3);
                     if(_loc4_ || Boolean(param1))
                     {
                     }
                     addr157:
                     if(_status != LoaderStatus.DISPOSED)
                     {
                        §§push(1);
                     }
                     §§pop()._dump(§§pop(),_status,true);
                     if(_loc4_)
                     {
                        addr163:
                        if(§§pop().§§slot[2])
                        {
                           if(!_loc5_)
                           {
                              §§goto(addr167);
                           }
                        }
                        addr178:
                        return;
                        §§push(§§newactivation());
                     }
                     §§goto(addr181);
                  }
               }
               if(_stealthMode)
               {
                  if(!_loc5_)
                  {
                     _initted = true;
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr74);
                     }
                     §§goto(addr178);
                  }
                  §§goto(addr167);
               }
               addr181:
               _hasRSL = false;
               try
               {
                  addr184:
                  §§push(§§newactivation());
                  if(!(_loc5_ && _loc3_))
                  {
                     §§pop().§§slot[3] = _loader.content;
                     if(!(_loc5_ && _loc2_))
                     {
                        §§push(§§newactivation());
                        if(_loc4_ || _loc2_)
                        {
                           §§push(getQualifiedClassName(tempContent));
                           if(_loc4_ || Boolean(this))
                           {
                              §§pop().§§slot[4] = §§pop();
                              if(!_loc5_)
                              {
                                 §§push(§§newactivation());
                                 if(!_loc5_)
                                 {
                                    §§push(§§pop().§§slot[4]);
                                    if(!(_loc5_ && Boolean(param1)))
                                    {
                                       if(§§pop().substr(-13) == "__Preloader__")
                                       {
                                          if(!(_loc5_ && _loc2_))
                                          {
                                             §§push(§§newactivation());
                                             if(!(_loc5_ && Boolean(this)))
                                             {
                                                §§pop().§§slot[5] = tempContent["__rslPreloader"];
                                                if(!_loc5_)
                                                {
                                                   §§push(§§newactivation());
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                             }
                                             addr322:
                                             §§pop().§§slot[3].addEventListener(Event.ADDED,_rslAddedHandler);
                                             if(_loc4_ || _loc3_)
                                             {
                                             }
                                          }
                                       }
                                       addr341:
                                       if(!_hasRSL)
                                       {
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       addr341:
                                    }
                                    addr292:
                                    if(§§pop() == "fl.rsl::RSLPreloader")
                                    {
                                       if(_loc4_ || Boolean(this))
                                       {
                                          _hasRSL = true;
                                          if(_loc4_ || Boolean(this))
                                          {
                                          }
                                       }
                                       _rslAddedCount = 0;
                                       if(_loc4_ || Boolean(this))
                                       {
                                       }
                                    }
                                    §§goto(addr341);
                                 }
                              }
                              addr359:
                              _init();
                           }
                           addr285:
                           §§pop().§§slot[4] = §§pop();
                           if(_loc4_)
                           {
                              addr288:
                              §§push(§§newactivation());
                              if(!_loc5_)
                              {
                                 §§goto(addr292);
                                 §§push(§§pop().§§slot[4]);
                              }
                              §§goto(addr322);
                           }
                           §§goto(addr359);
                        }
                        addr280:
                        §§goto(addr285);
                        §§push(getQualifiedClassName(rslPreloader));
                     }
                     §§goto(addr322);
                     §§push(§§newactivation());
                  }
                  if(§§pop().§§slot[5] != null)
                  {
                     if(_loc4_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§goto(addr280);
                        }
                        §§goto(addr322);
                     }
                     §§goto(addr288);
                  }
                  §§goto(addr341);
               }
               catch(error:Error)
               {
                  §§goto(addr341);
               }
               return;
            }
            §§pop().§§slot[2] = §§pop();
            if(!(_loc5_ && _loc3_))
            {
               §§goto(addr135);
            }
            §§goto(addr184);
         }
         §§push(null);
         if(!(_loc5_ && _loc3_))
         {
            §§goto(addr62);
         }
         §§goto(addr75);
      }
      
      protected function _rslAddedHandler(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(this))
         {
            §§push(param1.target is DisplayObject);
            if(!_loc4_)
            {
               §§push(§§pop());
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§pop();
                        if(_loc5_ || _loc2_)
                        {
                           §§push(param1.currentTarget is DisplayObjectContainer);
                           if(_loc5_ || Boolean(this))
                           {
                           }
                        }
                        §§goto(addr103);
                     }
                     addr65:
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                           var _loc2_:* = §§findproperty(_rslAddedCount);
                           var _loc3_:* = _loc2_._rslAddedCount + 1;
                           if(_loc5_)
                           {
                              _loc2_._rslAddedCount = _loc3_;
                           }
                           if(_loc5_)
                           {
                           }
                           addr95:
                           param1.currentTarget.removeEventListener(Event.ADDED,_rslAddedHandler);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr140);
                        }
                        §§goto(addr103);
                     }
                     if(_rslAddedCount > 1)
                     {
                        if(!_loc4_)
                        {
                           §§goto(addr95);
                        }
                     }
                     §§goto(addr103);
                  }
               }
               addr53:
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§pop();
                     if(!_loc4_)
                     {
                        §§push(param1.target.parent == param1.currentTarget);
                     }
                     addr103:
                     if(_status == LoaderStatus.LOADING)
                     {
                        if(_loc4_)
                        {
                        }
                        addr136:
                        _calculateProgress();
                        if(!_loc4_)
                        {
                           addr140:
                           dispatchEvent(new LoaderEvent(LoaderEvent.PROGRESS,this));
                           if(_loc5_ || _loc2_)
                           {
                           }
                        }
                        _completeHandler(null);
                     }
                     return;
                  }
               }
               §§goto(addr65);
            }
            §§goto(addr53);
            §§push(§§pop());
         }
         _content = param1.target;
         if(!(_loc4_ && _loc2_))
         {
            _init();
            if(!(_loc4_ && _loc2_))
            {
               §§goto(addr136);
            }
         }
         §§goto(addr140);
      }
      
      override protected function _passThroughEvent(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(param1.type == "uncaughtError");
            if(!_loc2_)
            {
               §§push(§§pop());
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        §§pop();
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(_suppressUncaughtError(param1));
                           if(_loc3_)
                           {
                              §§push(§§pop());
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  §§push(!§§pop());
                  if(!_loc2_)
                  {
                     §§push(§§pop());
                  }
               }
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     §§pop();
                     if(_loc2_)
                     {
                     }
                     §§goto(addr101);
                  }
               }
               §§goto(addr90);
            }
            addr89:
            addr90:
            if(§§pop())
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  super._passThroughEvent(param1);
               }
            }
            addr101:
            return;
            §§push(!§§pop());
         }
         §§push(param1.target == _queue);
         if(!_loc2_)
         {
            §§goto(addr89);
         }
         §§goto(addr90);
      }
      
      override protected function _progressHandler(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_status == LoaderStatus.LOADING)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§push(_queue == null);
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        if(§§pop())
                        {
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              §§pop();
                              if(_loc4_ && Boolean(_loc3_))
                              {
                              }
                              addr123:
                              _calculateProgress();
                              if(_loc5_)
                              {
                                 §§push(_cachedBytesLoaded == _cachedBytesTotal);
                                 if(_loc5_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc4_ && Boolean(this))
                                    {
                                    }
                                    addr176:
                                    §§push(!§§pop());
                                    if(!_loc4_)
                                    {
                                       addr209:
                                       addr180:
                                       addr179:
                                       if(!§§pop())
                                       {
                                          if(_loc4_ && Boolean(_loc3_))
                                          {
                                          }
                                          addr208:
                                          §§push(!§§pop());
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc4_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                    }
                                    §§pop();
                                    if(!(_loc4_ && Boolean(_loc3_)))
                                    {
                                       addr197:
                                       §§push(_loc3_ == _cachedBytesTotal);
                                       if(!_loc4_)
                                       {
                                          §§goto(addr208);
                                       }
                                       §§goto(addr209);
                                    }
                                 }
                              }
                              addr159:
                              §§push(_loc2_);
                              if(_loc5_ || Boolean(this))
                              {
                                 addr167:
                                 §§push(§§pop() == _cachedBytesLoaded);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    §§goto(addr176);
                                 }
                                 §§goto(addr209);
                              }
                              §§goto(addr197);
                           }
                           §§push(§§pop());
                           if(_loc5_)
                           {
                           }
                           §§goto(addr180);
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§pop();
                           if(_loc5_ || Boolean(this))
                           {
                              §§goto(addr159);
                           }
                        }
                        §§goto(addr179);
                     }
                     §§goto(addr209);
                  }
                  addr71:
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                        _checkRequiredLoaders();
                        if(_loc4_)
                        {
                        }
                        addr87:
                        §§push(_cachedBytesLoaded);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           _loc2_ = §§pop();
                           if(_loc5_)
                           {
                              §§push(_cachedBytesTotal);
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 _loc3_ = §§pop();
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    §§goto(addr123);
                                 }
                                 §§goto(addr197);
                              }
                              §§goto(addr167);
                           }
                           §§goto(addr209);
                        }
                        §§goto(addr197);
                     }
                  }
                  if(_dispatchProgress)
                  {
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        §§goto(addr87);
                     }
                     §§goto(addr197);
                  }
                  else
                  {
                     _cacheIsDirty = true;
                  }
               }
               dispatchEvent(new LoaderEvent(LoaderEvent.PROGRESS,this));
               if(!_loc4_)
               {
                  §§goto(addr209);
               }
            }
            return;
         }
         §§push(_initted);
         if(_loc5_)
         {
            §§goto(addr71);
         }
         §§goto(addr176);
      }
      
      protected function _init() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SoundTransform = null;
         if(_loc3_)
         {
            _determineScriptAccess();
            if(_loc2_)
            {
            }
            addr207:
            _loader.addEventListener(Event.REMOVED_FROM_STAGE,_captureFirstEvent,true,1000,true);
            if(_loc3_)
            {
               addr217:
               _sprite.removeChild(_loader);
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr255);
            }
            §§goto(addr227);
         }
         if(!_scriptAccessDenied)
         {
            if(_loc3_ || _loc2_)
            {
               §§push(_hasRSL);
               if(_loc3_ || Boolean(this))
               {
                  if(!§§pop())
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _content = _loader.content;
                        if(_loc3_)
                        {
                        }
                        addr59:
                        §§push(this.vars.autoPlay == false);
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           §§push(§§pop());
                           if(_loc3_ || _loc3_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    §§pop();
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(_content is MovieClip);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr171);
                              }
                           }
                           addr163:
                           if(§§pop())
                           {
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 addr171:
                                 §§pop();
                                 if(!(_loc2_ && Boolean(_loc1_)))
                                 {
                                    §§push(this.vars.suppressInitReparentEvents == true);
                                 }
                                 §§goto(addr227);
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              addr103:
                              _loc1_ = _content.soundTransform;
                              if(_loc3_ || Boolean(this))
                              {
                                 _loc1_.volume = 0;
                                 if(_loc3_ || _loc3_)
                                 {
                                    _content.soundTransform = _loc1_;
                                    if(_loc3_)
                                    {
                                    }
                                 }
                                 _content.stop();
                              }
                           }
                        }
                        _checkRequiredLoaders();
                        if(!_loc2_)
                        {
                           §§goto(addr142);
                        }
                        §§goto(addr207);
                     }
                  }
                  if(_content != null)
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr59);
                     }
                     §§goto(addr103);
                  }
                  addr142:
                  if(_loader.parent == _sprite)
                  {
                     if(!_loc2_)
                     {
                        §§push(_sprite.stage == null);
                        if(!_loc2_)
                        {
                           §§push(!§§pop());
                           if(_loc3_ || _loc2_)
                           {
                              §§goto(addr163);
                              §§push(§§pop());
                           }
                        }
                     }
                     §§goto(addr217);
                  }
                  addr227:
                  addr255:
                  super._initHandler(null);
                  return;
               }
               if(§§pop())
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _sprite.addEventListener(Event.ADDED_TO_STAGE,_captureFirstEvent,true,1000,true);
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr207);
                     }
                     §§goto(addr217);
                  }
               }
               §§goto(addr217);
            }
            addr245:
            _loader.visible = true;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr217);
         }
         else
         {
            _content = _loader;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr245);
            }
         }
         §§goto(addr217);
      }
      
      protected function _captureFirstEvent(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            param1.stopImmediatePropagation();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr30);
         }
         param1.currentTarget.removeEventListener(param1.type,_captureFirstEvent);
         addr30:
      }
      
      override protected function _calculateProgress() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(§§findproperty(_cachedBytesLoaded));
            if(_loc1_)
            {
               addr29:
               if(!_stealthMode)
               {
                  §§push(_loader.contentLoaderInfo.bytesLoaded);
               }
               §§pop()._cachedBytesLoaded = §§pop();
               if(_loc1_)
               {
                  if(_loader.contentLoaderInfo.bytesTotal != 0)
                  {
                     if(_loc1_)
                     {
                        _cachedBytesTotal = _loader.contentLoaderInfo.bytesTotal;
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     addr392:
                     §§push(_hasRSL);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(§§pop());
                        if(!_loc2_)
                        {
                           §§push(§§pop());
                           if(!_loc2_)
                           {
                              addr406:
                              if(§§pop())
                              {
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr459);
                              }
                              addr427:
                              §§push(§§pop());
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              addr456:
                              if(§§pop())
                              {
                                 if(_loc1_)
                                 {
                                    §§goto(addr459);
                                 }
                              }
                           }
                           addr435:
                           if(!§§pop())
                           {
                              if(_loc1_ || _loc1_)
                              {
                                 addr443:
                                 §§pop();
                                 §§goto(addr480);
                              }
                           }
                        }
                        addr414:
                        §§pop();
                        if(_loc1_ || Boolean(this))
                        {
                        }
                        §§goto(addr494);
                     }
                     if(§§pop())
                     {
                        if(_loc1_ || _loc1_)
                        {
                           addr480:
                           if(!_loc2_)
                           {
                              addr446:
                              §§push(!_initted);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 addr455:
                                 §§goto(addr456);
                                 §§push(§§pop());
                              }
                           }
                           _cachedBytesLoaded = int(_cachedBytesLoaded * 0.99);
                           if(_loc1_ || _loc2_)
                           {
                              addr494:
                              _cacheIsDirty = false;
                           }
                        }
                        §§goto(addr459);
                     }
                     §§goto(addr494);
                  }
                  §§push(_cachedBytesTotal < _cachedBytesLoaded);
                  if(_loc1_)
                  {
                     §§push(§§pop());
                     if(!_loc2_)
                     {
                        if(!§§pop())
                        {
                           if(_loc1_)
                           {
                              §§pop();
                              if(!_loc2_)
                              {
                                 §§push(_loaderCompleted);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop());
                                    if(_loc2_ && _loc1_)
                                    {
                                    }
                                    addr254:
                                    §§push(§§pop());
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc1_)
                                          {
                                             §§pop();
                                             if(_loc1_ || Boolean(this))
                                             {
                                                §§push(!_initted);
                                                if(_loc1_ || _loc2_)
                                                {
                                                   addr282:
                                                   §§push(§§pop());
                                                   if(_loc1_ || Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr456);
                                                }
                                                addr311:
                                                §§push(§§pop());
                                                if(!(_loc2_ && _loc1_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc1_)
                                                      {
                                                      }
                                                      §§goto(addr443);
                                                   }
                                                   addr344:
                                                   §§push(§§pop());
                                                   if(!_loc2_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!_loc2_)
                                                         {
                                                            §§pop();
                                                            if(_loc1_ || Boolean(this))
                                                            {
                                                               addr359:
                                                               §§push(_queue.auditedSize);
                                                               if(!(_loc2_ && Boolean(this)))
                                                               {
                                                                  §§push(!§§pop());
                                                                  if(_loc1_ || Boolean(this))
                                                                  {
                                                                  }
                                                                  §§goto(addr414);
                                                               }
                                                            }
                                                            §§goto(addr459);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr456);
                                                }
                                                §§goto(addr406);
                                             }
                                             addr383:
                                             _cachedBytesTotal = uint(this.vars.estimatedBytes);
                                             if(!_loc2_)
                                             {
                                                §§goto(addr392);
                                             }
                                             §§goto(addr494);
                                          }
                                          §§pop();
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             addr330:
                                             §§push(_queue);
                                             if(_loc1_)
                                             {
                                                addr336:
                                                §§push(§§pop().status <= LoaderStatus.COMPLETED);
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   §§goto(addr344);
                                                }
                                                §§goto(addr392);
                                             }
                                             §§goto(addr359);
                                          }
                                          §§goto(addr392);
                                       }
                                       addr375:
                                       if(§§pop())
                                       {
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§goto(addr383);
                                          }
                                          §§goto(addr446);
                                       }
                                       §§goto(addr392);
                                    }
                                    §§goto(addr435);
                                 }
                                 addr172:
                                 §§push(§§pop());
                                 if(_loc1_)
                                 {
                                    addr175:
                                    if(§§pop())
                                    {
                                       if(_loc1_ || _loc1_)
                                       {
                                          §§push(_queue);
                                          if(_loc1_)
                                          {
                                             §§push(§§pop().status);
                                             if(!(_loc2_ && Boolean(this)))
                                             {
                                                §§push(LoaderStatus.COMPLETED);
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   if(§§pop() <= §§pop())
                                                   {
                                                      if(!(_loc2_ && _loc2_))
                                                      {
                                                         _cachedBytesLoaded += _queue.bytesLoaded;
                                                         if(!(_loc2_ && _loc1_))
                                                         {
                                                            addr224:
                                                            _cachedBytesTotal += _queue.bytesTotal;
                                                            if(!_loc1_)
                                                            {
                                                               §§goto(addr359);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr494);
                                                   }
                                                }
                                                §§goto(addr392);
                                             }
                                          }
                                          §§goto(addr336);
                                       }
                                       §§goto(addr383);
                                    }
                                    else
                                    {
                                       §§push(uint(this.vars.estimatedBytes) > _cachedBytesLoaded);
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          §§goto(addr254);
                                       }
                                    }
                                    §§goto(addr443);
                                 }
                                 §§push(!§§pop());
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§goto(addr311);
                                 }
                              }
                              addr84:
                              _cachedBytesTotal = _cachedBytesLoaded;
                              if(!(_loc2_ && _loc1_))
                              {
                                 addr94:
                                 if(this.vars.integrateProgress == false)
                                 {
                                    if(_loc2_)
                                    {
                                       §§goto(addr224);
                                    }
                                 }
                                 else
                                 {
                                    §§push(_queue);
                                    if(_loc1_)
                                    {
                                       §§push(null);
                                       if(!_loc2_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(!§§pop());
                                             if(_loc1_)
                                             {
                                                §§push(§§pop());
                                                if(!_loc2_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc1_ || _loc1_)
                                                      {
                                                         §§pop();
                                                         if(!(_loc2_ && _loc1_))
                                                         {
                                                            §§push(uint(this.vars.estimatedBytes) < _cachedBytesLoaded);
                                                            if(!_loc2_)
                                                            {
                                                               §§push(§§pop());
                                                               if(!_loc2_)
                                                               {
                                                                  if(!§§pop())
                                                                  {
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§pop();
                                                                        if(_loc1_ || _loc2_)
                                                                        {
                                                                           addr161:
                                                                           §§push(_queue);
                                                                           if(_loc1_ || _loc2_)
                                                                           {
                                                                              §§push(§§pop().auditedSize);
                                                                              if(!_loc2_)
                                                                              {
                                                                                 §§goto(addr172);
                                                                              }
                                                                           }
                                                                           §§goto(addr359);
                                                                        }
                                                                        §§goto(addr330);
                                                                     }
                                                                     §§goto(addr282);
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr455);
                                                         }
                                                         §§goto(addr383);
                                                      }
                                                      addr459:
                                                      §§pop();
                                                      if(_loc1_)
                                                      {
                                                         §§push(_cachedBytesLoaded == _cachedBytesTotal);
                                                      }
                                                      return;
                                                   }
                                                   §§goto(addr175);
                                                }
                                                §§goto(addr435);
                                             }
                                          }
                                          §§goto(addr375);
                                       }
                                       addr300:
                                       §§push(§§pop() == §§pop());
                                       if(!_loc2_)
                                       {
                                          §§goto(addr172);
                                       }
                                       §§goto(addr344);
                                    }
                                    addr299:
                                    §§goto(addr300);
                                    §§push(null);
                                 }
                                 §§goto(addr406);
                              }
                              §§goto(addr392);
                           }
                        }
                        if(§§pop())
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§goto(addr84);
                           }
                           §§goto(addr161);
                        }
                        §§goto(addr94);
                     }
                     if(!§§pop())
                     {
                        if(_loc1_)
                        {
                           §§pop();
                           if(_loc2_)
                           {
                           }
                           §§goto(addr359);
                        }
                        §§goto(addr172);
                     }
                     §§goto(addr375);
                  }
                  §§goto(addr427);
               }
               §§push(_queue);
               if(!_loc2_)
               {
                  §§goto(addr299);
               }
               §§goto(addr359);
            }
            §§push(0);
            if(_loc1_)
            {
            }
            §§goto(addr29);
         }
         §§push(_content == null);
         if(_loc1_)
         {
            §§goto(addr406);
         }
         §§goto(addr392);
      }
      
      public function getChildren(param1:Boolean = false, param2:Boolean = false) : Array
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(_queue);
            if(_loc3_ || param2)
            {
               §§goto(addr40);
            }
            addr33:
            addr40:
            if(§§pop() == null)
            {
               §§push([]);
            }
            return §§pop();
            §§push(§§pop().getChildren(param1,param2));
         }
         §§goto(addr33);
         §§push(_queue);
      }
      
      public function getSWFChild(param1:String) : DisplayObject
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(!_scriptAccessDenied);
            if(!(_loc2_ && _loc3_))
            {
               if(§§pop())
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr54);
            }
            §§pop();
            if(!_loc2_)
            {
               addr54:
               if(!§§pop())
               {
                  §§push(null);
               }
               return §§pop();
               §§push(_content is DisplayObjectContainer);
            }
         }
         §§goto(addr54);
         §§push(DisplayObjectContainer(_content).getChildByName(param1));
      }
      
      protected function _suppressUncaughtError(param1:Event) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc2_)
         {
            §§push(param1 is LoaderEvent);
            if(!_loc3_)
            {
               if(§§pop())
               {
                  if(_loc4_)
                  {
                  }
                  §§goto(addr99);
               }
               addr46:
               if(§§pop())
               {
                  if(_loc4_ || _loc2_)
                  {
                     param1 = LoaderEvent(param1).data as Event;
                  }
               }
               if(param1.type == "uncaughtError")
               {
                  if(_loc4_ || Boolean(this))
                  {
                     if(_lastPTUncaughtError == (_lastPTUncaughtError = param1))
                     {
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§push(true);
                           if(!_loc3_)
                           {
                              addr99:
                              return §§pop();
                           }
                        }
                        §§goto(addr139);
                     }
                  }
                  addr102:
                  if(this.vars.suppressUncaughtErrors == true)
                  {
                     if(_loc4_)
                     {
                        param1.preventDefault();
                        if(_loc4_)
                        {
                        }
                        addr129:
                        §§push(true);
                        if(_loc4_ || Boolean(this))
                        {
                           return §§pop();
                        }
                        §§goto(addr139);
                     }
                  }
               }
               addr139:
               return §§pop();
               §§push(false);
            }
            §§pop();
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(LoaderEvent(param1).data is Event);
               if(!_loc3_)
               {
                  §§goto(addr46);
               }
               §§goto(addr139);
            }
            §§goto(addr102);
         }
         param1.stopImmediatePropagation();
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr129);
         }
         else
         {
            §§goto(addr46);
         }
      }
   }
}

