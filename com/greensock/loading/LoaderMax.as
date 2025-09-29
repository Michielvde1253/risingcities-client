package com.greensock.loading
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.core.LoaderCore;
   import com.greensock.loading.core.LoaderItem;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.LoaderContext;
   import flash.utils.Dictionary;
   
   public class LoaderMax extends LoaderCore
   {
      public static var defaultContext:LoaderContext;
      
      public static var contentDisplayClass:Class;
      
      public static var defaultEstimatedBytes:uint = 20000;
      
      public static const version:Number = 1.883;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         version = 1.883;
         if(!_loc2_)
         {
            defaultEstimatedBytes = 20000;
            if(_loc1_)
            {
            }
         }
         §§goto(addr40);
      }
      
      public static var defaultAuditSize:Boolean = true;
      
      addr40:
      
      protected var _loaders:Array;
      
      public var skipPaused:Boolean;
      
      public var maxConnections:uint;
      
      protected var _activeLoaders:Dictionary;
      
      public var skipFailed:Boolean;
      
      public var autoLoad:Boolean;
      
      public function LoaderMax(param1:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:int = 0;
         if(_loc3_ || Boolean(this))
         {
            super(param1);
            if(!(_loc4_ && Boolean(param1)))
            {
               _type = "LoaderMax";
               if(_loc3_)
               {
                  _loaders = [];
                  if(_loc3_)
                  {
                     _activeLoaders = new Dictionary();
                     if(!_loc4_)
                     {
                        this.skipFailed = Boolean(this.vars.skipFailed != false);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr149);
                     }
                  }
                  §§goto(addr147);
               }
               this.skipPaused = Boolean(this.vars.skipPaused != false);
               if(_loc3_ || Boolean(_loc2_))
               {
                  this.autoLoad = Boolean(this.vars.autoLoad == true);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§push(this);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        addr124:
                        if(!("maxConnections" in this.vars))
                        {
                           §§push(2);
                        }
                        §§pop().maxConnections = §§pop();
                        if(_loc3_)
                        {
                        }
                     }
                     §§push(uint(this.vars.maxConnections));
                     if(_loc3_)
                     {
                     }
                     §§goto(addr124);
                  }
               }
               §§goto(addr147);
            }
         }
         if(this.vars.loaders is Array)
         {
            if(_loc3_ || Boolean(param1))
            {
               addr147:
               _loc2_ = 0;
            }
            §§goto(addr149);
         }
         addr149:
         while(_loc2_ < this.vars.loaders.length)
         {
            insert(this.vars.loaders[_loc2_],_loc2_);
            if(!_loc4_)
            {
               _loc2_++;
               if(_loc4_)
               {
                  break;
               }
            }
         }
      }
      
      public static function getContent(param1:String) : *
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§goto(addr25);
         }
         addr25:
         if(_globalRootLoader == null)
         {
            §§push(null);
         }
         _globalRootLoader.getContent(param1);
         return §§pop();
      }
      
      public static function getLoader(param1:String) : *
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            §§goto(addr30);
         }
         addr30:
         if(_globalRootLoader == null)
         {
            §§push(null);
         }
         _globalRootLoader.getLoader(param1);
         return §§pop();
      }
      
      public static function parse(param1:*, param2:Object = null, param3:Object = null) : *
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:LoaderMax = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = null;
         if(!_loc8_)
         {
            if(!(param1 is Array))
            {
               §§push(param1 is String);
               if(!(_loc8_ && LoaderMax))
               {
                  if(!§§pop())
                  {
                     if(!(_loc8_ && Boolean(param3)))
                     {
                        §§pop();
                        if(!_loc8_)
                        {
                           §§push(param1 is URLRequest);
                           if(_loc9_)
                           {
                           }
                           addr106:
                           if(§§pop())
                           {
                              §§goto(addr247);
                           }
                           else
                           {
                              §§push(URLRequest(param1).url);
                              if(_loc9_)
                              {
                                 §§goto(addr138);
                              }
                           }
                           §§push(§§pop());
                           if(_loc9_ || Boolean(param2))
                           {
                           }
                           §§goto(addr183);
                        }
                        addr235:
                        §§goto(addr202);
                     }
                     addr239:
                     if(§§pop())
                     {
                        if(!(_loc8_ && Boolean(param2)))
                        {
                           addr247:
                           if(_loc9_ || LoaderMax)
                           {
                              addr114:
                              §§push(param1);
                              if(_loc9_ || param1)
                              {
                                 addr138:
                                 §§push(§§pop());
                                 if(_loc9_ || Boolean(param3))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc8_ && param1))
                                    {
                                       _loc7_ = §§pop();
                                       if(!(_loc8_ && LoaderMax))
                                       {
                                          §§push(§§pop().toLowerCase().split("?")[0]);
                                          if(_loc9_ || LoaderMax)
                                          {
                                          }
                                          §§goto(addr202);
                                       }
                                    }
                                    addr183:
                                    _loc7_ = §§pop();
                                    §§push(_loc7_);
                                    if(!_loc8_)
                                    {
                                       §§push(§§pop().substr(§§pop().lastIndexOf(".") + 1));
                                       if(_loc9_ || Boolean(param3))
                                       {
                                       }
                                       §§goto(addr202);
                                    }
                                    §§goto(addr201);
                                 }
                              }
                              addr201:
                              _loc7_ = §§pop();
                              addr202:
                              §§push(§§pop() in _extensions);
                              if(_loc9_ || param1)
                              {
                              }
                              throw new Error("LoaderMax could not parse " + param1 + ". Don\'t forget to use LoaderMax.activate() to activate the necessary types of loaders.");
                              §§push(§§pop());
                           }
                           return param1 as LoaderCore;
                        }
                     }
                     §§goto(addr202);
                  }
                  if(§§pop())
                  {
                     if(!(_loc8_ && Boolean(param2)))
                     {
                        §§push(param1 is String);
                        if(!_loc8_)
                        {
                           §§goto(addr106);
                        }
                     }
                     §§goto(addr114);
                  }
                  else
                  {
                     §§push(param1 is LoaderCore);
                  }
                  §§goto(addr239);
               }
               if(§§pop())
               {
                  if(_loc9_)
                  {
                     return new _extensions[_loc7_](param1,param2);
                  }
               }
               else
               {
                  §§goto(addr235);
               }
               §§goto(addr202);
            }
         }
         _loc4_ = new LoaderMax(param2);
         if(_loc9_)
         {
            §§push(int(param1.length));
            if(_loc9_)
            {
               _loc5_ = §§pop();
               if(_loc8_)
               {
               }
               §§goto(addr47);
            }
            §§goto(addr46);
         }
         addr46:
         _loc6_ = §§pop();
         addr47:
         while(_loc6_ < _loc5_)
         {
            _loc4_.append(LoaderMax.parse(param1[_loc6_],param3));
            if(_loc9_)
            {
               _loc6_++;
            }
         }
         0;
         return _loc4_;
      }
      
      public static function registerFileType(param1:String, param2:Class) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param2)))
         {
            _activateClass("",param2,param1);
         }
      }
      
      public static function activate(param1:Array) : void
      {
      }
      
      public static function prioritize(param1:String, param2:Boolean = true) : LoaderCore
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:LoaderCore = getLoader(param1);
         if(!(_loc5_ && Boolean(param1)))
         {
            if(_loc3_ != null)
            {
               if(_loc4_ || LoaderMax)
               {
               }
            }
            §§goto(addr45);
         }
         _loc3_.prioritize(param2);
         addr45:
         return _loc3_;
      }
      
      public function getChildAt(param1:int) : *
      {
         return _loaders[param1];
      }
      
      public function getContent(param1:String) : *
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:LoaderCore = this.getLoader(param1);
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr42);
         }
         addr42:
         if(_loc2_ == null)
         {
            §§push(null);
         }
         _loc2_.content;
         return §§pop();
      }
      
      public function remove(param1:LoaderCore) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            _removeLoader(param1,true);
         }
      }
      
      override protected function _load() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            _loadNext(null);
         }
      }
      
      protected function _cancelActiveLoaders() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:LoaderCore = null;
         var _loc1_:* = int(_loaders.length);
         while(true)
         {
            §§push(_loc1_);
            if(!_loc3_)
            {
               §§push(§§pop() - 1);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                     }
                     addr94:
                     if(§§pop() <= §§pop())
                     {
                        break;
                     }
                     _loc2_ = _loaders[_loc1_];
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        if(_loc2_.status == LoaderStatus.LOADING)
                        {
                           if(_loc4_ || Boolean(_loc1_))
                           {
                              delete _activeLoaders[_loc2_];
                              if(_loc4_)
                              {
                              }
                           }
                           addr73:
                           _loc2_.cancel();
                        }
                        continue;
                     }
                     _removeLoaderListeners(_loc2_,false);
                     if(!_loc4_)
                     {
                        continue;
                     }
                     §§goto(addr73);
                  }
                  _loc1_ = §§pop();
               }
            }
            §§goto(addr94);
         }
      }
      
      protected function _removeLoaderListeners(param1:LoaderCore, param2:Boolean) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:* = null;
         if(_loc6_ || Boolean(_loc3_))
         {
            param1.removeEventListener(LoaderEvent.COMPLETE,_loadNext);
            if(_loc6_ || Boolean(_loc3_))
            {
               param1.removeEventListener(LoaderEvent.CANCEL,_loadNext);
               if(_loc6_ || Boolean(_loc3_))
               {
               }
            }
            §§goto(addr63);
         }
         if(param2)
         {
            if(_loc6_)
            {
               param1.removeEventListener(LoaderEvent.PROGRESS,_progressHandler);
               if(_loc6_ || param2)
               {
               }
               §§goto(addr81);
            }
            §§goto(addr63);
         }
         addr63:
         param1.removeEventListener("prioritize",_prioritizeHandler);
         if(_loc6_ || Boolean(param1))
         {
            addr81:
            param1.removeEventListener("dispose",_disposeHandler);
         }
         var _loc4_:* = 0;
         var _loc5_:* = _listenerTypes;
         for(_loc4_ in _loc5_)
         {
            §§push(_loc4_);
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               _loc3_ = §§pop();
               if(!(_loc7_ && param2))
               {
                  §§push(_loc3_);
                  if(_loc7_)
                  {
                  }
                  addr143:
                  §§push(§§pop() == "onInit");
                  if(_loc6_)
                  {
                     addr147:
                     §§push(!§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc7_ && param2))
                     {
                        param1.removeEventListener(_listenerTypes[_loc3_],_passThroughEvent);
                     }
                  }
                  continue;
               }
               addr135:
               §§goto(addr143);
               §§push(_loc3_);
            }
            §§push("onProgress");
            if(_loc6_)
            {
               §§push(§§pop() == §§pop());
               if(!_loc7_)
               {
                  §§push(!§§pop());
                  if(_loc6_)
                  {
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           §§pop();
                           if(!(_loc6_ || param2))
                           {
                              continue;
                           }
                           §§goto(addr135);
                        }
                     }
                  }
                  §§goto(addr143);
               }
               §§goto(addr147);
            }
            §§goto(addr143);
         }
      }
      
      protected function _disposeHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            _removeLoader(LoaderCore(param1.target),false);
         }
      }
      
      override public function auditSize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(!this.auditedSize)
            {
               if(_loc1_ || Boolean(this))
               {
               }
            }
            §§goto(addr28);
         }
         _auditSize(null);
         addr28:
      }
      
      public function getChildIndex(param1:LoaderCore) : uint
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = int(_loaders.length);
         while(true)
         {
            §§push(_loc2_);
            if(_loc4_)
            {
               §§push(§§pop() - 1);
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            §§push(§§pop());
            if(_loc4_ || Boolean(param1))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  _loc2_ = §§pop();
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(-1);
                  }
                  §§goto(addr85);
               }
            }
            if(§§pop() > §§pop())
            {
               if(_loaders[_loc2_] != param1)
               {
                  continue;
               }
               if(!_loc4_)
               {
                  break;
               }
               §§push(_loc2_);
               if(_loc4_ || _loc3_)
               {
                  return §§pop();
               }
               §§goto(addr85);
            }
            break;
         }
         addr85:
         999999999;
         return §§pop();
      }
      
      public function prepend(param1:LoaderCore) : LoaderCore
      {
         return insert(param1,0);
      }
      
      public function getLoader(param1:String) : *
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:LoaderCore = null;
         var _loc2_:* = int(_loaders.length);
         while(true)
         {
            §§push(_loc2_);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§pop() - 1);
               if(_loc5_)
               {
               }
               addr179:
               if(§§pop() <= -1)
               {
                  return null;
               }
               _loc3_ = _loaders[_loc2_];
               if(_loc5_)
               {
                  §§push(_loc3_.name);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(param1);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc5_)
                        {
                           §§push(§§pop());
                           if(!_loc4_)
                           {
                              if(!§§pop())
                              {
                                 if(!(_loc4_ && Boolean(_loc3_)))
                                 {
                                    §§pop();
                                    addr125:
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§push(_loc3_ is LoaderItem);
                                       if(_loc5_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop());
                                       }
                                    }
                                    _loc3_ = (_loc3_ as Object).getLoader(param1) as LoaderCore;
                                    if(_loc5_)
                                    {
                                       if(_loc3_ != null)
                                       {
                                          if(_loc5_)
                                          {
                                             break;
                                          }
                                       }
                                    }
                                    continue;
                                 }
                              }
                              addr104:
                              if(§§pop())
                              {
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    return _loc3_;
                                 }
                              }
                              §§goto(addr125);
                           }
                           if(§§pop())
                           {
                              if(_loc5_)
                              {
                              }
                           }
                           §§goto(addr104);
                        }
                        §§pop();
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           §§push((_loc3_ as LoaderItem).url);
                        }
                        §§goto(addr125);
                     }
                     addr103:
                     §§goto(addr104);
                     §§push(§§pop() == §§pop());
                  }
                  §§goto(addr103);
                  §§push(param1);
               }
               if(!_loc3_.hasOwnProperty("getLoader"))
               {
                  continue;
               }
               §§goto(addr125);
            }
            §§push(§§pop());
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(§§pop());
               if(_loc5_ || Boolean(_loc2_))
               {
               }
               §§goto(addr179);
            }
            _loc2_ = §§pop();
            §§goto(addr179);
         }
         return _loc3_;
      }
      
      public function prependURLs(param1:String, param2:Boolean = false) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:Array = getChildren(param2,true);
         var _loc4_:* = int(_loc3_.length);
         do
         {
            §§push(_loc4_);
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               §§push(§§pop() - 1);
               if(!_loc6_)
               {
                  §§push(§§pop());
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(§§pop());
                     if(!(_loc6_ && Boolean(this)))
                     {
                        _loc4_ = §§pop();
                     }
                  }
                  addr84:
                  if(§§pop() <= §§pop())
                  {
                     break;
                  }
                  continue;
               }
            }
            §§goto(addr84);
         }
         while(LoaderItem(_loc3_[_loc4_]).url = param1 + LoaderItem(_loc3_[_loc4_]).url, !_loc6_);
         
      }
      
      override protected function _dump(param1:int = 0, param2:int = 0, param3:Boolean = false) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:* = 0;
         if(_loc6_)
         {
            §§push(param2);
            if(_loc6_ || Boolean(param2))
            {
               §§push(LoaderStatus.DISPOSED);
               if(_loc6_ || Boolean(this))
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc5_)
                     {
                     }
                     addr84:
                     delete _rootLookup[this.vars.requireWithRoot];
                     addr79:
                     if(_loc6_)
                     {
                        addr87:
                        _activeLoaders = null;
                        if(_loc5_ && Boolean(param2))
                        {
                        }
                     }
                     addr152:
                     _loc4_ = int(_loaders.length);
                     addr153:
                     do
                     {
                        §§push(_loc4_);
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(§§pop() - 1);
                           if(_loc6_)
                           {
                           }
                           addr193:
                           if(§§pop() <= -1)
                           {
                              if(_loc6_)
                              {
                                 addr197:
                                 super._dump(param1,param2,param3);
                                 if(!_loc5_)
                                 {
                                    break;
                                 }
                                 §§goto(addr207);
                              }
                              break;
                           }
                           continue;
                        }
                        §§push(§§pop());
                        if(_loc6_)
                        {
                           §§push(§§pop());
                           if(_loc6_ || Boolean(this))
                           {
                              _loc4_ = §§pop();
                              §§goto(addr193);
                           }
                        }
                        §§goto(addr193);
                     }
                     while(LoaderCore(_loaders[_loc4_]).unload(), !_loc5_);
                     
                     _cacheIsDirty = true;
                     addr207:
                     return;
                     addr149:
                  }
                  §§push(param1);
                  if(_loc5_)
                  {
                  }
                  addr140:
                  if(§§pop() == 1)
                  {
                     if(_loc6_ || Boolean(param2))
                     {
                        §§goto(addr149);
                     }
                     §§goto(addr153);
                  }
                  §§goto(addr197);
               }
               addr115:
               if(§§pop() <= §§pop())
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     addr123:
                     _cancelActiveLoaders();
                     if(_loc5_ && param3)
                     {
                     }
                  }
                  §§goto(addr153);
               }
               §§push(param1);
               if(_loc6_ || Boolean(param2))
               {
                  §§goto(addr140);
               }
               §§goto(addr152);
            }
            §§push(1);
            if(!(_loc5_ && param3))
            {
               §§goto(addr115);
            }
            §§goto(addr140);
         }
         _status = LoaderStatus.DISPOSED;
         if(!(_loc5_ && Boolean(param1)))
         {
            empty(true,Boolean(param1 == 3));
            if(_loc6_)
            {
               §§push(this.vars.requireWithRoot is DisplayObject);
               if(!(_loc5_ && Boolean(param2)))
               {
                  if(§§pop())
                  {
                     if(!(_loc5_ && param3))
                     {
                        §§goto(addr79);
                     }
                     §§goto(addr123);
                  }
                  §§goto(addr87);
               }
               §§goto(addr84);
            }
         }
         §§goto(addr84);
      }
      
      public function empty(param1:Boolean = true, param2:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = int(_loaders.length);
         while(true)
         {
            §§push(_loc3_);
            if(!(_loc4_ && param1))
            {
               §§push(§§pop() - 1);
               if(_loc4_)
               {
               }
               addr94:
               if(§§pop() > -1)
               {
                  §§push(param1);
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc4_ && Boolean(_loc3_)))
                        {
                           LoaderCore(_loaders[_loc3_]).dispose(param2);
                           if(!_loc5_)
                           {
                              break;
                           }
                           continue;
                        }
                     }
                     else
                     {
                        §§push(param2);
                     }
                     addr60:
                     continue;
                  }
                  if(!§§pop())
                  {
                     _removeLoader(_loaders[_loc3_],true);
                     if(!_loc5_)
                     {
                        break;
                     }
                     continue;
                  }
                  if(_loc4_)
                  {
                     continue;
                  }
                  LoaderCore(_loaders[_loc3_]).unload();
                  if(!_loc5_)
                  {
                     break;
                  }
                  §§goto(addr60);
               }
               break;
            }
            §§push(§§pop());
            if(_loc5_)
            {
               §§push(§§pop());
               if(!_loc4_)
               {
                  _loc3_ = §§pop();
                  §§goto(addr94);
               }
            }
            §§goto(addr94);
         }
      }
      
      protected function _removeLoader(param1:LoaderCore, param2:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(param1 == null)
            {
               if(!_loc4_)
               {
                  return;
               }
               addr133:
               if(_status == LoaderStatus.LOADING)
               {
                  if(_loc3_ || param2)
                  {
                  }
                  §§goto(addr166);
               }
            }
            else
            {
               §§push(param2);
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(_loc3_ || param2)
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§pop();
                           if(_loc3_)
                           {
                              §§push(this == param1.rootLoader);
                              if(!_loc4_)
                              {
                                 §§push(!§§pop());
                                 if(_loc4_ && Boolean(param1))
                                 {
                                 }
                              }
                              addr121:
                              §§pop();
                              if(!_loc4_)
                              {
                                 addr124:
                                 param1.cancel();
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§goto(addr133);
                                 }
                                 §§goto(addr166);
                              }
                           }
                           addr97:
                           _loaders.splice(getChildIndex(param1),1);
                           if(!(_loc4_ && _loc3_))
                           {
                              §§push(param1 in _activeLoaders);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr121);
                           }
                           §§goto(addr133);
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                           param1.rootLoader.append(param1);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr97);
                        }
                        §§goto(addr166);
                     }
                     _removeLoaderListeners(param1,true);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§goto(addr97);
                     }
                     §§goto(addr124);
                  }
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§goto(addr121);
                     §§push(delete _activeLoaders[param1]);
                  }
               }
            }
            §§goto(addr161);
         }
         _loadNext(null);
         if(!(_loc4_ && Boolean(this)))
         {
            addr161:
            _cacheIsDirty = true;
            if(_loc3_)
            {
            }
            §§goto(addr166);
         }
         addr166:
         _progressHandler(null);
      }
      
      public function get rawProgress() : Number
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:* = 0;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         var _loc4_:* = int(_loaders.length);
         loop0:
         while(true)
         {
            §§push(_loc4_);
            if(!(_loc5_ && Boolean(this)))
            {
               while(true)
               {
                  §§push(§§pop() - 1);
                  if(!(_loc5_ && Boolean(this)))
                  {
                     while(true)
                     {
                        §§push(§§pop());
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop());
                           if(_loc6_ || Boolean(_loc1_))
                           {
                              _loc4_ = §§pop();
                              if(_loc5_)
                              {
                              }
                              §§goto(addr337);
                           }
                        }
                        §§goto(addr306);
                     }
                  }
               }
            }
            while(true)
            {
               addr306:
               while(true)
               {
                  if(§§pop() <= §§pop())
                  {
                     if(!(_loc5_ && Boolean(_loc1_)))
                     {
                        addr321:
                        if(_loc2_ == 0)
                        {
                           break;
                        }
                        §§push(_loc1_);
                        if(_loc6_)
                        {
                           addr332:
                           §§push(§§pop() / _loc2_);
                           if(_loc5_)
                           {
                           }
                        }
                        §§goto(addr337);
                     }
                     break;
                  }
                  §§push(LoaderCore(_loaders[_loc4_]).status);
                  if(_loc6_ || Boolean(this))
                  {
                     _loc3_ = §§pop();
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                        }
                        §§goto(addr337);
                     }
                     §§goto(addr321);
                  }
                  §§push(LoaderStatus.DISPOSED);
                  if(!_loc5_)
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(!§§pop());
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop());
                           if(!_loc5_)
                           {
                              if(§§pop())
                              {
                                 if(_loc6_)
                                 {
                                    §§pop();
                                    if(!_loc5_)
                                    {
                                       §§push(_loc3_);
                                       if(!_loc5_)
                                       {
                                          §§push(LoaderStatus.PAUSED);
                                          if(!_loc5_)
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc6_)
                                             {
                                                addr178:
                                                §§push(§§pop());
                                                if(_loc6_ || Boolean(_loc3_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc5_ && Boolean(_loc1_)))
                                                      {
                                                         §§pop();
                                                         if(_loc6_)
                                                         {
                                                            §§push(this.skipPaused);
                                                            if(_loc6_ || Boolean(this))
                                                            {
                                                            }
                                                            addr142:
                                                            §§pop();
                                                            if(!(_loc5_ && Boolean(_loc1_)))
                                                            {
                                                               §§push(_loc3_);
                                                               if(!_loc6_)
                                                               {
                                                                  continue loop2;
                                                               }
                                                               §§push(LoaderStatus.FAILED);
                                                               if(!(_loc6_ || Boolean(_loc3_)))
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            addr210:
                                                            §§push(_loc2_);
                                                            if(_loc5_ && Boolean(_loc3_))
                                                            {
                                                               _loc2_ = §§pop();
                                                               if(_loc6_ || Boolean(this))
                                                               {
                                                               }
                                                            }
                                                            §§push(§§pop() + 1);
                                                            if(!_loc5_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc5_)
                                                               {
                                                               }
                                                               §§goto(addr337);
                                                            }
                                                            addr267:
                                                            _loc1_ = §§pop();
                                                            if(!_loc6_)
                                                            {
                                                               break;
                                                            }
                                                            continue loop0;
                                                            break;
                                                         }
                                                         §§push(_loc1_);
                                                         if(_loc6_)
                                                         {
                                                            if(_loaders[_loc4_] is LoaderMax)
                                                            {
                                                               if(!_loc5_)
                                                               {
                                                                  §§push(LoaderMax(_loaders[_loc4_]).rawProgress);
                                                               }
                                                               §§goto(addr332);
                                                            }
                                                            else
                                                            {
                                                               §§push(LoaderCore(_loaders[_loc4_]).progress);
                                                            }
                                                            §§push(§§pop() + §§pop());
                                                            if(_loc6_ || Boolean(_loc1_))
                                                            {
                                                               §§goto(addr267);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr332);
                                                            }
                                                         }
                                                      }
                                                      addr201:
                                                      §§push(!§§pop());
                                                   }
                                                }
                                                if(§§pop())
                                                {
                                                   if(!(_loc5_ && Boolean(_loc1_)))
                                                   {
                                                      §§pop();
                                                      if(_loc6_)
                                                      {
                                                         §§push(this.skipFailed);
                                                         if(_loc6_)
                                                         {
                                                            addr193:
                                                            §§push(§§pop());
                                                            if(_loc5_ && Boolean(_loc1_))
                                                            {
                                                            }
                                                         }
                                                      }
                                                      break;
                                                   }
                                                }
                                                §§goto(addr201);
                                             }
                                             addr202:
                                             if(§§pop())
                                             {
                                                if(_loc6_ || Boolean(_loc2_))
                                                {
                                                   §§goto(addr210);
                                                }
                                                break;
                                             }
                                             continue loop0;
                                          }
                                          continue;
                                       }
                                       continue loop1;
                                    }
                                    §§goto(addr321);
                                    §§goto(addr321);
                                 }
                                 §§push(§§pop());
                                 if(_loc6_)
                                 {
                                 }
                              }
                              addr131:
                              §§push(§§pop());
                              if(_loc5_)
                              {
                              }
                              §§goto(addr178);
                           }
                           if(§§pop())
                           {
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 §§goto(addr142);
                              }
                              §§goto(addr201);
                           }
                           §§goto(addr202);
                        }
                        §§push(!§§pop());
                        if(_loc6_ || Boolean(this))
                        {
                           §§goto(addr131);
                        }
                        §§goto(addr201);
                     }
                     addr177:
                     §§goto(addr178);
                     §§push(§§pop());
                  }
                  §§push(§§pop() == §§pop());
                  if(_loc6_ || Boolean(_loc1_))
                  {
                     §§goto(addr177);
                  }
                  §§goto(addr193);
                  §§goto(addr336);
               }
               addr337:
               §§push(§§pop());
               if(!_loc6_)
               {
                  addr336:
                  §§push(§§pop());
               }
               return §§pop();
            }
         }
      }
      
      protected function _loadNext(param1:Event = null) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:* = false;
         var _loc3_:LoaderCore = null;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         if(_loc8_)
         {
            §§push(param1 == null);
            if(_loc8_ || Boolean(this))
            {
               §§push(!§§pop());
               if(_loc8_)
               {
                  §§push(§§pop());
                  if(!_loc7_)
                  {
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           §§pop();
                           §§goto(addr100);
                        }
                        §§goto(addr146);
                     }
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           §§push(delete _activeLoaders[param1.target]);
                           if(_loc8_ || Boolean(this))
                           {
                              §§pop();
                              if(_loc8_)
                              {
                                 _removeLoaderListeners(LoaderCore(param1.target),false);
                                 if(_loc7_)
                                 {
                                 }
                                 §§goto(addr214);
                              }
                              addr170:
                              §§push(this.auditedSize);
                              if(_loc7_ && Boolean(this))
                              {
                              }
                              §§goto(addr112);
                           }
                           §§goto(addr179);
                        }
                        §§goto(addr240);
                     }
                     §§goto(addr100);
                  }
                  if(§§pop())
                  {
                     if(_loc7_ && Boolean(param1))
                     {
                     }
                     §§goto(addr179);
                  }
                  §§goto(addr112);
               }
               _loc2_ = §§pop();
               if(!_loc7_)
               {
                  §§goto(addr152);
               }
               §§goto(addr170);
            }
            §§pop();
            if(!_loc7_)
            {
               §§goto(addr170);
            }
            §§goto(addr240);
         }
         while(true)
         {
            if(_loc6_ < _loc4_)
            {
               _loc3_ = _loaders[_loc6_];
               if(_loc8_)
               {
                  §§push(this.skipPaused);
                  if(_loc8_)
                  {
                     §§push(!§§pop());
                     if(!_loc7_)
                     {
                        §§push(§§pop());
                        if(!_loc7_)
                        {
                           if(§§pop())
                           {
                              addr543:
                              if(_loc8_)
                              {
                                 §§pop();
                                 if(_loc8_)
                                 {
                                    §§push(_loc3_.status);
                                    if(_loc8_)
                                    {
                                       addr380:
                                       §§push(LoaderStatus.PAUSED);
                                       if(!(_loc7_ && _loc2_))
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(_loc8_ || Boolean(this))
                                          {
                                          }
                                          addr388:
                                          if(§§pop())
                                          {
                                             if(!_loc7_)
                                             {
                                                §§push(this);
                                                §§push(§§findproperty(LoaderEvent));
                                                §§push(LoaderEvent.FAIL);
                                                §§push(this);
                                                §§push("Did not complete LoaderMax because skipFailed was false and ");
                                                if(_loc8_)
                                                {
                                                   §§push(§§pop() + _loc3_.toString());
                                                   if(_loc8_ || Boolean(param1))
                                                   {
                                                      §§push(§§pop() + " failed.");
                                                   }
                                                }
                                                §§pop().super._failHandler(new §§pop().LoaderEvent(§§pop(),§§pop(),§§pop()),false);
                                                if(_loc8_)
                                                {
                                                   break;
                                                }
                                                addr510:
                                                §§push(_loc5_);
                                                if(!_loc7_)
                                                {
                                                   addr513:
                                                   if(§§pop() == this.maxConnections)
                                                   {
                                                      if(!_loc7_)
                                                      {
                                                         addr518:
                                                      }
                                                   }
                                                   addr555:
                                                   _completeHandler(null);
                                                }
                                                addr538:
                                                §§push(§§pop() == 0);
                                                if(_loc8_)
                                                {
                                                }
                                                if(§§pop())
                                                {
                                                   if(!_loc7_)
                                                   {
                                                      §§goto(addr555);
                                                   }
                                                }
                                             }
                                             addr519:
                                             _loc6_++;
                                             if(_loc8_ || _loc2_)
                                             {
                                                continue;
                                             }
                                             §§goto(addr555);
                                          }
                                          §§push(_loc3_.status);
                                       }
                                       §§push(§§pop() == §§pop());
                                       if(!(_loc7_ && _loc2_))
                                       {
                                          §§goto(addr388);
                                       }
                                    }
                                    addr428:
                                    if(§§pop() <= LoaderStatus.LOADING)
                                    {
                                       if(_loc8_ || Boolean(param1))
                                       {
                                          §§push(_loc5_);
                                          if(!_loc7_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc8_)
                                             {
                                                _loc5_ = §§pop();
                                                if(_loc7_ && _loc2_)
                                                {
                                                   continue;
                                                }
                                             }
                                             §§goto(addr538);
                                          }
                                          §§goto(addr513);
                                       }
                                       §§push(_loc3_ in _activeLoaders);
                                       if(!(_loc7_ && Boolean(_loc3_)))
                                       {
                                          addr461:
                                          if(!§§pop())
                                          {
                                             if(!(_loc7_ && Boolean(param1)))
                                             {
                                                _activeLoaders[_loc3_] = true;
                                                if(!_loc8_)
                                                {
                                                   continue;
                                                }
                                             }
                                             _loc3_.addEventListener(LoaderEvent.COMPLETE,_loadNext,false,-100,true);
                                             if(_loc8_)
                                             {
                                                _loc3_.addEventListener(LoaderEvent.CANCEL,_loadNext,false,-100,true);
                                                if(_loc8_ || Boolean(this))
                                                {
                                                   addr500:
                                                   _loc3_.load(false);
                                                   if(_loc7_ && Boolean(this))
                                                   {
                                                   }
                                                }
                                                §§goto(addr513);
                                             }
                                             §§goto(addr518);
                                          }
                                          §§goto(addr510);
                                       }
                                    }
                                    §§goto(addr519);
                                 }
                                 addr549:
                                 §§goto(addr510);
                                 §§push(_cachedBytesLoaded == _cachedBytesTotal);
                              }
                              if(§§pop())
                              {
                                 if(_loc8_)
                                 {
                                    §§pop();
                                    if(_loc8_)
                                    {
                                       §§goto(addr549);
                                    }
                                 }
                              }
                              §§goto(addr510);
                           }
                           if(§§pop())
                           {
                              if(_loc8_)
                              {
                                 §§push(this);
                                 §§push(§§findproperty(LoaderEvent));
                                 §§push(LoaderEvent.FAIL);
                                 §§push(this);
                                 §§push("Did not complete LoaderMax because skipPaused was false and ");
                                 if(!_loc7_)
                                 {
                                    §§push(§§pop() + _loc3_.toString());
                                    if(_loc8_ || Boolean(param1))
                                    {
                                    }
                                    addr318:
                                    §§pop().super._failHandler(new §§pop().LoaderEvent(§§pop(),§§pop(),§§pop()),false);
                                    if(!_loc7_)
                                    {
                                       return;
                                    }
                                    break;
                                 }
                                 §§goto(addr318);
                                 §§push(§§pop() + " was paused.");
                              }
                              else
                              {
                                 §§goto(addr500);
                              }
                           }
                           else
                           {
                              §§push(this.skipFailed);
                              if(_loc7_)
                              {
                              }
                              §§goto(addr461);
                           }
                           §§goto(addr510);
                        }
                        addr346:
                        if(§§pop())
                        {
                           if(_loc8_ || Boolean(_loc3_))
                           {
                              §§pop();
                              if(_loc8_ || Boolean(this))
                              {
                                 §§push(_loc3_.status);
                                 if(_loc8_ || Boolean(param1))
                                 {
                                    §§push(LoaderStatus.FAILED);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       §§goto(addr380);
                                    }
                                 }
                                 §§goto(addr428);
                              }
                           }
                           §§goto(addr510);
                        }
                        §§goto(addr388);
                     }
                  }
                  §§push(!§§pop());
                  if(!(_loc7_ && _loc2_))
                  {
                     §§push(§§pop());
                     if(_loc8_)
                     {
                        §§goto(addr346);
                     }
                     §§goto(addr543);
                  }
                  §§goto(addr388);
               }
               addr100:
               if(!(_loc7_ && _loc2_))
               {
                  §§push(_activeLoaders == null);
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     §§push(!§§pop());
                     if(_loc8_ || Boolean(_loc3_))
                     {
                     }
                     addr112:
                     if(§§pop())
                     {
                        addr152:
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(Boolean(this.vars.auditSize));
                           if(_loc7_ && _loc2_)
                           {
                              addr138:
                              §§push(§§pop());
                              if(!(_loc7_ && _loc2_))
                              {
                                 addr146:
                                 §§push(§§pop());
                                 if(_loc8_)
                                 {
                                 }
                                 addr155:
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                 }
                              }
                           }
                           §§push(§§pop());
                        }
                        §§push(_loc2_);
                        if(!_loc7_)
                        {
                           §§goto(addr155);
                        }
                     }
                     else
                     {
                        §§push(LoaderMax.defaultAuditSize);
                        if(_loc8_)
                        {
                           §§goto(addr138);
                        }
                     }
                     addr180:
                     if(§§pop())
                     {
                        if(_loc8_ || _loc2_)
                        {
                           _auditSize(null);
                           if(!_loc7_)
                           {
                              return;
                           }
                           addr214:
                           §§push(0);
                           if(_loc8_ || Boolean(param1))
                           {
                              §§push(§§pop());
                           }
                           _loc6_ = §§pop();
                        }
                     }
                     else
                     {
                        §§push(_loaders.length);
                        if(_loc8_)
                        {
                           _loc4_ = §§pop();
                           if(_loc8_ || Boolean(this))
                           {
                              §§goto(addr214);
                           }
                           addr240:
                           §§goto(addr214);
                           §§push(0);
                        }
                     }
                     _loc5_ = §§pop();
                     if(!(_loc7_ && Boolean(this)))
                     {
                        addr231:
                        _calculateProgress();
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           §§goto(addr240);
                        }
                     }
                  }
                  addr179:
                  §§goto(addr180);
                  §§push(!§§pop());
               }
               if(_status == LoaderStatus.LOADING)
               {
                  if(_loc8_)
                  {
                     §§push("auditSize" in this.vars);
                     if(_loc8_)
                     {
                        §§goto(addr112);
                     }
                  }
                  §§goto(addr231);
               }
               return;
            }
            §§goto(addr510);
         }
      }
      
      public function append(param1:LoaderCore) : LoaderCore
      {
         return insert(param1,_loaders.length);
      }
      
      override protected function _progressHandler(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            §§push(_dispatchChildProgress);
            if(_loc5_)
            {
               §§push(§§pop());
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§pop();
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           §§push(param1 == null);
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              §§push(!§§pop());
                              if(_loc4_ && Boolean(param1))
                              {
                              }
                              addr305:
                              §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 addr314:
                                 §§push(_loc3_ == _cachedBytesTotal);
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    addr330:
                                    §§push(!§§pop());
                                 }
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       addr334:
                                       dispatchEvent(new LoaderEvent(LoaderEvent.PROGRESS,this));
                                       if(_loc5_)
                                       {
                                       }
                                    }
                                    §§goto(addr347);
                                 }
                              }
                              §§goto(addr347);
                           }
                           addr226:
                           §§push(!§§pop());
                           if(_loc5_ || Boolean(_loc3_))
                           {
                           }
                           §§goto(addr330);
                        }
                        addr131:
                        §§push(_cachedBytesLoaded);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           _loc2_ = §§pop();
                           if(_loc5_ || Boolean(param1))
                           {
                              addr148:
                              §§push(_cachedBytesTotal);
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 _loc3_ = §§pop();
                                 if(_loc5_ || Boolean(param1))
                                 {
                                    addr172:
                                    _calculateProgress();
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       §§push(_loc2_);
                                       if(_loc5_ || Boolean(_loc3_))
                                       {
                                       }
                                       §§goto(addr314);
                                    }
                                    §§goto(addr347);
                                 }
                              }
                              §§push(§§pop() == 0);
                              if(_loc5_)
                              {
                              }
                              addr245:
                              §§pop();
                              if(_loc5_)
                              {
                                 §§push(_status == LoaderStatus.LOADING);
                                 if(!_loc4_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       addr262:
                                       §§push(§§pop());
                                       if(_loc5_ || Boolean(param1))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc4_)
                                             {
                                             }
                                             addr293:
                                             §§push(!§§pop());
                                             if(_loc5_ || Boolean(_loc2_))
                                             {
                                                addr301:
                                                §§push(§§pop());
                                             }
                                          }
                                          §§goto(addr314);
                                       }
                                    }
                                    §§goto(addr305);
                                 }
                                 §§pop();
                                 if(!(_loc4_ && Boolean(_loc3_)))
                                 {
                                    §§push(_loc2_);
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr314);
                                 }
                              }
                              §§goto(addr305);
                           }
                           §§goto(addr314);
                        }
                        §§push(§§pop() == _cachedBytesLoaded);
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr293);
                        }
                        §§goto(addr330);
                     }
                     §§push(§§pop());
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              §§pop();
                              if(_loc5_)
                              {
                                 addr207:
                                 §§push(_cachedBytesLoaded == 0);
                                 if(_loc4_ && Boolean(_loc2_))
                                 {
                                 }
                              }
                              §§goto(addr347);
                           }
                        }
                        if(§§pop())
                        {
                           if(!_loc5_)
                           {
                              §§goto(addr334);
                           }
                           §§goto(addr347);
                        }
                        else
                        {
                           §§push(_cachedBytesLoaded == _cachedBytesTotal);
                           if(!_loc4_)
                           {
                              §§goto(addr226);
                           }
                           §§goto(addr245);
                        }
                     }
                     addr242:
                     if(!§§pop())
                     {
                        if(_loc5_)
                        {
                           §§goto(addr245);
                        }
                        §§goto(addr301);
                     }
                     §§goto(addr262);
                  }
                  if(§§pop())
                  {
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     §§goto(addr172);
                  }
                  addr86:
                  §§push(_dispatchProgress);
                  if(!(_loc4_ && Boolean(_loc3_)))
                  {
                     §§push(§§pop());
                     if(!(_loc4_ && Boolean(this)))
                     {
                        if(§§pop())
                        {
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              §§pop();
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§push(_status == LoaderStatus.DISPOSED);
                                 if(!_loc4_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr226);
                              }
                              §§goto(addr207);
                           }
                           §§goto(addr262);
                        }
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              §§goto(addr131);
                           }
                           §§goto(addr148);
                        }
                        else
                        {
                           _cacheIsDirty = true;
                        }
                        addr347:
                        return;
                     }
                  }
                  §§goto(addr301);
               }
               addr302:
               if(!§§pop())
               {
                  if(_loc5_)
                  {
                     §§goto(addr305);
                  }
                  §§goto(addr330);
               }
               §§goto(addr314);
            }
            §§push(§§pop());
            if(_loc5_ || Boolean(this))
            {
               §§goto(addr242);
            }
            §§goto(addr302);
         }
         dispatchEvent(new LoaderEvent(LoaderEvent.CHILD_PROGRESS,param1.target));
         if(_loc5_)
         {
            §§goto(addr86);
         }
         §§goto(addr314);
      }
      
      protected function _prioritizeHandler(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:* = 0;
         var _loc2_:LoaderCore = param1.target as LoaderCore;
         if(!_loc5_)
         {
            §§push(_loaders);
            if(_loc4_)
            {
               §§pop().splice(getChildIndex(_loc2_),1);
               addr44:
               if(_loc4_)
               {
                  §§push(_loaders);
               }
               §§push(_status == LoaderStatus.LOADING);
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§goto(addr111);
               }
               §§pop();
               if(_loc4_)
               {
                  §§push(_loc2_ in _activeLoaders);
                  if(_loc4_)
                  {
                     §§goto(addr110);
                  }
                  addr111:
                  §§push(§§pop());
                  if(_loc4_)
                  {
                     if(§§pop())
                     {
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           §§pop();
                           if(_loc4_ || Boolean(this))
                           {
                              addr81:
                              §§push(_loc2_.status <= LoaderStatus.LOADING);
                              if(_loc5_ && Boolean(_loc3_))
                              {
                              }
                           }
                           §§goto(addr119);
                        }
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(_loc3_))
                     {
                     }
                     addr110:
                     §§push(!§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr119);
                     }
                     §§goto(addr123);
                  }
                  §§goto(addr119);
               }
               §§goto(addr123);
            }
            §§pop().unshift(_loc2_);
            if(_loc4_ || Boolean(_loc3_))
            {
               §§goto(addr44);
            }
            §§goto(addr81);
         }
         this.maxConnections = 1;
         if(_loc4_ || Boolean(_loc2_))
         {
            _loadNext(null);
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr123);
            }
         }
         addr119:
         _cancelActiveLoaders();
         if(!_loc5_)
         {
            addr123:
            §§push(this.maxConnections);
            if(_loc4_)
            {
               §§push(§§pop());
            }
            _loc3_ = §§pop();
            if(_loc5_ && Boolean(_loc2_))
            {
            }
            this.maxConnections = _loc3_;
         }
      }
      
      public function get numChildren() : uint
      {
         return _loaders.length;
      }
      
      override public function get content() : *
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:Array = [];
         var _loc2_:* = int(_loaders.length);
         do
         {
            §§push(_loc2_);
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§push(§§pop() - 1);
               if(_loc4_)
               {
                  §§push(§§pop());
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     §§push(§§pop());
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc2_ = §§pop();
                     }
                  }
                  addr82:
                  if(§§pop() <= §§pop())
                  {
                     break;
                  }
                  continue;
               }
            }
            §§goto(addr82);
         }
         while(_loc1_[_loc2_] = LoaderCore(_loaders[_loc2_]).content, !(_loc3_ && _loc3_));
         
         return _loc1_;
      }
      
      public function replaceURLText(param1:String, param2:String, param3:Boolean = false) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc5_:LoaderItem = null;
         var _loc4_:Array = getChildren(param3,true);
         var _loc6_:* = int(_loc4_.length);
         while(true)
         {
            §§push(_loc6_);
            if(_loc8_ || Boolean(param1))
            {
               §§push(§§pop() - 1);
               if(_loc8_ || param3)
               {
                  §§push(§§pop());
                  if(_loc8_ || Boolean(param1))
                  {
                     §§push(§§pop());
                     if(_loc7_)
                     {
                     }
                     addr109:
                     if(§§pop() <= §§pop())
                     {
                        break;
                     }
                     _loc5_ = _loc4_[_loc6_];
                     _loc5_.url = _loc5_.url.split(param1).join(param2);
                     if(_loc8_)
                     {
                        if(!("alternateURL" in _loc5_.vars))
                        {
                           continue;
                        }
                        if(_loc7_ && param3)
                        {
                           continue;
                        }
                     }
                     _loc5_.vars.alternateURL = _loc5_.vars.alternateURL.split(param1).join(param2);
                     continue;
                  }
                  _loc6_ = §§pop();
               }
            }
            §§goto(addr109);
         }
      }
      
      override public function get auditedSize() : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc2_))
         {
            if(!this.skipPaused)
            {
               §§push(LoaderStatus.PAUSED);
               if(_loc3_)
               {
                  addr40:
                  §§push(§§pop());
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  §§goto(addr49);
               }
            }
            addr48:
            addr49:
            var _loc1_:* = §§pop();
            var _loc2_:* = int(_loaders.length);
            while(true)
            {
               §§push(_loc2_);
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(§§pop() - 1);
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr148);
               }
               §§push(§§pop());
               if(!_loc4_)
               {
                  §§push(§§pop());
                  if(_loc3_ || _loc3_)
                  {
                     _loc2_ = §§pop();
                     §§goto(addr148);
                  }
               }
               addr148:
               if(§§pop() <= -1)
               {
                  §§push(true);
                  break;
               }
               §§push(!LoaderCore(_loaders[_loc2_]).auditedSize);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr110);
                     }
                     §§pop();
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(LoaderCore(_loaders[_loc2_]).status <= _loc1_);
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        break;
                     }
                     continue;
                  }
               }
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     continue;
                  }
                  §§push(false);
                  if(!(_loc3_ || _loc3_))
                  {
                     break;
                  }
               }
               continue;
               addr110:
               return §§pop();
            }
            return §§pop();
            §§push(§§pop());
         }
         §§push(LoaderStatus.COMPLETED);
         if(_loc3_ || _loc3_)
         {
            §§push(§§pop());
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         §§goto(addr48);
      }
      
      override public function get status() : int
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:Array = null;
         var _loc2_:* = 0;
         if(_loc6_ || Boolean(_loc1_))
         {
            if(_status == LoaderStatus.COMPLETED)
            {
            }
            §§goto(addr264);
         }
         _loc1_ = [0,0,0,0,0,0];
         if(_loc6_ || _loc3_)
         {
            _loc2_ = int(_loaders.length);
         }
         var _loc3_:*;
         var _loc5_:*;
         var _loc4_:*;
         do
         {
            §§push(_loc2_);
            if(_loc6_)
            {
               §§push(§§pop() - 1);
               if(_loc7_ && Boolean(_loc1_))
               {
               }
               addr110:
               if(§§pop() > -1)
               {
                  continue;
               }
               if(_loc6_ || Boolean(_loc1_))
               {
                  §§push(this.skipFailed);
                  if(_loc6_)
                  {
                     §§push(!§§pop());
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(§§pop());
                        if(_loc6_ || Boolean(_loc1_))
                        {
                           if(§§pop())
                           {
                              if(!_loc7_)
                              {
                                 §§pop();
                                 if(!(_loc7_ && Boolean(_loc1_)))
                                 {
                                    §§push(_loc1_[4] == 0);
                                    if(_loc6_ || Boolean(_loc1_))
                                    {
                                    }
                                 }
                              }
                              §§push(!§§pop());
                              if(_loc6_ || Boolean(_loc1_))
                              {
                              }
                           }
                           §§push(§§pop());
                           if(_loc6_)
                           {
                           }
                           addr212:
                           addr198:
                           if(§§pop())
                           {
                              if(_loc6_)
                              {
                              }
                              addr211:
                              §§push(!§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 _status = LoaderStatus.FAILED;
                                 if(!(_loc7_ && Boolean(_loc3_)))
                                 {
                                    addr231:
                                    break;
                                 }
                                 addr255:
                                 _status = LoaderStatus.READY;
                                 if(_loc6_)
                                 {
                                 }
                              }
                              break;
                           }
                           if(_loc1_[0] + _loc1_[1] != 0)
                           {
                              if(_loc6_ || Boolean(this))
                              {
                                 §§goto(addr255);
                              }
                           }
                           break;
                           _cacheIsDirty = true;
                           break;
                        }
                        if(!§§pop())
                        {
                           if(_loc6_)
                           {
                           }
                           §§goto(addr211);
                        }
                        §§goto(addr212);
                     }
                     §§pop();
                     if(_loc6_)
                     {
                     }
                     §§goto(addr231);
                  }
                  §§pop();
                  if(_loc6_)
                  {
                     §§push(_loc1_[3] == 0);
                     if(_loc6_)
                     {
                        §§goto(addr211);
                     }
                     §§goto(addr212);
                  }
                  §§goto(addr255);
               }
               §§push(this.skipPaused);
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  §§push(!§§pop());
                  if(_loc6_)
                  {
                     §§goto(addr198);
                     §§push(§§pop());
                  }
               }
               §§goto(addr212);
            }
            §§push(§§pop());
            if(_loc6_ || Boolean(_loc1_))
            {
               §§push(§§pop());
               if(_loc6_ || Boolean(_loc3_))
               {
               }
               §§goto(addr110);
            }
            _loc2_ = §§pop();
            §§goto(addr110);
         }
         while(_loc3_ = _loc1_, _loc5_ = _loc3_[_loc4_ = LoaderCore(_loaders[_loc2_]).status] + 1, if(!(_loc7_ && Boolean(_loc1_)))
         {
            _loc3_[_loc4_] = _loc5_;
         }, !_loc7_);
         
         addr264:
         return _status;
      }
      
      override protected function _calculateProgress() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:LoaderCore = null;
         var _loc3_:* = 0;
         if(_loc4_)
         {
            _cachedBytesLoaded = 0;
            if(_loc4_)
            {
               _cachedBytesTotal = 0;
            }
         }
         var _loc1_:* = int(_loaders.length);
         while(true)
         {
            §§push(_loc1_);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§push(§§pop() - 1);
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop());
                     if(_loc4_ || Boolean(_loc1_))
                     {
                     }
                     addr258:
                     if(§§pop() <= §§pop())
                     {
                        break;
                     }
                     _loc2_ = _loaders[_loc1_];
                     if(_loc4_ || Boolean(_loc1_))
                     {
                        §§push(_loc2_.status);
                        if(_loc4_)
                        {
                           §§push(§§pop());
                           if(_loc4_ || Boolean(this))
                           {
                              _loc3_ = §§pop();
                              if(_loc4_ || Boolean(_loc3_))
                              {
                                 §§push(_loc3_);
                                 if(!(_loc5_ && Boolean(_loc2_)))
                                 {
                                    §§push(LoaderStatus.COMPLETED);
                                    if(_loc4_ || Boolean(_loc1_))
                                    {
                                       §§push(§§pop() <= §§pop());
                                       if(!_loc5_)
                                       {
                                          §§push(§§pop());
                                          if(_loc4_)
                                          {
                                             if(!§§pop())
                                             {
                                                if(!_loc5_)
                                                {
                                                   §§pop();
                                                   if(!(_loc5_ && Boolean(this)))
                                                   {
                                                      addr195:
                                                      §§push(this.skipPaused);
                                                      if(_loc4_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc4_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc5_)
                                                            {
                                                            }
                                                            addr180:
                                                            if(§§pop())
                                                            {
                                                               if(_loc4_)
                                                               {
                                                                  §§pop();
                                                                  if(!(_loc4_ || Boolean(_loc3_)))
                                                                  {
                                                                     continue;
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         addr179:
                                                         §§goto(addr180);
                                                         §§push(§§pop());
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(_loc5_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                         addr211:
                                                         _cachedBytesTotal += _loc2_.bytesTotal;
                                                      }
                                                      continue;
                                                   }
                                                   _cachedBytesLoaded += _loc2_.bytesLoaded;
                                                   if(!_loc4_)
                                                   {
                                                      continue;
                                                   }
                                                   §§goto(addr211);
                                                }
                                             }
                                             addr143:
                                             §§push(§§pop());
                                             if(!(_loc5_ && Boolean(_loc1_)))
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc4_ || Boolean(_loc2_))
                                                   {
                                                   }
                                                   addr171:
                                                   §§push(!§§pop());
                                                   if(_loc4_ || Boolean(this))
                                                   {
                                                      §§goto(addr179);
                                                   }
                                                }
                                                §§goto(addr195);
                                             }
                                             §§goto(addr180);
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc5_)
                                             {
                                                §§pop();
                                                if(_loc5_)
                                                {
                                                }
                                                addr167:
                                                §§push(this.skipFailed);
                                                if(_loc4_)
                                                {
                                                   §§goto(addr171);
                                                }
                                                §§goto(addr195);
                                             }
                                          }
                                          §§goto(addr143);
                                       }
                                       addr159:
                                       §§pop();
                                       if(!(_loc4_ || Boolean(_loc1_)))
                                       {
                                          continue;
                                       }
                                       §§goto(addr167);
                                    }
                                    addr135:
                                    §§push(§§pop() == §§pop());
                                    if(!(_loc5_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr143);
                                    }
                                    §§goto(addr159);
                                 }
                              }
                              §§push(_loc3_);
                              if(_loc5_ && Boolean(_loc3_))
                              {
                              }
                           }
                           addr194:
                           §§goto(addr195);
                           §§push(§§pop() == LoaderStatus.FAILED);
                        }
                        §§push(LoaderStatus.PAUSED);
                        if(_loc4_)
                        {
                           §§goto(addr135);
                        }
                     }
                     §§goto(addr194);
                     §§push(_loc3_);
                  }
                  _loc1_ = §§pop();
               }
            }
            §§goto(addr258);
         }
         if(!(_loc5_ && Boolean(this)))
         {
            _cacheIsDirty = false;
         }
      }
      
      public function insert(param1:LoaderCore, param2:uint = 999999999) : LoaderCore
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:* = null;
         if(_loc6_)
         {
            §§push(param1 == null);
            if(!_loc7_)
            {
               §§push(§§pop());
               if(_loc6_)
               {
                  if(!§§pop())
                  {
                     addr51:
                     if(!_loc7_)
                     {
                        §§pop();
                        if(!_loc7_)
                        {
                           §§push(param1 == this);
                           if(_loc7_ && Boolean(_loc3_))
                           {
                           }
                        }
                        addr134:
                        §§push(_loaders);
                        if(_loc6_)
                        {
                           addr139:
                           param2 = uint(§§pop().length);
                           if(_loc6_)
                           {
                              addr142:
                              §§push(_loaders);
                           }
                        }
                        §§pop().splice(param2,0,param1);
                        if(_loc6_ || Boolean(param2))
                        {
                        }
                        addr157:
                        var _loc4_:* = 0;
                        var _loc5_:* = _listenerTypes;
                        for(_loc4_ in _loc5_)
                        {
                           §§push(_loc4_);
                           if(!(_loc7_ && Boolean(param2)))
                           {
                              _loc3_ = §§pop();
                              if(_loc6_)
                              {
                                 §§push(_loc3_);
                                 if(_loc6_ || Boolean(param2))
                                 {
                                 }
                                 addr215:
                                 §§push(§§pop() == "onInit");
                                 if(_loc6_ || Boolean(this))
                                 {
                                    addr224:
                                    §§push(!§§pop());
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc6_ || Boolean(param2))
                                    {
                                       addr233:
                                       param1.addEventListener(_listenerTypes[_loc3_],_passThroughEvent,false,-100,true);
                                    }
                                 }
                              }
                              continue;
                           }
                           §§push("onProgress");
                           if(!_loc7_)
                           {
                              §§push(§§pop() == §§pop());
                              if(!_loc7_)
                              {
                                 §§push(!§§pop());
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc6_)
                                       {
                                          §§pop();
                                          if(!_loc7_)
                                          {
                                             §§goto(addr215);
                                             §§push(_loc3_);
                                          }
                                          §§goto(addr233);
                                       }
                                       §§goto(addr224);
                                    }
                                 }
                              }
                           }
                           §§goto(addr215);
                        }
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           param1.addEventListener(LoaderEvent.PROGRESS,_progressHandler,false,-100,true);
                           if(!_loc7_)
                           {
                              param1.addEventListener("prioritize",_prioritizeHandler,false,-100,true);
                              if(!_loc7_)
                              {
                                 addr272:
                                 param1.addEventListener("dispose",_disposeHandler,false,-100,true);
                                 if(_loc6_)
                                 {
                                    _cacheIsDirty = true;
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       if(_status == LoaderStatus.LOADING)
                                       {
                                          if(_loc7_ && Boolean(this))
                                          {
                                             addr320:
                                          }
                                       }
                                       else if(_status != LoaderStatus.PAUSED)
                                       {
                                          if(!_loc7_)
                                          {
                                             _status = LoaderStatus.READY;
                                             if(!(_loc7_ && Boolean(param1)))
                                             {
                                                §§goto(addr320);
                                             }
                                             addr388:
                                             this.load(false);
                                             if(_loc7_ && Boolean(_loc3_))
                                             {
                                             }
                                             §§goto(addr402);
                                          }
                                          §§goto(addr398);
                                       }
                                       else if(_prePauseStatus == LoaderStatus.COMPLETED)
                                       {
                                          if(_loc7_)
                                          {
                                          }
                                          addr398:
                                          §§goto(addr402);
                                       }
                                       addr338:
                                       §§push(this.autoLoad);
                                       if(!_loc7_)
                                       {
                                          §§push(§§pop());
                                          if(_loc6_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc6_ || Boolean(param1))
                                                {
                                                }
                                             }
                                             §§goto(addr367);
                                          }
                                       }
                                       §§pop();
                                       if(_loc7_ && Boolean(this))
                                       {
                                       }
                                       §§goto(addr388);
                                    }
                                    §§goto(addr338);
                                 }
                                 if(_status != LoaderStatus.LOADING)
                                 {
                                    if(_loc6_ || Boolean(param2))
                                    {
                                       §§goto(addr388);
                                    }
                                 }
                                 else
                                 {
                                    _loadNext(null);
                                 }
                                 §§goto(addr388);
                              }
                              _prePauseStatus = LoaderStatus.READY;
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§goto(addr338);
                              }
                           }
                        }
                        addr367:
                        if(§§pop())
                        {
                           if(_loc7_)
                           {
                           }
                        }
                        addr402:
                        return param1;
                        §§push(param1.status == LoaderStatus.READY);
                     }
                     §§pop();
                     if(!(_loc7_ && Boolean(param1)))
                     {
                        addr63:
                        if(_status == LoaderStatus.DISPOSED)
                        {
                           if(!(_loc7_ && Boolean(this)))
                           {
                              return null;
                           }
                        }
                        else
                        {
                           if(this != param1.rootLoader)
                           {
                              if(_loc6_)
                              {
                                 _removeLoader(param1,false);
                                 if(_loc6_ || Boolean(param2))
                                 {
                                 }
                                 addr116:
                                 §§push(param2);
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    if(§§pop() > _loaders.length)
                                    {
                                       if(_loc6_ || Boolean(param1))
                                       {
                                          §§goto(addr134);
                                       }
                                    }
                                 }
                                 §§goto(addr139);
                              }
                           }
                           §§push(param1.rootLoader);
                           if(_loc6_)
                           {
                              if(§§pop() == _globalRootLoader)
                              {
                                 if(!(_loc7_ && Boolean(param2)))
                                 {
                                    §§push(param1.rootLoader);
                                 }
                              }
                              §§goto(addr116);
                           }
                           §§pop().remove(param1);
                           if(_loc6_ || Boolean(this))
                           {
                              §§goto(addr116);
                           }
                        }
                        §§goto(addr142);
                     }
                  }
               }
               addr43:
               if(!§§pop())
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§goto(addr51);
                  }
               }
               §§goto(addr63);
            }
            §§goto(addr43);
            §§push(§§pop());
         }
         if(this != _globalRootLoader)
         {
            §§goto(addr157);
         }
         §§goto(addr272);
      }
      
      public function getChildren(param1:Boolean = false, param2:Boolean = false) : Array
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:Array = [];
         var _loc4_:int = int(_loaders.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            §§push(param2);
            if(_loc7_ || Boolean(this))
            {
               §§push(!§§pop());
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§push(§§pop());
                  if(!_loc6_)
                  {
                     if(!§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§pop();
                           addr134:
                           if(!(_loc6_ && Boolean(_loc3_)))
                           {
                              addr135:
                              §§push(_loaders);
                              if(!(_loc6_ && param2))
                              {
                                 §§push(_loc5_);
                                 if(!(_loc6_ && param2))
                                 {
                                    §§push(§§pop()[§§pop()] is LoaderMax);
                                    if(!(_loc6_ && param1))
                                    {
                                       §§push(!§§pop());
                                       if(_loc7_ || Boolean(this))
                                       {
                                       }
                                       addr140:
                                       if(§§pop())
                                       {
                                          if(!(_loc7_ || Boolean(_loc3_)))
                                          {
                                             continue;
                                          }
                                          addr155:
                                          _loc3_ = _loc3_.concat(_loaders[_loc5_].getChildren(true,param2));
                                       }
                                       _loc5_++;
                                       if(_loc6_)
                                       {
                                          break;
                                       }
                                       continue;
                                    }
                                 }
                                 addr136:
                                 §§goto(addr140);
                                 §§push(Boolean(§§pop()[§§pop()].hasOwnProperty("getChildren")));
                              }
                              §§goto(addr136);
                              §§push(_loc5_);
                           }
                           §§goto(addr135);
                           §§push(_loaders);
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc7_ || param1)
                        {
                           _loc3_.push(_loaders[_loc5_]);
                           if(_loc6_)
                           {
                              continue;
                           }
                        }
                        §§goto(addr155);
                     }
                     §§push(param1);
                     if(_loc7_)
                     {
                        §§push(§§pop());
                        if(!_loc6_)
                        {
                           §§push(§§pop());
                        }
                        §§goto(addr140);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                     }
                  }
                  §§goto(addr140);
               }
            }
            §§pop();
            if(!(_loc7_ || param1))
            {
               continue;
            }
            §§goto(addr134);
         }
         return _loc3_;
      }
      
      protected function _auditSize(param1:Event = null) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:LoaderCore = null;
         var _loc5_:Boolean = false;
         if(_loc7_)
         {
            if(param1 != null)
            {
               if(!(_loc8_ && Boolean(param1)))
               {
                  param1.target.removeEventListener("auditedSize",_auditSize);
                  if(_loc8_)
                  {
                  }
               }
               param1.target.removeEventListener(LoaderEvent.FAIL,_auditSize);
            }
         }
         var _loc2_:uint = _loaders.length;
         if(_loc7_)
         {
            if(!this.skipPaused)
            {
               §§push(LoaderStatus.PAUSED);
               if(_loc7_ || _loc3_)
               {
                  §§push(§§pop());
                  if(_loc8_)
                  {
                  }
                  §§goto(addr83);
               }
            }
            addr82:
            addr83:
            var _loc3_:* = §§pop();
            var _loc6_:int = 0;
            while(_loc6_ < _loc2_)
            {
               _loc4_ = _loaders[_loc6_];
               §§push(_loc4_.auditedSize);
               if(!(_loc8_ && _loc3_))
               {
                  §§push(!§§pop());
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                        }
                        addr156:
                        if(!§§pop())
                        {
                           if(!_loc8_)
                           {
                              addr159:
                              _loc4_.addEventListener("auditedSize",_auditSize,false,-100,true);
                              if(!_loc8_)
                              {
                                 _loc4_.addEventListener(LoaderEvent.FAIL,_auditSize,false,-100,true);
                                 if(_loc8_ && Boolean(param1))
                                 {
                                    continue;
                                 }
                              }
                              addr192:
                              _loc4_.auditSize();
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 addr201:
                                 _loc6_++;
                              }
                              continue;
                           }
                        }
                        _loc5_ = true;
                        if(!(_loc7_ || Boolean(_loc2_)))
                        {
                           continue;
                        }
                        §§goto(addr192);
                     }
                     addr140:
                     if(§§pop())
                     {
                        if(!(_loc8_ && _loc3_))
                        {
                           §§push(_loc5_);
                           if(_loc7_ || Boolean(this))
                           {
                           }
                           §§goto(addr156);
                        }
                     }
                     §§goto(addr201);
                  }
               }
               §§pop();
               if(!(_loc8_ && _loc3_))
               {
                  §§push(_loc4_.status <= _loc3_);
                  if(!(_loc8_ && Boolean(this)))
                  {
                     §§goto(addr140);
                  }
                  §§goto(addr156);
               }
               §§goto(addr159);
            }
            if(!(_loc8_ && Boolean(param1)))
            {
               if(!_loc5_)
               {
                  if(_loc7_)
                  {
                     if(_status == LoaderStatus.LOADING)
                     {
                        if(_loc8_)
                        {
                        }
                     }
                     addr239:
                     dispatchEvent(new Event("auditedSize"));
                  }
               }
               §§goto(addr244);
            }
            _loadNext(null);
            if(!(_loc8_ && Boolean(_loc2_)))
            {
               §§goto(addr239);
            }
            addr244:
            return;
            §§push(§§pop());
         }
         §§push(LoaderStatus.COMPLETED);
         if(!(_loc8_ && Boolean(param1)))
         {
            §§push(§§pop());
            if(_loc8_ && Boolean(_loc2_))
            {
            }
         }
         §§goto(addr82);
      }
      
      public function getChildrenByStatus(param1:int, param2:Boolean = false) : Array
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:Array = [];
         var _loc4_:Array = getChildren(param2,false);
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            if(LoaderCore(_loc4_[_loc6_]).status == param1)
            {
               if(!(_loc7_ || param2))
               {
                  continue;
               }
               _loc3_.push(_loc4_[_loc6_]);
               if(_loc8_ && Boolean(param1))
               {
                  continue;
               }
            }
            _loc6_++;
            if(!(_loc7_ || param2))
            {
               break;
            }
         }
         return _loc3_;
      }
   }
}

