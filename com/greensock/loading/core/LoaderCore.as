package com.greensock.loading.core
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.LoaderStatus;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.ProgressEvent;
   import flash.net.LocalConnection;
   import flash.system.Capabilities;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class LoaderCore extends EventDispatcher
   {
      protected static var _types:Object;
      
      protected static var _listenerTypes:Object;
      
      protected static var _isLocal:Boolean;
      
      protected static var _extensions:Object;
      
      protected static var _globalRootLoader:LoaderMax;
      
      public static const version:Number = 1.87;
      
      protected static var _rootLookup:Dictionary;
      
      protected static var _loaderCount:uint = 0;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         version = 1.87;
         if(!(_loc1_ && _loc2_))
         {
            _loaderCount = 0;
            if(_loc1_)
            {
            }
         }
         _rootLookup = new Dictionary(false);
         if(_loc2_)
         {
            _listenerTypes = {
               "onOpen":"open",
               "onInit":"init",
               "onComplete":"complete",
               "onProgress":"progress",
               "onCancel":"cancel",
               "onFail":"fail",
               "onError":"error",
               "onSecurityError":"securityError",
               "onHTTPStatus":"httpStatus",
               "onIOError":"ioError",
               "onScriptAccessDenied":"scriptAccessDenied",
               "onChildOpen":"childOpen",
               "onChildCancel":"childCancel",
               "onChildComplete":"childComplete",
               "onChildProgress":"childProgress",
               "onChildFail":"childFail",
               "onRawLoad":"rawLoad",
               "onUncaughtError":"uncaughtError"
            };
            if(_loc2_ || LoaderCore)
            {
               _types = {};
               if(_loc2_ || LoaderCore)
               {
               }
            }
         }
         _extensions = {};
      }
      
      protected var _prePauseStatus:int;
      
      public var name:String;
      
      protected var _dispatchChildProgress:Boolean;
      
      protected var _status:int;
      
      protected var _type:String;
      
      protected var _auditedSize:Boolean;
      
      protected var _dispatchProgress:Boolean;
      
      public var vars:Object;
      
      protected var _cachedBytesTotal:uint;
      
      protected var _time:uint;
      
      protected var _content:*;
      
      protected var _rootLoader:LoaderMax;
      
      protected var _cacheIsDirty:Boolean;
      
      protected var _cachedBytesLoaded:uint;
      
      public var autoDispose:Boolean;
      
      public function LoaderCore(param1:Object = null)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:* = null;
         if(_loc5_)
         {
            super();
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(this);
               if(!(_loc6_ && _loc3_))
               {
                  addr43:
                  if(param1 == null)
                  {
                     §§push({});
                  }
                  §§pop().vars = §§pop();
                  if(_loc5_ || Boolean(this))
                  {
                     if(this.vars.isGSVars)
                     {
                        if(_loc6_)
                        {
                        }
                        §§goto(addr315);
                     }
                     addr64:
                     §§push(this);
                     if(!(_loc6_ && _loc3_))
                     {
                        §§push(this.vars.name == undefined);
                        if(_loc5_)
                        {
                           §§push(!§§pop());
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    §§pop();
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       §§push(String(this.vars.name) == "");
                                       if(_loc6_)
                                       {
                                       }
                                    }
                                 }
                              }
                           }
                           addr114:
                           addr156:
                           if(!§§pop())
                           {
                              §§push("loader");
                              if(_loc5_ || Boolean(this))
                              {
                                 var _loc3_:* = §§findproperty(_loaderCount);
                                 §§push(Number(_loc3_._loaderCount));
                                 if(_loc5_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc6_)
                                    {
                                       §§push(§§pop() + 1);
                                    }
                                    var _loc4_:* = §§pop();
                                    if(!_loc6_)
                                    {
                                       _loc3_._loaderCount = _loc4_;
                                    }
                                 }
                                 §§push(§§pop() + §§pop());
                              }
                              §§push(§§pop());
                           }
                           §§pop().name = §§pop();
                           if(_loc5_ || Boolean(param1))
                           {
                              _cachedBytesLoaded = 0;
                              if(_loc5_)
                              {
                                 §§push(§§findproperty(_cachedBytesTotal));
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    addr208:
                                    if(uint(this.vars.estimatedBytes) == 0)
                                    {
                                       §§push(LoaderMax.defaultEstimatedBytes);
                                       if(!(_loc6_ && Boolean(param1)))
                                       {
                                          addr207:
                                          §§push(§§pop());
                                       }
                                    }
                                    §§pop()._cachedBytesTotal = §§pop();
                                    if(_loc5_)
                                    {
                                       this.autoDispose = Boolean(this.vars.autoDispose == true);
                                       if(_loc5_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 §§push(uint(this.vars.estimatedBytes));
                                 if(!(_loc5_ || _loc3_))
                                 {
                                    §§goto(addr207);
                                 }
                                 §§goto(addr208);
                              }
                              _isLocal = Boolean(Capabilities.playerType == "Desktop" || new LocalConnection().domain == "localhost");
                              addr456:
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 addr359:
                                 §§push(§§findproperty(_rootLoader));
                                 if(_loc5_ || Boolean(this))
                                 {
                                    §§goto(addr382);
                                 }
                                 addr382:
                                 if(!(this.vars.requireWithRoot is DisplayObject))
                                 {
                                    §§push(_globalRootLoader);
                                 }
                                 §§pop()._rootLoader = §§pop();
                                 if(_loc6_ && Boolean(this))
                                 {
                                 }
                                 addr459:
                                 _loc3_ = 0;
                                 _loc4_ = _listenerTypes;
                                 for(_loc3_ in _loc4_)
                                 {
                                    §§push(_loc3_);
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       _loc2_ = §§pop();
                                       if(_loc6_)
                                       {
                                          continue;
                                       }
                                       §§push(_loc2_);
                                    }
                                    §§push(§§pop() in this.vars);
                                    if(_loc5_ || Boolean(_loc3_))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc5_)
                                          {
                                          }
                                       }
                                       addr504:
                                       if(§§pop())
                                       {
                                          if(_loc5_ || Boolean(_loc3_))
                                          {
                                             addr519:
                                             this.addEventListener(_listenerTypes[_loc2_],this.vars[_loc2_],false,0,true);
                                          }
                                       }
                                       continue;
                                    }
                                    §§pop();
                                    if(_loc5_)
                                    {
                                       §§goto(addr504);
                                       §§push(this.vars[_loc2_] is Function);
                                    }
                                    §§goto(addr519);
                                 }
                                 if(_loc5_)
                                 {
                                    _rootLoader.append(this);
                                 }
                                 return;
                                 §§push(_rootLookup[this.vars.requireWithRoot]);
                              }
                              _rootLoader.skipFailed = false;
                              §§goto(addr459);
                           }
                           §§push(_rootLoader);
                           if(!(_loc6_ && Boolean(this)))
                           {
                              if(§§pop() == null)
                              {
                                 if(_loc5_)
                                 {
                                    addr402:
                                    _rootLookup[this.vars.requireWithRoot] = _rootLoader = new LoaderMax();
                                    if(_loc6_ && Boolean(param1))
                                    {
                                    }
                                    §§goto(addr456);
                                 }
                                 §§push(_rootLoader);
                                 if(_loc5_)
                                 {
                                    §§push("subloaded_swf_");
                                    if(!_loc6_)
                                    {
                                       if(this.vars.requireWithRoot.loaderInfo != null)
                                       {
                                          if(_loc5_ || Boolean(_loc2_))
                                          {
                                          }
                                          addr453:
                                          §§pop().name = §§pop();
                                          if(!_loc6_)
                                          {
                                             §§goto(addr456);
                                          }
                                       }
                                       else
                                       {
                                          §§push(String(_loaderCount));
                                       }
                                       addr452:
                                       §§goto(addr453);
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§goto(addr452);
                                    §§push(this.vars.requireWithRoot.loaderInfo.url);
                                 }
                              }
                              §§goto(addr382);
                           }
                           §§goto(addr456);
                        }
                        §§goto(addr114);
                        §§push(!§§pop());
                     }
                     §§push(this.vars.name);
                     if(_loc5_ || Boolean(param1))
                     {
                     }
                     §§goto(addr156);
                  }
                  §§push(§§findproperty(_status));
                  if(_loc5_ || Boolean(this))
                  {
                     addr258:
                     if(this.vars.paused != true)
                     {
                        §§push(LoaderStatus.READY);
                        if(_loc5_ || Boolean(param1))
                        {
                           addr257:
                           §§push(§§pop());
                        }
                     }
                     §§pop()._status = §§pop();
                     if(_loc5_ || Boolean(_loc2_))
                     {
                     }
                     _globalRootLoader = new LoaderMax({
                        "name":"root",
                        "__isRoot":true
                     });
                     if(_loc5_)
                     {
                        §§goto(addr456);
                     }
                     §§goto(addr114);
                  }
                  §§push(LoaderStatus.PAUSED);
                  if(!_loc6_)
                  {
                     §§push(§§pop());
                     if(_loc6_)
                     {
                        §§goto(addr257);
                     }
                  }
                  §§goto(addr258);
               }
               §§goto(addr43);
               §§push(param1);
            }
            _auditedSize = Boolean(uint(this.vars.estimatedBytes) != 0 && this.vars.auditSize != true);
            if(_loc5_)
            {
               if(_globalRootLoader == null)
               {
                  if(!_loc6_)
                  {
                     if(this.vars.__isRoot == true)
                     {
                        if(_loc5_ || Boolean(this))
                        {
                           addr315:
                           return;
                        }
                     }
                     else
                     {
                        §§goto(addr258);
                     }
                  }
                  §§goto(addr402);
               }
               §§goto(addr359);
            }
            §§goto(addr114);
         }
         this.vars = this.vars.vars;
         if(!_loc6_)
         {
            §§goto(addr64);
         }
         §§goto(addr382);
      }
      
      protected static function _activateClass(param1:String, param2:Class, param3:String) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!_loc7_)
         {
            §§push(param1);
            if(!(_loc7_ && Boolean(param1)))
            {
               §§push("");
               if(!(_loc7_ && Boolean(param2)))
               {
                  if(§§pop() != §§pop())
                  {
                     if(!(_loc7_ && LoaderCore))
                     {
                        _types[param1.toLowerCase()] = param2;
                     }
                  }
               }
               §§goto(addr53);
            }
            addr52:
            addr53:
            var _loc4_:Array = §§pop().split(§§pop());
            var _loc5_:* = int(_loc4_.length);
            while(true)
            {
               §§push(_loc5_);
               if(_loc6_ || Boolean(param3))
               {
                  §§push(§§pop() - 1);
                  if(_loc7_)
                  {
                  }
                  addr101:
                  if(§§pop() <= -1)
                  {
                     break;
                  }
                  _extensions[_loc4_[_loc5_]] = param2;
                  if(!_loc6_)
                  {
                     break;
                  }
                  continue;
               }
               §§push(§§pop());
               if(_loc6_ || LoaderCore)
               {
                  §§push(§§pop());
                  if(_loc6_)
                  {
                  }
                  §§goto(addr101);
               }
               _loc5_ = §§pop();
               §§goto(addr101);
            }
            return true;
            §§push(",");
         }
         §§goto(addr52);
         §§push(param3);
      }
      
      protected function _errorHandler(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:Object = param1.target;
         if(_loc5_)
         {
            §§push(param1 is LoaderEvent);
            if(_loc5_)
            {
               if(§§pop())
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               §§goto(addr41);
            }
            §§pop();
            if(_loc5_)
            {
               addr41:
               addr48:
               if(!§§pop())
               {
                  §§push(this);
               }
               _loc2_ = §§pop();
               var _loc3_:* = "";
               if(_loc5_ || Boolean(_loc3_))
               {
                  §§push(Boolean(param1.hasOwnProperty("error")));
                  if(_loc5_)
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              §§pop();
                              if(_loc5_)
                              {
                                 §§push(Object(param1).error is Error);
                                 if(_loc5_)
                                 {
                                 }
                              }
                           }
                           addr162:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              §§push(Object(param1).error.message);
                              if(_loc5_ || Boolean(this))
                              {
                                 _loc3_ = §§pop();
                                 if(_loc5_ || Boolean(param1))
                                 {
                                 }
                                 §§goto(addr246);
                              }
                              else
                              {
                                 addr125:
                                 _loc3_ = §§pop();
                                 if(_loc5_)
                                 {
                                 }
                              }
                              §§goto(addr232);
                           }
                           §§goto(addr225);
                        }
                        else if(param1.hasOwnProperty("text"))
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr125);
                              §§push(Object(param1).text);
                           }
                        }
                        §§push(param1.type == LoaderEvent.ERROR);
                        if(!_loc4_)
                        {
                           §§push(!§§pop());
                           if(_loc5_)
                           {
                           }
                        }
                        §§goto(addr174);
                     }
                     §§goto(addr163);
                  }
                  §§push(§§pop());
                  if(_loc5_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc4_)
                           {
                           }
                           §§goto(addr204);
                        }
                        §§goto(addr166);
                     }
                     §§goto(addr162);
                  }
                  addr163:
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        addr166:
                        §§pop();
                        if(!_loc4_)
                        {
                           §§push(this.hasEventListener(param1.type));
                        }
                        §§goto(addr232);
                     }
                  }
                  §§goto(addr174);
               }
               §§push(param1.type == LoaderEvent.FAIL);
               if(_loc5_)
               {
                  §§push(!§§pop());
                  if(!_loc4_)
                  {
                     §§goto(addr162);
                  }
               }
               addr174:
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     dispatchEvent(new LoaderEvent(param1.type,_loc2_,_loc3_,param1));
                     if(_loc5_ || Boolean(_loc3_))
                     {
                     }
                     §§goto(addr225);
                  }
                  §§goto(addr232);
               }
               if(param1.type != "uncaughtError")
               {
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     addr204:
                     trace("----\nError on " + this.toString() + ": " + _loc3_ + "\n----");
                     if(_loc5_)
                     {
                     }
                     §§goto(addr232);
                  }
                  addr225:
                  if(this.hasEventListener(LoaderEvent.ERROR))
                  {
                     if(_loc5_)
                     {
                        addr232:
                        dispatchEvent(new LoaderEvent(LoaderEvent.ERROR,_loc2_,this.toString() + " > " + _loc3_,param1));
                        §§goto(addr246);
                     }
                  }
                  §§goto(addr246);
               }
               addr246:
               return;
               §§push(Boolean(this.hasOwnProperty("getChildren")));
            }
         }
         §§goto(addr48);
         §§push(param1.target);
      }
      
      protected function _failHandler(param1:Event, param2:Boolean = true) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:Object = null;
         if(!_loc4_)
         {
            _dump(0,LoaderStatus.FAILED);
            if(!_loc4_)
            {
               if(param2)
               {
                  if(!_loc4_)
                  {
                     _errorHandler(param1);
                     if(_loc4_ && Boolean(_loc3_))
                     {
                     }
                  }
               }
               else
               {
                  _loc3_ = param1.target;
               }
               dispatchEvent(new LoaderEvent(LoaderEvent.FAIL,param1 is LoaderEvent && Boolean(this.hasOwnProperty("getChildren")) ? param1.target : this,this.toString() + " > " + (param1 as Object).text,param1));
            }
         }
      }
      
      protected function _completeHandler(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            _cachedBytesLoaded = _cachedBytesTotal;
            if(_loc2_)
            {
               if(_status != LoaderStatus.COMPLETED)
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr78:
               dispatchEvent(new LoaderEvent(LoaderEvent.COMPLETE,this));
               if(!(_loc3_ && _loc3_))
               {
                  if(this.autoDispose)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr99);
               }
            }
            §§goto(addr97);
         }
         dispatchEvent(new LoaderEvent(LoaderEvent.PROGRESS,this));
         if(!(_loc3_ && _loc3_))
         {
            _status = LoaderStatus.COMPLETED;
            if(!_loc3_)
            {
               _time = getTimer() - _time;
               if(!_loc3_)
               {
                  §§goto(addr78);
               }
               addr97:
               dispose();
               §§goto(addr99);
            }
         }
         addr99:
      }
      
      public function get rootLoader() : LoaderMax
      {
         return _rootLoader;
      }
      
      protected function _progressHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(param1 is ProgressEvent);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     _cachedBytesLoaded = (param1 as ProgressEvent).bytesLoaded;
                     if(_loc2_)
                     {
                        _cachedBytesTotal = (param1 as ProgressEvent).bytesTotal;
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(_auditedSize);
                           if(_loc2_ || Boolean(this))
                           {
                              if(!§§pop())
                              {
                                 if(_loc2_ || _loc3_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr115);
                        }
                        §§goto(addr109);
                     }
                  }
                  _auditedSize = true;
                  if(!_loc3_)
                  {
                     dispatchEvent(new Event("auditedSize"));
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr134);
                  }
               }
            }
            §§goto(addr101);
         }
         §§push(_dispatchProgress);
         if(!_loc3_)
         {
            §§push(§§pop());
            if(_loc2_)
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr101:
                        §§pop();
                        if(_loc2_ || Boolean(this))
                        {
                           addr109:
                           §§push(_status == LoaderStatus.LOADING);
                           if(_loc2_)
                           {
                              §§goto(addr115);
                           }
                           addr115:
                           if(§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§pop();
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    addr134:
                                    §§push(_cachedBytesLoaded == _cachedBytesTotal);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 §§goto(addr155);
                              }
                              addr139:
                              §§push(!§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc2_ || _loc2_)
                              {
                                 dispatchEvent(new LoaderEvent(LoaderEvent.PROGRESS,this));
                              }
                           }
                           §§goto(addr155);
                        }
                        addr155:
                        return;
                     }
                     §§goto(addr139);
                  }
               }
            }
         }
         §§goto(addr115);
      }
      
      public function dispose(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(§§findproperty(_dump));
            if(_loc2_ || Boolean(this))
            {
               addr37:
               if(!param1)
               {
                  §§push(2);
               }
               §§pop()._dump(§§pop(),LoaderStatus.DISPOSED);
            }
            §§push(3);
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
      }
      
      public function get bytesTotal() : uint
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(_cacheIsDirty)
            {
               if(!_loc2_)
               {
                  _calculateProgress();
               }
            }
         }
         return _cachedBytesTotal;
      }
      
      public function resume() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.paused = false;
            if(!(_loc1_ && _loc2_))
            {
               load(false);
            }
         }
      }
      
      public function get paused() : Boolean
      {
         return Boolean(_status == LoaderStatus.PAUSED);
      }
      
      protected function _calculateProgress() : void
      {
      }
      
      public function get progress() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.bytesTotal);
            if(_loc2_ || _loc2_)
            {
               addr91:
               if(§§pop() != 0)
               {
                  §§goto(addr92);
               }
               else
               {
                  §§push(_status);
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop() != LoaderStatus.COMPLETED)
                     {
                        §§push(0);
                     }
                  }
               }
               addr92:
               if(_loc2_)
               {
                  §§push(_cachedBytesLoaded);
               }
               return §§pop();
               §§push(§§pop());
            }
            §§push(§§pop() / _cachedBytesTotal);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(§§pop());
               if(_loc1_)
               {
               }
            }
            §§goto(addr92);
         }
         §§push(1);
         if(_loc2_ || _loc2_)
         {
            §§push(§§pop());
            if(_loc1_ && _loc1_)
            {
            }
         }
         else
         {
            §§goto(addr91);
         }
         §§goto(addr92);
      }
      
      public function prioritize(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event("prioritize"));
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr114);
         }
         §§push(param1);
         if(!_loc3_)
         {
            §§push(§§pop());
            if(!(_loc3_ && _loc2_))
            {
               §§push(§§pop());
               if(!(_loc3_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§pop();
                        if(_loc2_ || _loc3_)
                        {
                           §§push(_status);
                           if(!_loc3_)
                           {
                              §§push(LoaderStatus.COMPLETED);
                              if(_loc2_ || param1)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc3_ && param1)
                                    {
                                    }
                                 }
                                 §§goto(addr122);
                              }
                              addr114:
                              §§goto(addr112);
                           }
                           addr112:
                           §§goto(addr123);
                        }
                        §§goto(addr114);
                     }
                     addr123:
                     §§goto(addr111);
                  }
               }
               addr93:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr114);
            }
            §§pop();
            if(_loc2_ || Boolean(this))
            {
               addr111:
               §§push(_status == LoaderStatus.LOADING);
               if(_loc2_ || _loc2_)
               {
                  addr122:
                  §§push(!§§pop());
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     load(false);
                  }
               }
               return;
            }
            §§goto(addr114);
         }
         §§goto(addr93);
         §§push(§§pop());
      }
      
      override public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_ || Boolean(param1))
         {
            §§push(param1);
            if(!_loc7_)
            {
               §§push(LoaderEvent.PROGRESS);
               if(_loc6_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        _dispatchProgress = true;
                        if(_loc7_)
                        {
                        }
                        addr94:
                        super.addEventListener(param1,param2,param3,param4,param5);
                     }
                     else
                     {
                        addr89:
                        _dispatchChildProgress = true;
                        if(_loc6_)
                        {
                           §§goto(addr94);
                        }
                     }
                  }
                  else
                  {
                     §§push(param1);
                  }
                  §§goto(addr101);
               }
               §§goto(addr51);
            }
            addr51:
            §§push(§§pop() == §§pop());
            if(_loc6_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(_loc6_ || Boolean(this))
                  {
                  }
               }
               addr86:
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     §§goto(addr89);
                  }
               }
               §§goto(addr94);
            }
            §§pop();
            if(_loc6_ || Boolean(this))
            {
            }
            addr101:
            return;
            §§push(LoaderEvent.CHILD_PROGRESS);
         }
         §§goto(addr86);
         §§push(this is LoaderMax);
      }
      
      public function get bytesLoaded() : uint
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            if(_cacheIsDirty)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr27);
         }
         _calculateProgress();
         addr27:
         return _cachedBytesLoaded;
      }
      
      protected function _dump(param1:int = 0, param2:int = 0, param3:Boolean = false) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc5_:* = null;
         if(_loc9_)
         {
            _content = null;
         }
         var _loc4_:Boolean = Boolean(_status == LoaderStatus.LOADING);
         if(!(_loc8_ && Boolean(param1)))
         {
            §§push(_status);
            if(!_loc8_)
            {
               §§goto(addr413);
            }
            §§push(LoaderStatus.DISPOSED);
            if(!(_loc8_ && Boolean(param1)))
            {
               §§goto(addr162);
            }
            addr413:
            §§push(LoaderStatus.PAUSED);
            if(!_loc8_)
            {
               §§push(§§pop() == §§pop());
               if(_loc9_)
               {
                  §§push(§§pop());
                  if(_loc9_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           §§pop();
                           if(!(_loc8_ && Boolean(this)))
                           {
                              §§push(param2);
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 §§push(LoaderStatus.PAUSED);
                                 if(_loc9_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       §§push(!§§pop());
                                       if(_loc8_ && Boolean(this))
                                       {
                                       }
                                       addr178:
                                       addr194:
                                       if(§§pop())
                                       {
                                          if(_loc8_ && Boolean(param2))
                                          {
                                          }
                                          addr370:
                                          §§push(param1);
                                          if(_loc9_ || param3)
                                          {
                                             §§push(2);
                                             if(_loc9_)
                                             {
                                                addr381:
                                                if(§§pop() != §§pop())
                                                {
                                                   if(!(_loc8_ && Boolean(this)))
                                                   {
                                                      dispatchEvent(new LoaderEvent(LoaderEvent.UNLOAD,this));
                                                      if(_loc8_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                }
                                                addr403:
                                                §§push(param2);
                                                if(_loc8_ && Boolean(this))
                                                {
                                                }
                                             }
                                          }
                                          §§push(LoaderStatus.DISPOSED);
                                       }
                                       §§push(_dispatchProgress);
                                       if(_loc9_)
                                       {
                                          §§push(§§pop());
                                          if(_loc9_ || param3)
                                          {
                                          }
                                          addr261:
                                          §§pop();
                                          if(!_loc8_)
                                          {
                                             §§push(_status);
                                             if(!(_loc8_ && Boolean(param1)))
                                             {
                                                §§push(LoaderStatus.FAILED);
                                                if(!_loc8_)
                                                {
                                                   addr276:
                                                   §§push(§§pop() < §§pop());
                                                   if(_loc9_)
                                                   {
                                                      addr279:
                                                      if(§§pop())
                                                      {
                                                         if(_loc9_)
                                                         {
                                                            §§push(this is LoaderMax);
                                                            if(_loc8_ && Boolean(param1))
                                                            {
                                                            }
                                                            addr348:
                                                            if(§§pop())
                                                            {
                                                               if(_loc9_ || Boolean(param1))
                                                               {
                                                                  addr356:
                                                                  dispatchEvent(new LoaderEvent(LoaderEvent.CANCEL,this));
                                                                  if(_loc8_ && Boolean(this))
                                                                  {
                                                                  }
                                                                  §§goto(addr403);
                                                               }
                                                               addr420:
                                                               dispatchEvent(new Event("dispose"));
                                                               §§push(0);
                                                            }
                                                            §§goto(addr370);
                                                         }
                                                      }
                                                      addr334:
                                                      §§push(param3);
                                                      if(_loc9_)
                                                      {
                                                      }
                                                      §§goto(addr348);
                                                   }
                                                   if(!§§pop())
                                                   {
                                                      if(_loc9_ || Boolean(param2))
                                                      {
                                                         addr345:
                                                         §§push(_loc4_);
                                                         if(_loc9_)
                                                         {
                                                            §§goto(addr348);
                                                         }
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc8_)
                                                            {
                                                               §§goto(addr420);
                                                            }
                                                         }
                                                         §§goto(addr420);
                                                      }
                                                   }
                                                   §§goto(addr403);
                                                }
                                                §§goto(addr381);
                                             }
                                          }
                                          _calculateProgress();
                                          if(!(_loc8_ && Boolean(param1)))
                                          {
                                             addr320:
                                             dispatchEvent(new LoaderEvent(LoaderEvent.PROGRESS,this));
                                             if(_loc9_ || Boolean(param2))
                                             {
                                                §§goto(addr334);
                                             }
                                             §§goto(addr370);
                                             addr309:
                                          }
                                       }
                                       §§push(§§pop());
                                       if(_loc8_ && Boolean(param2))
                                       {
                                       }
                                       if(§§pop())
                                       {
                                          if(!(_loc8_ && Boolean(param2)))
                                          {
                                             §§goto(addr261);
                                          }
                                       }
                                       §§goto(addr279);
                                    }
                                    addr105:
                                    §§pop();
                                    if(!(_loc8_ && Boolean(param2)))
                                    {
                                       §§push(param2);
                                       if(_loc9_ || param3)
                                       {
                                          §§push(LoaderStatus.FAILED);
                                          if(_loc9_)
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(!_loc8_)
                                             {
                                                addr128:
                                                §§push(!§§pop());
                                                if(_loc9_)
                                                {
                                                   addr131:
                                                   if(§§pop())
                                                   {
                                                      if(_loc9_ || Boolean(param2))
                                                      {
                                                         _prePauseStatus = param2;
                                                         if(_loc8_)
                                                         {
                                                         }
                                                         §§goto(addr420);
                                                      }
                                                      §§goto(addr370);
                                                   }
                                                   else
                                                   {
                                                      §§push(_status);
                                                      if(_loc8_ && Boolean(param2))
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr370);
                                                }
                                                §§goto(addr178);
                                             }
                                          }
                                          §§goto(addr276);
                                       }
                                    }
                                    addr175:
                                    §§push(_loc4_);
                                    if(!_loc8_)
                                    {
                                       §§goto(addr178);
                                    }
                                    §§goto(addr261);
                                 }
                                 addr162:
                                 if(§§pop() != §§pop())
                                 {
                                    if(!_loc8_)
                                    {
                                       _status = param2;
                                       if(_loc9_ || Boolean(param2))
                                       {
                                       }
                                       §§goto(addr345);
                                    }
                                    §§goto(addr194);
                                 }
                                 §§goto(addr175);
                              }
                              var _loc6_:* = §§pop();
                              var _loc7_:* = _listenerTypes;
                              for(_loc6_ in _loc7_)
                              {
                                 §§push(_loc6_);
                                 if(_loc9_)
                                 {
                                    _loc5_ = §§pop();
                                    §§push(_loc5_);
                                 }
                                 §§push(§§pop() in this.vars);
                                 if(_loc9_ || Boolean(param2))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc9_)
                                       {
                                       }
                                    }
                                    addr475:
                                    if(§§pop())
                                    {
                                       if(!_loc8_)
                                       {
                                          this.removeEventListener(_listenerTypes[_loc5_],this.vars[_loc5_]);
                                       }
                                    }
                                    continue;
                                 }
                                 §§pop();
                                 if(_loc8_ && param3)
                                 {
                                    continue;
                                 }
                                 §§goto(addr475);
                                 §§push(this.vars[_loc5_] is Function);
                              }
                              §§goto(addr491);
                           }
                           addr416:
                           §§goto(addr345);
                           §§push(param3);
                        }
                        if(§§pop())
                        {
                           if(_loc9_ || Boolean(param1))
                           {
                              §§goto(addr261);
                           }
                           §§goto(addr309);
                        }
                        else
                        {
                           _cachedBytesLoaded = 0;
                           if(!(_loc8_ && Boolean(param2)))
                           {
                              §§goto(addr320);
                           }
                        }
                        §§goto(addr356);
                     }
                     §§push(§§pop());
                     if(!(_loc8_ && param3))
                     {
                        if(§§pop())
                        {
                           if(!_loc8_)
                           {
                              §§goto(addr105);
                           }
                           §§goto(addr128);
                        }
                        §§goto(addr131);
                     }
                     §§goto(addr178);
                  }
                  if(§§pop())
                  {
                     if(_loc9_ || Boolean(param1))
                     {
                        §§pop();
                        if(!(_loc8_ && Boolean(param2)))
                        {
                           §§push(param3);
                           if(!(_loc8_ && Boolean(param2)))
                           {
                              §§push(!§§pop());
                              if(_loc9_ || param3)
                              {
                              }
                              §§goto(addr279);
                           }
                           §§goto(addr261);
                        }
                        §§goto(addr370);
                     }
                     §§goto(addr345);
                  }
               }
               §§goto(addr178);
               §§push(§§pop());
            }
            if(§§pop() == §§pop())
            {
               if(_loc9_)
               {
                  §§goto(addr416);
               }
               §§goto(addr420);
            }
            addr491:
            return;
         }
         _time = getTimer() - _time;
         if(!_loc8_)
         {
            §§goto(addr178);
         }
         §§goto(addr356);
      }
      
      protected function _load() : void
      {
      }
      
      public function get loadTime() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(_status);
            if(_loc1_)
            {
               §§push(LoaderStatus.READY);
               if(!(_loc2_ && _loc1_))
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(0);
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(_status);
                  }
                  §§push(LoaderStatus.LOADING);
               }
               if(§§pop() == §§pop())
               {
                  if(_loc1_ || _loc1_)
                  {
                     §§push(getTimer() - _time);
                     if(_loc1_ || _loc1_)
                     {
                        §§push(§§pop() / 1000);
                        if(_loc2_)
                        {
                        }
                     }
                     return §§pop();
                  }
                  §§goto(addr90);
               }
            }
            return §§pop();
         }
         addr90:
         _time / 1000;
         return §§pop();
      }
      
      public function get auditedSize() : Boolean
      {
         return _auditedSize;
      }
      
      public function set paused(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            §§push(param1);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || param1)
                        {
                           §§pop();
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(_status);
                              if(_loc2_)
                              {
                                 addr88:
                                 §§push(LoaderStatus.PAUSED);
                                 if(!(_loc3_ && param1))
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc3_)
                                    {
                                    }
                                    addr133:
                                    §§push(§§pop());
                                 }
                                 if(§§pop() == §§pop())
                                 {
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       _dump(0,LoaderStatus.PAUSED);
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    §§goto(addr166);
                                 }
                                 _status = LoaderStatus.PAUSED;
                                 if(_loc3_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr166);
                              }
                              addr148:
                              §§push(LoaderStatus.PAUSED);
                              if(!(_loc3_ && _loc3_))
                              {
                                 addr158:
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc2_ || Boolean(this))
                                    {
                                       §§goto(addr166);
                                    }
                                 }
                                 addr166:
                                 §§goto(addr169);
                              }
                              addr169:
                              §§goto(addr167);
                           }
                           §§goto(addr166);
                        }
                        §§push(!§§pop());
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           _prePauseStatus = _status;
                           if(!_loc3_)
                           {
                              §§push(_status);
                              if(_loc2_)
                              {
                                 §§push(LoaderStatus.LOADING);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr88);
                                 }
                                 §§goto(addr166);
                              }
                              addr167:
                              if(_prePauseStatus == LoaderStatus.LOADING)
                              {
                                 if(!_loc3_)
                                 {
                                    load(false);
                                    if(_loc3_ && param1)
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(§§findproperty(_status));
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(_prePauseStatus);
                                    if(_loc2_ || param1)
                                    {
                                       §§push(§§pop());
                                       if(_loc2_)
                                       {
                                          if(!§§pop())
                                          {
                                             if(_loc3_)
                                             {
                                             }
                                          }
                                       }
                                       addr219:
                                       §§pop()._status = §§pop();
                                    }
                                    §§pop();
                                 }
                                 §§push(LoaderStatus.READY);
                                 if(_loc2_)
                                 {
                                    §§push(§§pop());
                                 }
                                 §§goto(addr219);
                              }
                              return;
                           }
                           §§goto(addr166);
                        }
                     }
                     else
                     {
                        §§push(param1);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr158);
                     }
                     §§goto(addr166);
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr158);
               }
               §§push(!§§pop());
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr133);
               }
               §§goto(addr158);
            }
            §§pop();
            if(!_loc3_)
            {
               §§push(_status);
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr148);
               }
            }
         }
         §§goto(addr166);
      }
      
      protected function _passThroughEvent(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = param1.type;
         var _loc3_:Object = this;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasOwnProperty("getChildren"))
            {
               if(_loc4_)
               {
                  if(param1 is LoaderEvent)
                  {
                     if(!_loc5_)
                     {
                        _loc3_ = param1.target;
                     }
                  }
                  §§push(_loc2_);
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push("complete");
                     if(!_loc5_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(!_loc5_)
                           {
                              §§push("childComplete");
                              if(!(_loc5_ && Boolean(_loc3_)))
                              {
                                 _loc2_ = §§pop();
                                 if(_loc5_)
                                 {
                                 }
                                 §§goto(addr204);
                              }
                              else
                              {
                                 addr91:
                                 _loc2_ = §§pop();
                                 if(_loc5_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                        }
                        else
                        {
                           §§push(_loc2_);
                           if(_loc5_ && Boolean(param1))
                           {
                           }
                           addr115:
                           §§push("cancel");
                           if(_loc5_)
                           {
                           }
                           addr135:
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 addr144:
                                 _loc2_ = "childFail";
                                 if(_loc4_ || Boolean(param1))
                                 {
                                 }
                                 §§goto(addr204);
                              }
                              dispatchEvent(new LoaderEvent(_loc2_,_loc3_,!!param1.hasOwnProperty("text") ? Object(param1).text : "",param1 is LoaderEvent && LoaderEvent(param1).data != null ? LoaderEvent(param1).data : param1));
                              addr158:
                              §§goto(addr204);
                           }
                        }
                     }
                     if(§§pop() == §§pop())
                     {
                        if(!_loc5_)
                        {
                           §§push("childCancel");
                           if(!_loc5_)
                           {
                              addr124:
                              _loc2_ = §§pop();
                              if(_loc5_ && Boolean(param1))
                              {
                              }
                           }
                           else
                           {
                              §§goto(addr144);
                           }
                           §§goto(addr204);
                        }
                     }
                     else
                     {
                        addr134:
                        §§goto(addr135);
                        §§push(_loc2_);
                        §§push("fail");
                     }
                  }
                  §§push("open");
                  if(_loc4_ || Boolean(param1))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc4_)
                        {
                           §§push("childOpen");
                           if(_loc4_)
                           {
                              §§goto(addr91);
                           }
                           else
                           {
                              §§goto(addr124);
                           }
                        }
                     }
                     else
                     {
                        §§push(_loc2_);
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           §§goto(addr115);
                        }
                        §§goto(addr134);
                     }
                  }
                  §§goto(addr115);
               }
            }
            §§goto(addr152);
         }
         addr152:
         if(this.hasEventListener(_loc2_))
         {
            if(_loc4_)
            {
               §§goto(addr158);
            }
         }
         addr204:
      }
      
      public function load(param1:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = uint(getTimer());
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(this.status);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§push(LoaderStatus.PAUSED);
               if(_loc3_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(§§findproperty(_status));
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr76);
                        }
                        §§push(LoaderStatus.READY);
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr76);
                     }
                     _time = _loc2_;
                     if(_loc3_)
                     {
                        addr76:
                        §§push(_prePauseStatus);
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           if(§§pop() > LoaderStatus.LOADING)
                           {
                              §§push(_prePauseStatus);
                              if(_loc3_ || param1)
                              {
                                 §§push(§§pop());
                              }
                           }
                        }
                        §§pop()._status = §§pop();
                        if(_loc3_)
                        {
                           §§push(_status);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(LoaderStatus.READY);
                              if(!_loc4_)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(_loc3_)
                                 {
                                    §§push(§§pop());
                                    if(_loc3_ || Boolean(_loc2_))
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§pop();
                                             if(!_loc4_)
                                             {
                                                §§push(this is LoaderMax);
                                                if(_loc4_)
                                                {
                                                }
                                             }
                                             addr126:
                                             §§push(_loc2_);
                                             if(_loc3_ || Boolean(this))
                                             {
                                                addr242:
                                                §§push(§§pop() - _time);
                                                if(!_loc4_)
                                                {
                                                   §§push(§§pop());
                                                }
                                                if(§§pop() < 1)
                                                {
                                                   if(_loc3_ || _loc3_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr287);
                                             }
                                             _loc2_ = §§pop();
                                             if(_loc3_)
                                             {
                                             }
                                          }
                                          addr157:
                                          §§push(§§pop());
                                          if(_loc3_ || Boolean(_loc2_))
                                          {
                                             §§push(§§pop());
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc3_ || _loc3_)
                                          {
                                             §§goto(addr126);
                                          }
                                       }
                                    }
                                    if(!§§pop())
                                    {
                                       if(!_loc4_)
                                       {
                                          addr169:
                                          §§pop();
                                          if(_loc3_)
                                          {
                                             §§push(_status);
                                             if(_loc3_)
                                             {
                                             }
                                             addr276:
                                             if(§§pop() == LoaderStatus.COMPLETED)
                                             {
                                                if(!(_loc4_ && _loc3_))
                                                {
                                                   addr284:
                                                   _completeHandler(null);
                                                }
                                             }
                                             §§goto(addr287);
                                          }
                                       }
                                    }
                                 }
                                 addr185:
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       _dump(1,LoaderStatus.READY);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    addr240:
                                    §§goto(addr242);
                                    §§push(this.progress);
                                 }
                                 §§push(_status);
                                 if(!(_loc4_ && param1))
                                 {
                                    §§push(LoaderStatus.READY);
                                    if(!(_loc4_ && param1))
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          if(_loc4_)
                                          {
                                          }
                                          §§goto(addr242);
                                       }
                                       else
                                       {
                                          §§push(_status);
                                       }
                                       §§goto(addr287);
                                    }
                                 }
                                 §§goto(addr276);
                              }
                           }
                        }
                        _status = LoaderStatus.LOADING;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        _load();
                        if(!(_loc4_ && param1))
                        {
                           §§goto(addr240);
                        }
                        §§goto(addr287);
                     }
                  }
                  §§push(param1);
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr157);
                  }
                  §§goto(addr169);
               }
               addr184:
               §§goto(addr185);
               §§push(§§pop() == §§pop());
            }
            §§push(LoaderStatus.FAILED);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr184);
            }
            §§goto(addr276);
         }
         dispatchEvent(new LoaderEvent(LoaderEvent.OPEN,this));
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr242);
         }
         else
         {
            §§goto(addr284);
         }
      }
      
      override public function toString() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(_type + " \'");
         if(!(_loc2_ && _loc2_))
         {
            §§push(§§pop() + this.name);
            if(!_loc2_)
            {
               addr72:
               §§push("\'");
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop() + §§pop());
                  if(!(_loc2_ && _loc2_))
                  {
                     if(this is LoaderItem)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     else
                     {
                        §§push("");
                     }
                     addr86:
                     §§push(§§pop() + §§pop());
                  }
               }
               §§push(§§pop() + (this as LoaderItem).url);
               if(!_loc2_)
               {
                  §§push(§§pop() + ")");
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr86);
               §§push(§§pop());
            }
            return §§pop();
         }
         §§push(" (");
         if(_loc1_ || _loc2_)
         {
         }
         §§goto(addr72);
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function pause() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.paused = true;
         }
      }
      
      public function get content() : *
      {
         return _content;
      }
      
      public function cancel() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(_status == LoaderStatus.LOADING)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr39);
         }
         _dump(0,LoaderStatus.READY);
         addr39:
      }
      
      public function auditSize() : void
      {
      }
      
      public function unload() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            _dump(1,LoaderStatus.READY);
         }
      }
   }
}

