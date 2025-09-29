package com.greensock.loading
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.core.LoaderCore;
   import flash.events.Event;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.SecurityDomain;
   import flash.utils.getTimer;
   
   public class XMLLoader extends DataLoader
   {
      private static var _classActivated:Boolean;
      
      protected static var _varTypes:Object;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _classActivated = _activateClass("XMLLoader",XMLLoader,"xml,php,jsp,asp,cfm,cfml,aspx");
         if(!(_loc1_ && XMLLoader))
         {
            _varTypes = {
               "skipFailed":true,
               "skipPaused":true,
               "autoLoad":false,
               "paused":false,
               "load":false,
               "noCache":false,
               "maxConnections":2,
               "autoPlay":false,
               "autoDispose":false,
               "smoothing":false,
               "estimatedBytes":1,
               "x":1,
               "y":1,
               "z":1,
               "rotationX":1,
               "rotationY":1,
               "rotationZ":1,
               "width":1,
               "height":1,
               "scaleX":1,
               "scaleY":1,
               "rotation":1,
               "alpha":1,
               "visible":true,
               "bgColor":0,
               "bgAlpha":0,
               "deblocking":1,
               "repeat":1,
               "checkPolicyFile":false,
               "centerRegistration":false,
               "bufferTime":5,
               "volume":1,
               "bufferMode":false,
               "estimatedDuration":200,
               "crop":false,
               "autoAdjustBuffer":true,
               "suppressInitReparentEvents":true
            };
            if(_loc1_ && XMLLoader)
            {
            }
            §§goto(addr131);
         }
      }
      
      public static var RAW_LOAD:String = "rawLoad";
      
      addr131:
      
      protected var _loadingQueue:LoaderMax;
      
      protected var _parsed:LoaderMax;
      
      protected var _initted:Boolean;
      
      public function XMLLoader(param1:*, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || param1)
         {
            super(param1,param2);
            if(!(_loc3_ && Boolean(param2)))
            {
               _preferEstimatedBytesInAudit = true;
               if(_loc4_)
               {
               }
            }
            §§goto(addr61);
         }
         _type = "XMLLoader";
         if(_loc4_ || _loc3_)
         {
            §§goto(addr61);
         }
         addr61:
         _loader.dataFormat = "text";
      }
      
      protected static function _parseVars(param1:XML) : Object
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc5_:* = null;
         var _loc6_:ApplicationDomain = null;
         var _loc8_:XML = null;
         var _loc2_:Object = {"rawXML":param1};
         var _loc7_:XMLList = param1.attributes();
         for each(_loc8_ in _loc7_)
         {
            §§push(_loc8_.name());
            if(!(_loc12_ && Boolean(_loc3_)))
            {
               _loc3_ = §§pop();
               if(_loc11_ || Boolean(param1))
               {
                  §§push(_loc8_.toString());
                  if(_loc11_ || Boolean(_loc2_))
                  {
                     _loc5_ = §§pop();
                     if(_loc11_ || Boolean(_loc2_))
                     {
                     }
                     addr240:
                     continue;
                  }
               }
               §§push(_loc3_);
               if(_loc11_)
               {
                  §§push("url");
                  if(!(_loc12_ && Boolean(_loc2_)))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc11_)
                        {
                           continue;
                        }
                        addr227:
                        _loc2_[_loc3_] = Number(_loc5_);
                        if(!(_loc11_ || XMLLoader))
                        {
                           continue;
                        }
                     }
                     else
                     {
                        §§push(_loc3_);
                        if(_loc11_ || Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr240);
                  }
                  addr217:
                  if(§§pop() != §§pop())
                  {
                     _loc2_[_loc3_] = _loc5_;
                     continue;
                  }
                  if(!_loc12_)
                  {
                     §§goto(addr227);
                  }
                  §§goto(addr240);
               }
               §§push("context");
               if(_loc11_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc11_)
                     {
                        continue;
                     }
                     _loc2_.context = new LoaderContext(true,_loc5_ == "own" ? ApplicationDomain.currentDomain : (_loc5_ == "separate" ? new ApplicationDomain() : new ApplicationDomain(ApplicationDomain.currentDomain)),!_isLocal ? SecurityDomain.currentDomain : null);
                     if(!(_loc12_ && Boolean(_loc3_)))
                     {
                        continue;
                     }
                  }
                  else
                  {
                     §§push(typeof _varTypes[_loc3_]);
                     if(_loc11_ || Boolean(param1))
                     {
                        §§push(§§pop());
                        if(!(_loc12_ && XMLLoader))
                        {
                           _loc4_ = §§pop();
                        }
                        addr183:
                        if(§§pop() == §§pop())
                        {
                           if(_loc11_ || XMLLoader)
                           {
                              _loc2_[_loc3_] = Boolean(_loc5_ == "true" || _loc5_ == "1");
                              if(!(_loc11_ || Boolean(param1)))
                              {
                                 §§goto(addr227);
                              }
                           }
                           continue;
                        }
                        §§push(_loc4_);
                     }
                     §§goto(addr183);
                     §§push("boolean");
                  }
                  §§goto(addr240);
               }
            }
            §§goto(addr217);
            §§push("number");
         }
         return _loc2_;
      }
      
      public static function parseLoaders(param1:XML, param2:LoaderMax, param3:LoaderMax = null) : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc4_:XML = null;
         var _loc6_:LoaderMax = null;
         var _loc7_:Array = null;
         var _loc8_:* = 0;
         var _loc9_:Class = null;
         var _loc10_:Object = null;
         var _loc11_:LoaderCore = null;
         var _loc12_:* = null;
         var _loc5_:String = String(param1.name()).toLowerCase();
         if(_loc5_ == "loadermax")
         {
            _loc6_ = param2.append(new LoaderMax(_parseVars(param1))) as LoaderMax;
            if(_loc16_ || Boolean(param2))
            {
               §§push(param3 == null);
               if(!(_loc15_ && Boolean(param1)))
               {
                  §§push(!§§pop());
                  if(!(_loc15_ && Boolean(param3)))
                  {
                     §§push(§§pop());
                     if(!(_loc15_ && XMLLoader))
                     {
                        if(§§pop())
                        {
                           if(_loc16_)
                           {
                           }
                           addr162:
                           addr163:
                           if(!§§pop())
                           {
                              if(_loc16_ || XMLLoader)
                              {
                              }
                           }
                           addr193:
                           for each(_loc4_ in param1.children())
                           {
                              if(_loc16_)
                              {
                                 parseLoaders(new XML(_loc4_.toXMLString()),_loc6_,param3);
                              }
                           }
                           if(_loc16_ || Boolean(param1))
                           {
                              §§push("replaceURLText");
                              if(!_loc15_)
                              {
                                 addr319:
                                 §§push(§§pop() in _loc6_.vars);
                                 if(!(_loc15_ && Boolean(param1)))
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc15_ && XMLLoader))
                                       {
                                          _loc7_ = _loc6_.vars.replaceURLText.split(",");
                                          if(_loc16_)
                                          {
                                             §§push(0);
                                             if(_loc16_)
                                             {
                                                _loc8_ = §§pop();
                                                if(_loc16_ || Boolean(param2))
                                                {
                                                   loop3:
                                                   while(true)
                                                   {
                                                      §§push(_loc8_);
                                                      addr312:
                                                      while(§§pop() < _loc7_.length)
                                                      {
                                                         _loc6_.replaceURLText(_loc7_[_loc8_],_loc7_[_loc8_ + 1],false);
                                                         if(!_loc16_)
                                                         {
                                                            continue loop3;
                                                         }
                                                      }
                                                   }
                                                   addr311:
                                                }
                                             }
                                             while(true)
                                             {
                                                §§push(int(§§pop() + 2));
                                                if(!_loc15_)
                                                {
                                                   while(true)
                                                   {
                                                      _loc8_ = §§pop();
                                                      if(_loc16_ || Boolean(param2))
                                                      {
                                                         §§goto(addr311);
                                                      }
                                                   }
                                                   addr303:
                                                }
                                                §§goto(addr312);
                                             }
                                             addr298:
                                          }
                                          while(true)
                                          {
                                             §§push(_loc8_);
                                             if(_loc16_ || Boolean(param1))
                                             {
                                                §§goto(addr298);
                                             }
                                             §§goto(addr303);
                                          }
                                       }
                                    }
                                    §§push("prependURLs");
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc15_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr319);
                              §§push(§§pop() in _loc6_.vars);
                           }
                           _loc6_.prependURLs(_loc6_.vars.prependURLs,false);
                           §§goto(addr319);
                        }
                        addr108:
                        if(§§pop())
                        {
                           if(!(_loc15_ && Boolean(param3)))
                           {
                              param3.append(_loc6_);
                              if(_loc16_)
                              {
                              }
                              §§goto(addr193);
                           }
                        }
                        §§push(_loc6_.vars.childrenVars == null);
                        if(!_loc15_)
                        {
                           §§push(!§§pop());
                           if(_loc16_ || XMLLoader)
                           {
                              §§push(§§pop());
                           }
                           §§goto(addr162);
                        }
                        §§goto(addr163);
                     }
                     if(§§pop())
                     {
                        if(!(_loc15_ && Boolean(param3)))
                        {
                           §§pop();
                           if(!_loc15_)
                           {
                              §§push(_loc6_.vars.childrenVars.indexOf(":") == -1);
                              if(_loc15_ && Boolean(param2))
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr162);
                  }
               }
               §§pop();
               if(!(_loc15_ && Boolean(param2)))
               {
                  §§push(Boolean(_loc6_.vars.load));
                  if(!_loc15_)
                  {
                     §§goto(addr108);
                  }
                  §§goto(addr162);
               }
            }
            _loc6_.vars.childrenVars = _parseVars(new XML("<childrenVars " + _loc6_.vars.childrenVars.split(",").join("\" ").split(":").join("=\"") + "\" />"));
            §§goto(addr162);
         }
         else
         {
            if(_loc5_ in _types)
            {
               if(_loc16_)
               {
                  _loc9_ = _types[_loc5_];
                  _loc10_ = _parseVars(param1);
                  if(_loc16_ || XMLLoader)
                  {
                     if(typeof param2.vars.childrenVars == "object")
                     {
                        if(!(_loc15_ && Boolean(param3)))
                        {
                           var _loc13_:* = 0;
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              var _loc14_:* = param2.vars.childrenVars;
                              if(_loc16_ || Boolean(param2))
                              {
                              }
                              for(_loc13_ in _loc14_)
                              {
                                 §§push(_loc13_);
                                 if(!(_loc15_ && Boolean(param2)))
                                 {
                                    _loc12_ = §§pop();
                                    §§push(_loc12_);
                                 }
                                 if(!(§§pop() in _loc10_))
                                 {
                                    if(_loc16_ || XMLLoader)
                                    {
                                       _loc10_[_loc12_] = param2.vars.childrenVars[_loc12_];
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
                  _loc11_ = param2.append(new _loc9_(param1.@url,_loc10_));
                  if(!_loc15_)
                  {
                     §§push(param3 == null);
                     if(!_loc15_)
                     {
                        §§push(!§§pop());
                        if(_loc16_)
                        {
                           if(§§pop())
                           {
                              if(_loc16_ || XMLLoader)
                              {
                              }
                           }
                           addr463:
                           if(§§pop())
                           {
                              if(!(_loc15_ && Boolean(param3)))
                              {
                                 addr471:
                                 param3.append(_loc11_);
                              }
                           }
                        }
                     }
                     §§pop();
                     if(!(_loc15_ && Boolean(param2)))
                     {
                        §§goto(addr463);
                        §§push(Boolean(_loc11_.vars.load));
                     }
                     §§goto(addr471);
                  }
               }
            }
            _loc13_ = 0;
            if(!_loc15_)
            {
               for each(_loc4_ in param1.children())
               {
                  if(_loc16_ || Boolean(param1))
                  {
                     parseLoaders(new XML(_loc4_.toXMLString()),param2,param3);
                  }
               }
            }
         }
      }
      
      override protected function _load() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(!this._initted)
            {
               if(!_loc1_)
               {
                  _prepRequest();
                  if(_loc2_)
                  {
                     _loader.load(_request);
                     if(_loc2_)
                     {
                     }
                  }
                  addr63:
                  this._changeQueueListeners(true);
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr72);
            }
            else
            {
               §§push(this._loadingQueue);
               if(_loc2_ || _loc1_)
               {
                  if(§§pop() != null)
                  {
                     if(_loc2_ || _loc1_)
                     {
                        §§goto(addr63);
                     }
                  }
                  §§goto(addr72);
               }
            }
            §§goto(addr70);
         }
         addr70:
         §§pop().load(false);
         addr72:
         this._loadingQueue;
      }
      
      protected function _changeQueueListeners(param1:Boolean) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:* = null;
         if(_loc5_ || _loc3_)
         {
            if(this._loadingQueue != null)
            {
               if(_loc5_)
               {
                  §§push(param1);
                  if(!_loc6_)
                  {
                     addr65:
                     §§push(§§pop());
                     if(!(_loc6_ && param1))
                     {
                        if(§§pop())
                        {
                           if(_loc5_ || param1)
                           {
                           }
                           addr64:
                           §§push(!§§pop());
                        }
                     }
                     if(!§§pop())
                     {
                        §§push(this._loadingQueue);
                        if(_loc5_)
                        {
                           §§push(LoaderEvent.COMPLETE);
                           if(!_loc6_)
                           {
                              addr247:
                              §§pop().removeEventListener(§§pop(),this._completeHandler);
                              if(_loc5_)
                              {
                                 addr252:
                                 §§push(this._loadingQueue);
                                 if(_loc5_ || param1)
                                 {
                                    addr261:
                                    §§push(LoaderEvent.PROGRESS);
                                    if(_loc5_)
                                    {
                                    }
                                    addr279:
                                    §§pop().removeEventListener(§§pop(),this._failHandler);
                                    if(_loc5_)
                                    {
                                       addr284:
                                       var _loc3_:int = 0;
                                       if(!_loc6_)
                                       {
                                          addr288:
                                          var _loc4_:* = _listenerTypes;
                                          if(_loc5_)
                                          {
                                          }
                                          loop0:
                                          while(true)
                                          {
                                             §§push(§§hasnext(_loc4_,_loc3_));
                                             addr368:
                                             while(true)
                                             {
                                                if(!§§pop())
                                                {
                                                   break loop0;
                                                }
                                                §§push(§§nextname(_loc3_,_loc4_));
                                                if(!_loc6_)
                                                {
                                                   _loc2_ = §§pop();
                                                   if(_loc6_)
                                                   {
                                                      continue;
                                                   }
                                                   §§push(_loc2_);
                                                   if(!(_loc6_ && Boolean(_loc3_)))
                                                   {
                                                      §§push("onProgress");
                                                      if(!_loc6_)
                                                      {
                                                         §§push(§§pop() == §§pop());
                                                         if(_loc5_ || Boolean(this))
                                                         {
                                                            addr359:
                                                            §§push(!§§pop());
                                                            if(_loc5_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc5_ || Boolean(_loc3_))
                                                                  {
                                                                  }
                                                                  addr355:
                                                                  §§push(!§§pop());
                                                               }
                                                            }
                                                            §§pop();
                                                            if(!_loc6_)
                                                            {
                                                               §§push(_loc2_);
                                                            }
                                                            this._loadingQueue.removeEventListener(_listenerTypes[_loc2_],this._passThroughEvent);
                                                            continue;
                                                         }
                                                         addr356:
                                                         if(!§§pop())
                                                         {
                                                            continue;
                                                         }
                                                         if(!_loc5_)
                                                         {
                                                            continue;
                                                         }
                                                         §§goto(addr359);
                                                      }
                                                      addr340:
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc5_ || Boolean(this))
                                                      {
                                                         §§goto(addr355);
                                                      }
                                                      §§goto(addr356);
                                                   }
                                                }
                                                §§goto(addr340);
                                                §§push("onInit");
                                                continue loop0;
                                             }
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                           addr265:
                           §§pop().removeEventListener(§§pop(),this._progressHandler);
                           if(!(_loc6_ && Boolean(_loc2_)))
                           {
                              addr275:
                              §§push(this._loadingQueue);
                           }
                           §§goto(addr284);
                        }
                     }
                     §§goto(addr279);
                     §§push(LoaderEvent.FAIL);
                  }
                  §§pop();
                  if(_loc6_)
                  {
                  }
               }
               §§push(this.vars.integrateProgress == false);
               if(_loc5_ || Boolean(this))
               {
                  §§goto(addr64);
               }
               §§goto(addr65);
            }
            §§goto(addr371);
         }
         _loc3_ = 0;
         _loc4_ = _listenerTypes;
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(_loc5_)
            {
               if(!§§pop())
               {
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     if(!_loc6_)
                     {
                        if(_loc5_)
                        {
                           §§push(this._loadingQueue);
                           if(_loc5_)
                           {
                              §§push(LoaderEvent.COMPLETE);
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 §§pop().addEventListener(§§pop(),this._completeHandler,false,-100,true);
                                 if(!_loc6_)
                                 {
                                    §§push(this._loadingQueue);
                                    if(!(_loc6_ && Boolean(_loc3_)))
                                    {
                                       §§push(LoaderEvent.PROGRESS);
                                       if(_loc5_ || param1)
                                       {
                                          §§pop().addEventListener(§§pop(),this._progressHandler,false,-100,true);
                                          if(!(_loc6_ && param1))
                                          {
                                             §§push(this._loadingQueue);
                                             if(_loc6_ && param1)
                                             {
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr252);
                                          }
                                          §§goto(addr65);
                                       }
                                       addr225:
                                       §§pop().addEventListener(§§pop(),this._failHandler,false,-100,true);
                                       if(_loc6_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    §§goto(addr261);
                                 }
                                 §§goto(addr275);
                              }
                              else
                              {
                                 §§goto(addr247);
                              }
                           }
                           §§push(LoaderEvent.FAIL);
                           if(_loc5_ || Boolean(this))
                           {
                              §§goto(addr225);
                           }
                           else
                           {
                              §§goto(addr265);
                           }
                        }
                        addr371:
                        return;
                     }
                  }
                  §§goto(addr288);
               }
               else
               {
                  §§push(§§nextname(_loc3_,_loc4_));
                  if(!_loc6_)
                  {
                     _loc2_ = §§pop();
                     if(!_loc6_)
                     {
                        §§push(_loc2_);
                        if(_loc5_)
                        {
                           §§push("onProgress");
                           if(!_loc6_)
                           {
                              §§push(§§pop() == §§pop());
                              if(!_loc6_)
                              {
                                 §§push(!§§pop());
                                 if(!_loc6_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc6_ && Boolean(this))
                                       {
                                       }
                                    }
                                    addr112:
                                    if(!§§pop())
                                    {
                                       continue;
                                    }
                                    if(!(_loc5_ || Boolean(_loc2_)))
                                    {
                                       continue;
                                    }
                                 }
                                 addr111:
                                 §§goto(addr112);
                                 §§push(!§§pop());
                              }
                              §§pop();
                              if(!_loc5_)
                              {
                                 continue;
                              }
                              §§push(_loc2_);
                           }
                           addr108:
                           §§push(§§pop() == §§pop());
                           if(_loc5_)
                           {
                              §§goto(addr111);
                           }
                           §§goto(addr112);
                        }
                     }
                     this._loadingQueue.addEventListener(_listenerTypes[_loc2_],this._passThroughEvent,false,-100,true);
                     continue;
                  }
                  §§goto(addr108);
                  §§push("onInit");
               }
            }
            break;
         }
         §§goto(addr368);
      }
      
      override protected function _dump(param1:int = 0, param2:int = 0, param3:Boolean = false) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!_loc6_)
         {
            §§push(this._loadingQueue);
            if(_loc5_ || Boolean(param2))
            {
               if(§§pop() != null)
               {
                  §§goto(addr145);
               }
               §§goto(addr98);
               §§push(param1);
            }
            §§pop().cancel();
            if(_loc5_)
            {
               §§goto(addr69);
            }
            §§goto(addr145);
         }
         this._initted = false;
         if(!_loc6_)
         {
            addr145:
            if(!(_loc6_ && Boolean(param1)))
            {
               this._changeQueueListeners(false);
               if(!_loc6_)
               {
                  §§push(param1);
                  if(!(_loc6_ && param3))
                  {
                     §§push(0);
                     if(_loc5_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              §§push(this._loadingQueue);
                              if(_loc5_ || Boolean(param1))
                              {
                              }
                           }
                           addr69:
                        }
                        else
                        {
                           §§push(this._loadingQueue);
                        }
                        §§pop().dispose(Boolean(param1 == 3));
                        if(!(_loc6_ && Boolean(param2)))
                        {
                           this._loadingQueue = null;
                           if(_loc6_)
                           {
                           }
                           §§goto(addr107);
                        }
                     }
                     addr99:
                     if(§§pop() >= §§pop())
                     {
                        if(_loc5_ || Boolean(param2))
                        {
                           addr107:
                           §§push(this._parsed);
                           if(_loc5_)
                           {
                              if(§§pop() != null)
                              {
                                 if(_loc5_ || Boolean(param1))
                                 {
                                    addr120:
                                    §§push(this._parsed);
                                 }
                              }
                           }
                           §§pop().dispose(Boolean(param1 == 3));
                           if(_loc5_)
                           {
                              this._parsed = null;
                              if(_loc5_ || Boolean(param1))
                              {
                              }
                           }
                           var _loc4_:* = _content;
                           §§goto(addr148);
                        }
                        §§goto(addr120);
                     }
                  }
                  addr98:
                  §§goto(addr99);
                  §§push(1);
               }
            }
            _cacheIsDirty = true;
            addr148:
            if(_loc5_)
            {
               super._dump(param1,param2,param3);
               if(!(_loc6_ && Boolean(this)))
               {
                  if(param1 == 0)
                  {
                     if(_loc5_)
                     {
                     }
                  }
               }
               _content = _loc4_;
            }
            return;
         }
         §§goto(addr107);
      }
      
      override protected function _calculateProgress() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            _cachedBytesLoaded = _loader.bytesLoaded;
            if(!(_loc3_ && _loc1_))
            {
               if(_loader.bytesTotal != 0)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _cachedBytesTotal = _loader.bytesTotal;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               §§push(_cachedBytesTotal < _cachedBytesLoaded);
               if(!_loc3_)
               {
                  addr80:
                  if(!§§pop())
                  {
                     if(_loc3_ && _loc1_)
                     {
                     }
                     addr79:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§pop();
               if(!(_loc3_ && _loc2_))
               {
                  §§push(this._initted);
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr79);
                  }
                  §§goto(addr80);
               }
            }
            addr86:
            var _loc1_:uint = uint(this.vars.estimatedBytes);
            if(!(_loc3_ && _loc2_))
            {
               if(this.vars.integrateProgress == false)
               {
                  if(_loc2_)
                  {
                  }
                  addr404:
                  §§push(this._initted);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr448);
               }
               else
               {
                  §§push(this._loadingQueue);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(null);
                     if(_loc2_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc2_)
                        {
                           §§push(!§§pop());
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(§§pop());
                              if(_loc2_ || Boolean(this))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                 }
                                 addr188:
                                 if(§§pop())
                                 {
                                    if(_loc2_)
                                    {
                                       addr340:
                                       addr342:
                                       §§push(this._loadingQueue);
                                       if(_loc3_ && _loc3_)
                                       {
                                          addr339:
                                          §§push(§§pop().status);
                                       }
                                       §§push(§§pop() <= LoaderStatus.COMPLETED);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          addr350:
                                          §§push(§§pop());
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             addr358:
                                             if(§§pop())
                                             {
                                                if(_loc2_ || _loc2_)
                                                {
                                                   §§pop();
                                                   if(!_loc3_)
                                                   {
                                                      addr371:
                                                      §§push(this._loadingQueue.auditedSize);
                                                      if(_loc2_ || Boolean(_loc1_))
                                                      {
                                                      }
                                                      §§push(§§pop());
                                                   }
                                                   §§goto(addr456);
                                                }
                                                addr430:
                                                §§pop();
                                                if(_loc2_ || _loc3_)
                                                {
                                                   addr445:
                                                   addr448:
                                                   if(§§pop())
                                                   {
                                                      if(_loc2_ || Boolean(_loc1_))
                                                      {
                                                         addr456:
                                                         _cachedBytesLoaded = int(_cachedBytesLoaded * 0.99);
                                                         if(_loc2_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr468);
                                                   }
                                                   _cacheIsDirty = false;
                                                   addr468:
                                                   return;
                                                   §§push(_cachedBytesLoaded == _cachedBytesTotal);
                                                }
                                                §§goto(addr468);
                                             }
                                             addr387:
                                             if(§§pop())
                                             {
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   _cachedBytesTotal = uint(this.vars.estimatedBytes);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr468);
                                             }
                                          }
                                          addr422:
                                          if(§§pop())
                                          {
                                             if(_loc2_ || _loc3_)
                                             {
                                                §§goto(addr430);
                                             }
                                          }
                                          §§goto(addr448);
                                       }
                                       addr379:
                                       §§push(!§§pop());
                                       if(_loc2_ || Boolean(_loc1_))
                                       {
                                          §§goto(addr387);
                                       }
                                    }
                                    §§goto(addr404);
                                 }
                                 else
                                 {
                                    §§push(uint(this.vars.estimatedBytes) > _cachedBytesLoaded);
                                    if(_loc2_ || Boolean(this))
                                    {
                                       §§push(§§pop());
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc3_ && _loc2_)
                                             {
                                             }
                                             §§goto(addr430);
                                          }
                                          §§goto(addr387);
                                       }
                                       §§goto(addr422);
                                    }
                                    addr327:
                                    §§pop();
                                    if(_loc2_)
                                    {
                                       addr330:
                                       §§push(this._loadingQueue);
                                       if(!(_loc3_ && Boolean(_loc1_)))
                                       {
                                          §§goto(addr339);
                                       }
                                       §§goto(addr371);
                                    }
                                 }
                                 §§goto(addr404);
                              }
                              addr289:
                              if(!§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§pop();
                                    if(_loc3_ && _loc2_)
                                    {
                                    }
                                    §§goto(addr330);
                                 }
                              }
                              §§goto(addr387);
                           }
                           §§pop();
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(uint(this.vars.estimatedBytes) < _cachedBytesLoaded);
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc3_)
                                       {
                                          §§pop();
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§push(this._loadingQueue);
                                             if(_loc2_)
                                             {
                                                §§push(§§pop().auditedSize);
                                                if(!_loc3_)
                                                {
                                                   §§push(§§pop());
                                                   if(_loc3_)
                                                   {
                                                   }
                                                }
                                             }
                                             §§goto(addr371);
                                          }
                                          §§goto(addr404);
                                       }
                                       §§goto(addr379);
                                    }
                                    §§goto(addr188);
                                 }
                              }
                              §§goto(addr358);
                           }
                        }
                        §§pop();
                        if(_loc2_)
                        {
                           §§push(this._initted);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(!§§pop());
                              if(_loc2_)
                              {
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                    §§goto(addr289);
                                 }
                                 §§goto(addr358);
                              }
                              §§goto(addr350);
                           }
                           §§goto(addr358);
                        }
                        §§goto(addr445);
                     }
                     addr310:
                     §§push(§§pop() == §§pop());
                     if(_loc2_)
                     {
                        §§push(!§§pop());
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(§§pop());
                           if(!_loc3_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_)
                                 {
                                    §§goto(addr327);
                                 }
                                 §§goto(addr358);
                              }
                              §§goto(addr350);
                           }
                           §§goto(addr358);
                        }
                        §§goto(addr379);
                     }
                     §§goto(addr430);
                  }
                  §§push(§§pop().status);
                  if(!_loc3_)
                  {
                     §§push(LoaderStatus.COMPLETED);
                     if(!(_loc3_ && _loc2_))
                     {
                        if(§§pop() <= §§pop())
                        {
                           if(_loc2_)
                           {
                              _cachedBytesLoaded += this._loadingQueue.bytesLoaded;
                              if(_loc2_)
                              {
                                 _cachedBytesTotal += this._loadingQueue.bytesTotal;
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr468);
                              }
                              §§goto(addr404);
                           }
                           §§goto(addr445);
                        }
                        §§goto(addr404);
                     }
                  }
                  else
                  {
                     §§goto(addr340);
                  }
                  §§goto(addr342);
               }
               §§goto(addr430);
            }
            §§push(this._loadingQueue);
            if(_loc2_ || _loc2_)
            {
               §§goto(addr310);
               §§push(null);
            }
            §§goto(addr371);
         }
         _cachedBytesTotal = _cachedBytesLoaded;
         §§goto(addr86);
      }
      
      public function getLoader(param1:String) : *
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._parsed);
            if(_loc3_)
            {
               §§goto(addr42);
            }
            addr36:
            addr42:
            if(§§pop() == null)
            {
               §§push(null);
            }
            return §§pop();
            §§push(§§pop().getLoader(param1));
         }
         §§goto(addr36);
         §§push(this._parsed);
      }
      
      public function getContent(param1:String) : *
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            §§push(param1);
            if(_loc4_)
            {
               §§push(§§pop() == this.name);
               if(!(_loc3_ && _loc2_))
               {
                  if(!§§pop())
                  {
                     if(_loc4_)
                     {
                     }
                  }
                  addr46:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  var _loc2_:LoaderCore = this.getLoader(param1);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr79);
                  }
                  addr79:
                  if(_loc2_ == null)
                  {
                     §§push(null);
                  }
                  return §§pop();
                  §§push(_loc2_.content);
               }
               §§pop();
               if(_loc4_)
               {
                  §§push(param1);
               }
            }
            §§goto(addr46);
            §§push(§§pop() == _url);
         }
         return _content;
      }
      
      public function getChildren(param1:Boolean = false, param2:Boolean = false) : Array
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(this._parsed);
            if(!(_loc4_ && param2))
            {
               §§goto(addr47);
            }
            addr40:
            addr47:
            if(§§pop() == null)
            {
               §§push([]);
            }
            return §§pop();
            §§push(§§pop().getChildren(param1,param2));
         }
         §§goto(addr40);
         §§push(this._parsed);
      }
      
      override protected function _progressHandler(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(!_loc5_)
         {
            if(_dispatchProgress)
            {
               if(!_loc5_)
               {
                  §§push(_cachedBytesLoaded);
                  if(!(_loc5_ && Boolean(this)))
                  {
                     _loc2_ = §§pop();
                     if(_loc4_)
                     {
                        §§push(_cachedBytesTotal);
                        if(!_loc5_)
                        {
                           _loc3_ = §§pop();
                           if(_loc4_)
                           {
                              this._calculateProgress();
                              if(_loc5_)
                              {
                              }
                              addr92:
                              §§push(_loc2_);
                              if(_loc4_ || Boolean(param1))
                              {
                              }
                           }
                           addr135:
                           dispatchEvent(new LoaderEvent(LoaderEvent.PROGRESS,this));
                           if(_loc4_ || Boolean(param1))
                           {
                           }
                        }
                        §§push(§§pop() == _cachedBytesLoaded);
                        if(_loc4_)
                        {
                           addr104:
                           §§push(!§§pop());
                           if(!(_loc5_ && Boolean(this)))
                           {
                              addr113:
                              if(!§§pop())
                              {
                                 if(_loc5_)
                                 {
                                 }
                                 addr131:
                                 §§push(!§§pop());
                              }
                              if(§§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    §§goto(addr135);
                                 }
                              }
                           }
                        }
                        §§pop();
                        if(_loc5_)
                        {
                        }
                        §§goto(addr135);
                     }
                     §§push(_cachedBytesLoaded == _cachedBytesTotal);
                     if(_loc4_)
                     {
                        §§push(!§§pop());
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           §§push(§§pop());
                           if(!(_loc5_ && Boolean(this)))
                           {
                              if(§§pop())
                              {
                                 if(!(_loc5_ && Boolean(this)))
                                 {
                                    §§pop();
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr92);
                                    }
                                    §§goto(addr135);
                                 }
                              }
                           }
                        }
                        §§goto(addr113);
                     }
                     §§goto(addr104);
                  }
                  addr120:
                  §§push(§§pop() == _cachedBytesTotal);
                  if(_loc4_)
                  {
                     §§goto(addr131);
                  }
                  §§goto(addr113);
               }
            }
            else
            {
               _cacheIsDirty = true;
            }
            return;
         }
         §§goto(addr120);
         §§push(_loc3_);
      }
      
      override protected function _passThroughEvent(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1.target != this._loadingQueue)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr31);
         }
         super._passThroughEvent(param1);
         addr31:
      }
      
      override protected function _receiveDataHandler(param1:Event) : void
      {
         var event:Event;
         var loaders:Array;
         var i:int;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc4_ && Boolean(this)))
         {
            §§pop().§§slot[2] = null;
            if(_loc5_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc4_ && _loc3_)
               {
               }
               addr49:
               §§pop().§§slot[1] = param1;
            }
            try
            {
               addr51:
               _content = new XML(_loader.data);
               if(_loc5_)
               {
                  dispatchEvent(new LoaderEvent(RAW_LOAD,this,"",_content));
                  if(_loc5_ || _loc2_)
                  {
                     this._initted = true;
                     if(_loc5_ || Boolean(param1))
                     {
                        §§push(this);
                        §§push(§§findproperty(LoaderMax));
                        §§push("name");
                        §§push(this.name + "_Queue");
                        §§push("maxConnections");
                        if(!(_loc4_ && _loc3_))
                        {
                           addr141:
                           §§pop()._loadingQueue = new §§pop().LoaderMax(null);
                           if(_loc5_ || _loc2_)
                           {
                              this._parsed = new LoaderMax({
                                 "name":this.name + "_ParsedLoaders",
                                 "paused":true
                              });
                              if(!_loc4_)
                              {
                                 parseLoaders(_content as XML,this._parsed,this._loadingQueue);
                                 if(_loc5_ || _loc2_)
                                 {
                                    §§push(this._parsed);
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       if(§§pop().numChildren == 0)
                                       {
                                          if(!_loc4_)
                                          {
                                             §§push(this._parsed);
                                             if(_loc4_)
                                             {
                                                addr257:
                                                §§pop().prependURLs(this.vars.recursivePrependURLs,true);
                                                if(!_loc4_)
                                                {
                                                   addr264:
                                                   §§push(§§newactivation());
                                                   if(!(_loc4_ && Boolean(this)))
                                                   {
                                                      §§push(this._parsed.getChildren(true,true));
                                                      if(_loc5_ || _loc3_)
                                                      {
                                                         §§pop().§§slot[2] = §§pop();
                                                         if(_loc5_)
                                                         {
                                                         }
                                                         addr558:
                                                         addr560:
                                                         §§push(this._loadingQueue == null);
                                                         if(_loc4_)
                                                         {
                                                         }
                                                         addr573:
                                                         §§pop();
                                                         if(_loc5_ || Boolean(param1))
                                                         {
                                                            addr588:
                                                            addr593:
                                                            if(this.vars.integrateProgress == false)
                                                            {
                                                               if(_loc5_ || _loc3_)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr605);
                                                         }
                                                         this._completeHandler(event);
                                                         addr605:
                                                         return;
                                                         addr523:
                                                      }
                                                      addr300:
                                                      §§pop().§§slot[3] = int(§§pop().length);
                                                      if(_loc4_ && _loc3_)
                                                      {
                                                      }
                                                      addr428:
                                                      §§push(this._loadingQueue);
                                                      if(!_loc4_)
                                                      {
                                                         addr469:
                                                         §§push(true);
                                                         if(_loc5_ || Boolean(this))
                                                         {
                                                            §§push(§§pop().getChildren(§§pop(),true));
                                                         }
                                                         §§pop().empty(§§pop());
                                                         if(_loc5_)
                                                         {
                                                            addr472:
                                                            §§push(this._loadingQueue);
                                                            if(_loc5_ || _loc2_)
                                                            {
                                                               §§push(false);
                                                               if(_loc5_ || Boolean(param1))
                                                               {
                                                                  addr489:
                                                                  §§pop().dispose(§§pop());
                                                                  if(_loc5_ || _loc3_)
                                                                  {
                                                                     addr497:
                                                                     this._loadingQueue = null;
                                                                     if(_loc4_ && _loc3_)
                                                                     {
                                                                     }
                                                                     §§goto(addr605);
                                                                  }
                                                               }
                                                               addr555:
                                                               §§pop().load(§§pop());
                                                               if(_loc5_)
                                                               {
                                                               }
                                                               §§goto(addr558);
                                                            }
                                                         }
                                                         §§goto(addr588);
                                                      }
                                                      §§goto(addr560);
                                                   }
                                                   loop0:
                                                   while(true)
                                                   {
                                                      §§push(§§pop().§§slot[2]);
                                                      if(!_loc4_)
                                                      {
                                                         §§push(§§newactivation());
                                                         if(!(_loc4_ && Boolean(param1)))
                                                         {
                                                            §§push(§§pop().§§slot[3]);
                                                            if(_loc5_ || Boolean(this))
                                                            {
                                                               §§push(§§pop()[§§pop()] is XMLLoader);
                                                               if(_loc5_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§push(§§newactivation());
                                                                        if(!_loc4_)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              §§push(§§pop().§§slot[2]);
                                                                              if(_loc5_)
                                                                              {
                                                                                 §§push(§§newactivation());
                                                                              }
                                                                              break;
                                                                           }
                                                                           addr346:
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           §§push(§§pop().§§slot[3]);
                                                                           if(!(_loc4_ && _loc3_))
                                                                           {
                                                                              §§push(§§pop() - 1);
                                                                              if(_loc5_)
                                                                              {
                                                                              }
                                                                              addr395:
                                                                              if(§§pop() <= -1)
                                                                              {
                                                                                 if(_loc5_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr497);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(§§newactivation());
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    continue loop0;
                                                                                 }
                                                                                 §§goto(addr346);
                                                                              }
                                                                           }
                                                                           §§push(§§pop());
                                                                           if(!(_loc4_ && Boolean(this)))
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(_loc5_ || Boolean(param1))
                                                                              {
                                                                                 i = §§pop();
                                                                                 §§goto(addr395);
                                                                              }
                                                                           }
                                                                           §§goto(addr395);
                                                                        }
                                                                        §§goto(addr523);
                                                                        addr365:
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  addr411:
                                                                  if(§§pop())
                                                                  {
                                                                     if(!_loc4_)
                                                                     {
                                                                        addr416:
                                                                        this._parsed.prependURLs(this.vars.prependURLs,true);
                                                                        if(_loc5_ || _loc2_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr428);
                                                            }
                                                            while(true)
                                                            {
                                                               §§pop()[§§pop()].vars.recursivePrependURLs = this.vars.recursivePrependURLs;
                                                               if(_loc5_ || _loc3_)
                                                               {
                                                               }
                                                               §§goto(addr558);
                                                            }
                                                            addr351:
                                                         }
                                                         while(true)
                                                         {
                                                            §§goto(addr351);
                                                         }
                                                      }
                                                   }
                                                   addr315:
                                                }
                                                §§push(§§newactivation());
                                                if(!_loc4_)
                                                {
                                                   §§goto(addr300);
                                                   §§push(loaders);
                                                }
                                                §§goto(addr315);
                                             }
                                             if(§§pop().length == 0)
                                             {
                                                if(_loc5_ || Boolean(param1))
                                                {
                                                   §§push(this._loadingQueue);
                                                   if(_loc5_ || Boolean(this))
                                                   {
                                                      §§push(false);
                                                      if(!(_loc4_ && _loc2_))
                                                      {
                                                         §§goto(addr469);
                                                      }
                                                      §§goto(addr489);
                                                   }
                                                   addr554:
                                                   §§goto(addr555);
                                                   §§push(false);
                                                }
                                                §§goto(addr558);
                                             }
                                             else
                                             {
                                                _cacheIsDirty = true;
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   addr534:
                                                   this._changeQueueListeners(true);
                                                   if(!_loc4_)
                                                   {
                                                      addr539:
                                                      dispatchEvent(new LoaderEvent(LoaderEvent.INIT,this,"",_content));
                                                      if(_loc5_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                             §§goto(addr588);
                                          }
                                          dispatchEvent(new LoaderEvent(LoaderEvent.INIT,this,"",_content));
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§goto(addr558);
                                          }
                                          else
                                          {
                                             §§goto(addr539);
                                          }
                                       }
                                       else
                                       {
                                          §§push("recursivePrependURLs");
                                          if(_loc5_ || Boolean(this))
                                          {
                                             §§push(§§pop() in this.vars);
                                             if(!_loc4_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc4_)
                                                   {
                                                   }
                                                   §§goto(addr264);
                                                }
                                                else
                                                {
                                                   §§push("prependURLs");
                                                }
                                             }
                                             §§goto(addr411);
                                          }
                                          §§push(§§pop() in this.vars);
                                          if(_loc5_ || Boolean(this))
                                          {
                                             §§goto(addr411);
                                          }
                                       }
                                       if(!§§pop())
                                       {
                                          if(_loc5_ || Boolean(param1))
                                          {
                                             §§goto(addr573);
                                          }
                                       }
                                       §§goto(addr593);
                                    }
                                    §§pop().dispose(false);
                                    if(_loc4_ && _loc2_)
                                    {
                                    }
                                    §§goto(addr472);
                                 }
                                 §§push(this._loadingQueue);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr554);
                                 }
                                 §§goto(addr558);
                              }
                           }
                           this._parsed = null;
                           if(!_loc4_)
                           {
                              §§goto(addr300);
                           }
                           §§goto(addr534);
                        }
                        §§goto(addr141);
                        §§push(2);
                     }
                  }
                  §§push(this._parsed);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr257);
                  }
                  §§goto(addr416);
               }
            }
            catch(error:Error)
            {
               if(!_loc4_)
               {
                  _content = _loader.data;
               }
               _failHandler(new LoaderEvent(LoaderEvent.ERROR,this,error.message));
               return;
            }
            while(true)
            {
               §§goto(addr365);
            }
         }
         §§pop().§§slot[3] = 0;
         if(_loc5_)
         {
            §§goto(addr49);
            §§push(§§newactivation());
         }
         §§goto(addr51);
      }
      
      override protected function _failHandler(param1:Event, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(param1.target == this._loadingQueue)
            {
               if(_loc3_)
               {
                  _status = LoaderStatus.FAILED;
                  if(_loc3_)
                  {
                     _time = getTimer() - _time;
                     if(!_loc4_)
                     {
                        dispatchEvent(new LoaderEvent(LoaderEvent.CANCEL,this));
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            else
            {
               super._failHandler(param1,param2);
            }
            §§goto(addr87);
         }
         dispatchEvent(new LoaderEvent(LoaderEvent.FAIL,this,this.toString() + " > " + (param1 as Object).text));
         if(_loc4_ && Boolean(param1))
         {
         }
         addr87:
      }
      
      override protected function _completeHandler(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._calculateProgress();
            if(!(_loc3_ && _loc2_))
            {
               if(this.progress == 1)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr67);
            }
            §§goto(addr64);
         }
         this._changeQueueListeners(false);
         if(!(_loc3_ && Boolean(this)))
         {
            addr64:
            super._completeHandler(param1);
            §§goto(addr67);
         }
         addr67:
      }
      
      override public function get progress() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this.bytesTotal != 0)
            {
               §§goto(addr102);
            }
            else
            {
               §§push(_status == LoaderStatus.COMPLETED);
               if(_loc1_ || Boolean(this))
               {
                  if(!§§pop())
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§pop();
                        if(_loc1_)
                        {
                           §§goto(addr70);
                        }
                        §§goto(addr88);
                     }
                  }
               }
            }
            if(§§pop())
            {
               addr88:
               §§push(1);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               else
               {
                  addr101:
                  §§push(§§pop());
               }
               §§goto(addr102);
            }
            else
            {
               §§push(0);
            }
            §§goto(addr101);
         }
         §§push(_cachedBytesLoaded / _cachedBytesTotal);
         if(!(_loc2_ && _loc2_))
         {
            §§push(§§pop());
            if(_loc2_)
            {
            }
         }
         addr102:
         if(!_loc1_)
         {
            addr70:
            §§push(this._initted);
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop());
            }
         }
         return §§pop();
      }
   }
}

