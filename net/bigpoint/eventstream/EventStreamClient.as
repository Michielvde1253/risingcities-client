package net.bigpoint.eventstream
{
   import com.adobe.serialization.json.JSON;
   import com.adobe.utils.StringUtil;
   import flash.display.Stage;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import net.bigpoint.eventstream.vo.ESCRequestVo;
   
   public class EventStreamClient
   {
      public static var VERSION:Number = 91;
      
      private static var _instance:EventStreamClient = null;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         VERSION = 91;
         if(!_loc2_)
         {
            _instance = null;
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
      }
      
      private static var _allowInstantiation:Boolean = false;
      
      addr28:
      
      public const FLUSH_INTERVAL:uint = 10;
      
      public var debug:Boolean = false;
      
      private var _byteArray:ByteArray;
      
      private var _logFunction:Function;
      
      private var _startTime:Number = 0;
      
      private var _queue:Array;
      
      public var _context:Object = null;
      
      private var _stage:Stage = null;
      
      private var _frameCounter:Number = 0;
      
      private var _frameTime:Number = 0;
      
      private var _fpsMin:Number = Infinity;
      
      private var _fpsSum:Number = 0;
      
      private var _fpsCount:Number = 0;
      
      private var _totalMemMax:Number = 0;
      
      private var _totalMemSum:Number = 0;
      
      private var _totalMemCount:Number = 0;
      
      private var _usedMemDelta:Number = 0;
      
      private var _usedMemLast:Number = -1;
      
      private var _usedMemDeltaTime:Number = 0;
      
      private var _urlRequest:URLRequest;
      
      private var _loader:URLLoader;
      
      private var _attempt:Number = 0;
      
      private var _contentType:String = "application/x-compressed-json";
      
      private var _autoEnterFrame:Boolean;
      
      private var _lastFlush:int;
      
      private var _statisticsTime:Number = 0;
      
      public function EventStreamClient(param1:String, param2:Stage, param3:Boolean = true, param4:Function = null)
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!(_loc5_ && Boolean(param1)))
         {
            this._queue = [];
            if(_loc6_)
            {
               this._urlRequest = new URLRequest();
               if(!(_loc5_ && param3))
               {
                  super();
                  if(!_loc5_)
                  {
                     if(_instance != null)
                     {
                        throw new Error("EventStreamClient() error: Respect the singleton!");
                     }
                     if(_loc6_ || Boolean(param1))
                     {
                        _instance = this;
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           this._autoEnterFrame = param3;
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              this.setClientContext(param1);
                              if(!_loc5_)
                              {
                                 this.setStage(param2);
                                 if(_loc6_)
                                 {
                                    this.setLogger(param4);
                                    if(_loc6_)
                                    {
                                       this._byteArray = new ByteArray();
                                       if(_loc5_ && Boolean(this))
                                       {
                                       }
                                       addr115:
                                       this._urlRequest.method = URLRequestMethod.POST;
                                       if(_loc5_ && Boolean(this))
                                       {
                                       }
                                       addr151:
                                       this._lastFlush = getTimer();
                                       if(_loc6_)
                                       {
                                          addr157:
                                       }
                                    }
                                    this._urlRequest.contentType = "application/x-compressed-json";
                                    if(_loc6_ || Boolean(param2))
                                    {
                                    }
                                    §§goto(addr151);
                                 }
                              }
                           }
                        }
                     }
                     this._startTime = getTimer();
                     if(_loc6_)
                     {
                        §§goto(addr151);
                     }
                     §§goto(addr157);
                  }
               }
            }
            this._urlRequest = new URLRequest();
            if(_loc6_ || Boolean(this))
            {
               §§goto(addr115);
            }
            §§goto(addr157);
         }
      }
      
      public static function track(param1:String, param2:Object = null) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            _instance.doTrack(param1,param2);
         }
      }
      
      public function enterFrame() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:Number = getTimer();
         if(_loc7_)
         {
            §§push(_loc1_);
            if(_loc7_ || Boolean(_loc1_))
            {
               §§push(§§pop() - this._lastFlush);
               if(!_loc6_)
               {
                  §§push(this.FLUSH_INTERVAL * 1000);
                  if(_loc7_ || Boolean(this))
                  {
                     if(§§pop() > §§pop())
                     {
                        if(!_loc6_)
                        {
                           this._lastFlush = _loc1_;
                           if(!(_loc6_ && _loc3_))
                           {
                              this.flush();
                              if(_loc7_)
                              {
                              }
                              addr124:
                              var _loc4_:* = this;
                              §§push(_loc4_._fpsCount);
                              if(!_loc6_)
                              {
                                 §§push(§§pop() + 1);
                              }
                              var _loc5_:* = §§pop();
                              if(!(_loc6_ && Boolean(_loc1_)))
                              {
                                 _loc4_._fpsCount = _loc5_;
                              }
                              if(!_loc6_)
                              {
                                 addr146:
                                 this._frameCounter = 0;
                                 if(!(_loc6_ && Boolean(_loc1_)))
                                 {
                                    addr156:
                                    _loc4_ = this;
                                    §§push(_loc4_._frameCounter);
                                    if(!_loc6_)
                                    {
                                       §§push(§§pop() + 1);
                                    }
                                    _loc5_ = §§pop();
                                    if(_loc7_ || _loc2_)
                                    {
                                       _loc4_._frameCounter = _loc5_;
                                    }
                                 }
                              }
                           }
                           addr98:
                           this._fpsMin = Math.min(this._fpsMin,this._frameCounter);
                           if(_loc6_)
                           {
                           }
                           §§goto(addr124);
                        }
                        §§push(System.totalMemory);
                     }
                     §§push(_loc1_);
                     if(_loc7_)
                     {
                     }
                  }
                  addr75:
                  if(§§pop() > §§pop())
                  {
                     if(!_loc6_)
                     {
                        §§push(this);
                        §§push(this._frameTime);
                        if(!(_loc6_ && Boolean(this)))
                        {
                           §§push(§§pop() + 1000);
                        }
                        §§pop()._frameTime = §§pop();
                        if(_loc7_ || Boolean(this))
                        {
                           §§goto(addr98);
                        }
                        §§goto(addr146);
                     }
                  }
                  §§goto(addr156);
               }
               §§push(this._frameTime);
               if(_loc7_ || _loc3_)
               {
                  §§push(§§pop() + 1000);
               }
               §§goto(addr75);
            }
            var _loc2_:* = §§pop();
            if(_loc7_ || Boolean(_loc1_))
            {
               this._totalMemMax = Math.max(this._totalMemMax,_loc2_);
               if(_loc6_)
               {
               }
               addr226:
               §§push(_loc2_);
               if(!_loc6_)
               {
                  §§push(§§pop() - System.freeMemory);
                  if(_loc7_ || Boolean(_loc1_))
                  {
                  }
                  addr247:
                  var _loc3_:* = §§pop();
                  if(!(_loc6_ && _loc2_))
                  {
                     §§push(this._usedMemLast);
                     if(_loc7_)
                     {
                        §§push(-1);
                        if(!_loc6_)
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc7_)
                              {
                              }
                           }
                           addr275:
                           this._usedMemDelta += Math.abs(this._usedMemLast - _loc3_);
                           if(!_loc6_)
                           {
                              this._usedMemLast = _loc3_;
                              if(!_loc6_)
                              {
                                 §§push(_loc1_);
                                 if(_loc7_)
                                 {
                                 }
                                 §§goto(addr430);
                              }
                              addr417:
                              this._usedMemDeltaTime = _loc1_;
                              if(_loc7_ || _loc3_)
                              {
                                 addr427:
                                 §§push(_loc1_);
                                 if(!_loc6_)
                                 {
                                    §§goto(addr430);
                                 }
                                 §§goto(addr440);
                              }
                              §§goto(addr470);
                           }
                           addr387:
                           this._totalMemMax = 0;
                           if(_loc7_ || Boolean(_loc1_))
                           {
                              addr397:
                              this._totalMemSum = 0;
                              if(!(_loc6_ && _loc3_))
                              {
                                 this._totalMemCount = 0;
                                 if(!_loc6_)
                                 {
                                    addr412:
                                    this._usedMemDelta = 0;
                                    if(_loc6_)
                                    {
                                    }
                                    §§goto(addr427);
                                 }
                                 addr430:
                                 §§goto(addr443);
                              }
                           }
                           §§goto(addr417);
                        }
                        addr443:
                        §§push(this._startTime);
                        if(_loc7_ || _loc3_)
                        {
                           addr440:
                           §§push(§§pop() - §§pop());
                           §§push(60);
                        }
                        if(§§pop() < §§pop())
                        {
                           if(!_loc6_)
                           {
                              addr446:
                              §§push(this);
                              §§push(this._statisticsTime);
                              if(_loc7_)
                              {
                                 §§push(§§pop() + 5 * 1000);
                              }
                              §§pop()._statisticsTime = §§pop();
                              if(_loc7_ || Boolean(_loc1_))
                              {
                                 addr470:
                              }
                           }
                        }
                        else
                        {
                           §§push(this);
                           §§push(this._statisticsTime);
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§push(§§pop() + 30 * 1000);
                           }
                           §§pop()._statisticsTime = §§pop();
                        }
                        return;
                        §§push(§§pop() * 1000);
                     }
                     §§push(this._statisticsTime);
                     if(!(_loc6_ && Boolean(this)))
                     {
                        if(§§pop() > §§pop())
                        {
                           if(_loc7_ || _loc2_)
                           {
                              this.doTrack("flash.metrics",{
                                 "fpsMin":this._fpsMin,
                                 "fpsAvg":Math.round(this._fpsSum / this._fpsCount),
                                 "totalMemMax":this._totalMemMax,
                                 "totalMemAvg":Math.round(this._totalMemSum / this._totalMemCount),
                                 "usedMemDelta":Math.round(this._usedMemDelta / ((_loc1_ - this._usedMemDeltaTime) / 1000)),
                                 "playTime":Math.round((_loc1_ - this._startTime) / 1000)
                              });
                              if(_loc7_ || Boolean(_loc1_))
                              {
                                 this._fpsMin = Infinity;
                                 if(_loc7_)
                                 {
                                    this._fpsSum = 0;
                                    if(_loc7_ || _loc2_)
                                    {
                                       this._fpsCount = 0;
                                       if(_loc7_)
                                       {
                                          §§goto(addr387);
                                       }
                                       §§goto(addr412);
                                    }
                                    §§goto(addr397);
                                 }
                                 §§goto(addr417);
                              }
                              §§goto(addr446);
                           }
                           §§goto(addr427);
                        }
                     }
                     §§goto(addr430);
                  }
                  this._usedMemLast = _loc3_;
                  if(_loc7_ || _loc2_)
                  {
                     §§goto(addr275);
                  }
                  §§goto(addr430);
               }
               §§goto(addr247);
               §§push(§§pop());
            }
            §§push(this);
            §§push(this._totalMemSum);
            if(_loc7_)
            {
               §§push(§§pop() + _loc2_);
            }
            §§pop()._totalMemSum = §§pop();
            if(_loc7_)
            {
               _loc4_ = this;
               §§push(_loc4_._totalMemCount);
               if(_loc7_)
               {
                  §§push(§§pop() + 1);
               }
               _loc5_ = §§pop();
               if(_loc7_ || _loc3_)
               {
                  _loc4_._totalMemCount = _loc5_;
               }
            }
            §§goto(addr226);
         }
         §§push(this);
         §§push(this._fpsSum);
         if(_loc7_)
         {
            §§push(§§pop() + this._frameCounter);
         }
         §§pop()._fpsSum = §§pop();
         if(!(_loc6_ && Boolean(this)))
         {
            §§goto(addr124);
         }
         §§goto(addr156);
      }
      
      private function doTrack(param1:String, param2:Object = null) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param1))
         {
            §§goto(addr28);
         }
         addr28:
         var _loc3_:Object = param2;
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            _loc3_["event"] = param1;
            if(!(_loc4_ && Boolean(this)))
            {
               _loc3_["time"] = new Date().getTime();
               if(_loc5_)
               {
                  §§push("generator" in _loc3_);
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           _loc3_["generator"] = "as:" + VERSION + " " + _loc3_["generator"];
                           if(_loc4_ && Boolean(param2))
                           {
                           }
                           addr114:
                           §§push(this);
                           §§push("EventStreamClient: ");
                           if(_loc5_ || Boolean(param1))
                           {
                              §§push(§§pop() + com.adobe.serialization.json.JSON.encode(_loc3_));
                           }
                           §§pop().log(§§pop());
                           if(_loc5_ || Boolean(_loc3_))
                           {
                           }
                        }
                     }
                     else
                     {
                        _loc3_["generator"] = "as:" + VERSION;
                        if(_loc5_ || Boolean(this))
                        {
                           addr104:
                           §§push(this.debug);
                        }
                     }
                     addr142:
                     this._queue.push(_loc3_);
                  }
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(param2))
                     {
                        §§goto(addr114);
                     }
                  }
                  §§goto(addr142);
               }
               §§goto(addr104);
            }
         }
         {};
      }
      
      private function flush() : void
      {
         var request:ESCRequestVo;
         var url:String;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
               }
               try
               {
                  addr36:
                  if(this._loader != null)
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        return;
                     }
                  }
                  §§push(this._queue);
                  if(_loc3_)
                  {
                     if(§§pop().length == 0)
                     {
                        if(!(_loc4_ && _loc2_))
                        {
                           return;
                        }
                        addr221:
                        this._urlRequest.data = this._byteArray;
                        if(!_loc4_)
                        {
                           addr228:
                           this._urlRequest.url = url;
                           if(_loc3_)
                           {
                              this._loader = new URLLoader();
                              if(!(_loc4_ && _loc1_))
                              {
                                 addr246:
                                 this._loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.handleSecurityError,false,0,true);
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           this._loader.addEventListener(IOErrorEvent.IO_ERROR,this.handleIOError,false,0,true);
                           if(_loc4_ && _loc1_)
                           {
                           }
                        }
                        addr304:
                        §§push(this._queue);
                     }
                     else if(this._context == null)
                     {
                        if(_loc3_)
                        {
                           §§push(this._queue);
                           if(!_loc4_)
                           {
                              if(§§pop().length > 1000)
                              {
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(this._queue);
                                    if(!_loc4_)
                                    {
                                       §§push(0);
                                       if(!_loc4_)
                                       {
                                          §§pop().length = §§pop();
                                          if(!_loc3_)
                                          {
                                             §§goto(addr228);
                                          }
                                       }
                                       addr314:
                                       §§pop().length = §§pop();
                                       addr315:
                                    }
                                 }
                              }
                              return;
                           }
                        }
                        §§goto(addr304);
                     }
                     else
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[1] = new ESCRequestVo(new Date().getTime(),this._context,this._queue);
                           if(!(_loc4_ && _loc2_))
                           {
                              §§push(§§newactivation());
                           }
                        }
                        §§push("https://eventstream-829-weblog-0");
                        if(!_loc4_)
                        {
                           §§push(this._startTime);
                           if(_loc3_ || _loc1_)
                           {
                              §§push(8);
                              if(!_loc4_)
                              {
                                 §§push(§§pop() % §§pop());
                                 if(_loc4_ && _loc1_)
                                 {
                                 }
                                 addr164:
                                 §§push(§§pop() + §§pop().toString());
                                 if(_loc4_)
                                 {
                                 }
                                 addr170:
                                 §§pop().§§slot[2] = §§pop();
                                 if(!(_loc4_ && _loc1_))
                                 {
                                    this._byteArray.clear();
                                    if(!_loc4_)
                                    {
                                       this._byteArray.writeUTFBytes(com.adobe.serialization.json.JSON.encode(request));
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    this._byteArray.compress();
                                    if(!(_loc4_ && _loc1_))
                                    {
                                       this._urlRequest.method = URLRequestMethod.POST;
                                       if(_loc3_ || _loc2_)
                                       {
                                       }
                                       §§goto(addr221);
                                    }
                                    §§goto(addr246);
                                 }
                                 this._urlRequest.contentType = this._contentType;
                                 if(!_loc4_)
                                 {
                                    §§goto(addr221);
                                 }
                              }
                              addr156:
                              §§goto(addr164);
                              §§push(§§pop() + §§pop());
                           }
                           §§goto(addr156);
                           §§push(1);
                        }
                        §§goto(addr170);
                        §§push(§§pop() + ".bigpoint.net/json.php");
                     }
                     this._loader.addEventListener(Event.COMPLETE,this.handleComplete,false,0,true);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        this._loader.load(this._urlRequest);
                        if(_loc3_ || _loc1_)
                        {
                           §§goto(addr221);
                        }
                     }
                     §§goto(addr315);
                  }
                  §§goto(addr314);
               }
               catch(error:Error)
               {
                  log("EventStreamClient.flushEvents: " + error);
               }
               return;
            }
            addr34:
            §§pop().§§slot[2] = §§pop();
            §§goto(addr36);
         }
         §§goto(addr34);
         §§push(null);
      }
      
      private function handleComplete(param1:Event) : void
      {
         var event:Event;
         var response:Object;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc5_)
         {
            §§pop().§§slot[2] = null;
            if(_loc4_ || _loc3_)
            {
               §§push(§§newactivation());
            }
            try
            {
               addr33:
               §§push(§§newactivation());
               if(_loc4_)
               {
                  §§pop().§§slot[2] = com.adobe.serialization.json.JSON.decode(this._loader.data);
                  addr63:
                  if(!_loc5_)
                  {
                     §§push(§§newactivation());
                  }
                  §§push(this);
                  §§push("EventStreamClient.flushEvents.NOSUCCESS: ");
                  if(!(_loc5_ && _loc2_))
                  {
                     §§push(§§pop() + response.message);
                  }
                  §§pop().log(§§pop());
                  if(!(_loc5_ && _loc2_))
                  {
                     addr111:
                     this.removeListeners();
                     addr91:
                  }
               }
               if(!§§pop().§§slot[2].success)
               {
                  if(!(_loc5_ && _loc2_))
                  {
                     §§goto(addr63);
                  }
               }
               §§goto(addr91);
            }
            catch(error:Error)
            {
               log("EventStreamClient.flushEvents.COMPLETE: " + error);
               §§goto(addr111);
            }
            return;
         }
         §§pop().§§slot[1] = param1;
         §§goto(addr33);
      }
      
      private function handleSecurityError(param1:SecurityErrorEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            §§push(this);
            §§push("EventStreamClient.flushEvents.SECURITY_ERROR: ");
            if(!_loc3_)
            {
               §§push(§§pop() + param1);
            }
            §§pop().log(§§pop());
            if(_loc2_ || Boolean(this))
            {
               this.removeListeners();
            }
         }
      }
      
      private function handleIOError(param1:IOErrorEvent) : void
      {
         var event:IOErrorEvent;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         event = param1;
         if(_loc6_ || _loc2_)
         {
            §§push(this);
            §§push("EventStreamClient.flushEvents.IO_ERROR: ");
            if(_loc6_)
            {
               §§push(§§pop() + event);
            }
            §§pop().log(§§pop());
            if(_loc6_ || Boolean(param1))
            {
               if(this._attempt == 0)
               {
                  if(_loc5_)
                  {
                  }
                  addr105:
                  setTimeout(function():void
                  {
                     _loader.load(_urlRequest);
                  },1000);
                  if(_loc6_)
                  {
                  }
                  §§goto(addr113);
               }
            }
            §§goto(addr111);
         }
         this.log("EventStreamClient.flushEvents.IO_ERROR: retrying");
         if(!(_loc5_ && Boolean(this)))
         {
            var _loc3_:* = this;
            §§push(_loc3_._attempt);
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(_loc6_ || Boolean(param1))
            {
               _loc3_._attempt = _loc4_;
            }
            if(!(_loc5_ && _loc2_))
            {
               §§goto(addr105);
            }
            addr111:
            this.removeListeners();
            addr113:
            return;
         }
         §§goto(addr105);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._loader != null)
            {
               if(_loc1_)
               {
               }
               addr69:
               this._loader.addEventListener(Event.COMPLETE,this.handleComplete,false,0,true);
               if(!(_loc2_ && _loc1_))
               {
                  this._loader = null;
               }
            }
            §§goto(addr89);
         }
         this._loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.handleSecurityError,false,0,true);
         if(_loc1_ || _loc2_)
         {
            this._loader.addEventListener(IOErrorEvent.IO_ERROR,this.handleIOError,false,0,true);
            if(_loc1_ || Boolean(this))
            {
            }
            addr89:
            return;
         }
         §§goto(addr69);
      }
      
      private function log(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(this._logFunction != null)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr42);
         }
         this._logFunction(param1);
         addr42:
      }
      
      private function handleCaughtError(param1:Event) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:Error = null;
         var _loc4_:ErrorEvent = null;
         var _loc2_:Object = param1["error"];
         if(_loc5_ || Boolean(_loc3_))
         {
            §§push(_loc2_ is Error);
            if(_loc5_)
            {
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     addr83:
                     _loc4_ = _loc2_ as ErrorEvent;
                     if(_loc5_ || Boolean(param1))
                     {
                        this.doTrack("flash.error",{
                           "id":_loc4_.errorID,
                           "message":_loc4_.toString()
                        });
                     }
                  }
               }
               else
               {
                  §§push(_loc2_ is ErrorEvent);
               }
               §§goto(addr105);
            }
            if(§§pop())
            {
               §§goto(addr83);
            }
            §§goto(addr105);
         }
         _loc3_ = _loc2_ as Error;
         if(_loc5_ || Boolean(_loc3_))
         {
            this.doTrack("flash.error",{
               "id":_loc3_.name,
               "message":_loc3_.toString(),
               "x-stacktrace":_loc3_.getStackTrace()
            });
         }
         addr105:
      }
      
      private function setLogger(param1:Function) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._logFunction = param1;
         }
      }
      
      private function setClientContext(param1:String) : void
      {
         var contextStr:String;
         var rest:uint;
         var i:int;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(§§newactivation());
         if(_loc4_ || Boolean(param1))
         {
            §§push(0);
            if(_loc4_)
            {
               §§pop().§§slot[2] = §§pop();
               if(_loc4_ || _loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(0);
                  }
               }
               try
               {
                  addr52:
                  §§push(§§newactivation());
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§push(StringUtil.replace(contextStr,"-","+"));
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(§§pop());
                        if(!(_loc5_ && _loc2_))
                        {
                           §§pop().§§slot[1] = §§pop();
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§push(§§newactivation());
                              if(!_loc5_)
                              {
                                 §§push(StringUtil.replace(contextStr,"_","/"));
                                 if(_loc4_ || _loc2_)
                                 {
                                    §§push(§§pop());
                                    if(!(_loc5_ && _loc2_))
                                    {
                                       §§pop().§§slot[1] = §§pop();
                                       if(!(_loc5_ && _loc2_))
                                       {
                                          §§push(§§newactivation());
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§push(§§newactivation());
                                             if(!(_loc5_ && Boolean(this)))
                                             {
                                                §§push(§§pop().§§slot[1]);
                                                if(_loc4_)
                                                {
                                                }
                                                loop0:
                                                while(true)
                                                {
                                                   §§pop().§§slot[1] = §§pop() + "=";
                                                   if(_loc4_)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(§§newactivation());
                                                         if(_loc5_)
                                                         {
                                                         }
                                                         break loop0;
                                                      }
                                                      addr193:
                                                   }
                                                   addr217:
                                                   while(true)
                                                   {
                                                      §§push(§§newactivation());
                                                      if(!_loc5_)
                                                      {
                                                         loop1:
                                                         while(true)
                                                         {
                                                            §§push(§§pop().§§slot[3]);
                                                            addr221:
                                                            while(true)
                                                            {
                                                               if(§§pop() >= 4 - rest)
                                                               {
                                                                  addr249:
                                                                  if(!_loc5_)
                                                                  {
                                                                     addr228:
                                                                     §§push(§§newactivation());
                                                                     break loop0;
                                                                  }
                                                                  this._context = com.adobe.serialization.json.JSON.decode(contextStr);
                                                               }
                                                               else
                                                               {
                                                                  §§push(§§newactivation());
                                                                  if(_loc5_)
                                                                  {
                                                                     continue;
                                                                  }
                                                                  while(true)
                                                                  {
                                                                     §§push(§§newactivation());
                                                                  }
                                                               }
                                                               continue loop1;
                                                            }
                                                         }
                                                      }
                                                      break loop0;
                                                   }
                                                }
                                                §§push(Base64.decode(contextStr));
                                                if(_loc5_ && Boolean(this))
                                                {
                                                }
                                                addr188:
                                             }
                                             while(true)
                                             {
                                                §§push(§§pop().§§slot[1]);
                                                if(!_loc5_)
                                                {
                                                   §§goto(addr188);
                                                }
                                             }
                                          }
                                       }
                                    }
                                 }
                                 addr241:
                                 §§pop().§§slot[1] = §§pop();
                                 if(!(_loc5_ && _loc3_))
                                 {
                                    §§goto(addr249);
                                 }
                              }
                           }
                        }
                        §§pop().§§slot[2] = uint(§§pop().length % 4);
                        if(_loc4_ || _loc3_)
                        {
                           §§push(§§newactivation());
                           if(!_loc5_)
                           {
                              if(§§pop().§§slot[2] > 0)
                              {
                                 if(!_loc5_)
                                 {
                                    §§push(§§newactivation());
                                    if(!_loc5_)
                                    {
                                       §§pop().§§slot[3] = 0;
                                       if(_loc5_ && _loc2_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr193);
                              }
                              §§goto(addr228);
                           }
                           §§goto(addr184);
                        }
                        §§goto(addr217);
                     }
                     §§goto(addr241);
                     §§push(§§pop());
                  }
                  while(true)
                  {
                     §§push(§§pop().§§slot[3]);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(§§pop() + 1);
                        if(_loc5_ && _loc2_)
                        {
                        }
                        §§goto(addr221);
                     }
                     i = §§pop();
                     if(!_loc5_)
                     {
                        §§goto(addr217);
                     }
                     break;
                  }
                  §§goto(addr228);
               }
               catch(error:Error)
               {
                  log("EventStreamClient.setClientContext: " + error);
               }
               return;
            }
            §§pop().§§slot[3] = §§pop();
            if(!_loc5_)
            {
               §§push(§§newactivation());
            }
            §§goto(addr52);
         }
         §§pop().§§slot[1] = param1;
         §§goto(addr52);
      }
      
      private function setStage(param1:Stage) : void
      {
         var stageRef:Stage;
         var caps:Object;
         var time:Number;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc5_)
         {
            §§pop().§§slot[2] = null;
            if(_loc4_)
            {
               §§push(§§newactivation());
               if(_loc5_ && _loc3_)
               {
               }
               §§goto(addr38);
            }
            addr37:
            addr38:
            §§pop().§§slot[1] = param1;
            if(!_loc5_)
            {
               this._stage = stageRef;
            }
            try
            {
               addr46:
               if(this._stage.loaderInfo.hasOwnProperty("uncaughtErrorEvents"))
               {
                  if(!(_loc5_ && _loc2_))
                  {
                     IEventDispatcher(this._stage.loaderInfo["uncaughtErrorEvents"]).addEventListener("uncaughtError",this.handleCaughtError,false,0,true);
                     if(_loc5_)
                     {
                     }
                     addr303:
                     this._frameTime = time;
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(this);
                        §§push(time);
                        if(_loc4_ || _loc3_)
                        {
                           §§push(§§pop() + 5 * 1000);
                        }
                        §§pop()._statisticsTime = §§pop();
                        if(_loc4_)
                        {
                           this._usedMemDeltaTime = time;
                           if(!(_loc5_ && Boolean(this)))
                           {
                              if(this._autoEnterFrame)
                              {
                                 if(_loc5_ && Boolean(param1))
                                 {
                                 }
                              }
                           }
                           this._stage.addEventListener(Event.ENTER_FRAME,this.handleEnterFrame,false,0,true);
                           addr352:
                        }
                     }
                  }
                  addr369:
               }
               try
               {
                  addr95:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc3_)
                  {
                     §§pop().§§slot[2] = {
                        "vmVersion":System.vmVersion,
                        "avHardwareDisable":Capabilities.avHardwareDisable,
                        "cpuArchitecture":Capabilities["cpuArchitecture"],
                        "hasAccessibility":Capabilities.hasAccessibility,
                        "hasAudio":Capabilities.hasAudio,
                        "hasAudioEncoder":Capabilities.hasAudioEncoder,
                        "hasEmbeddedVideo":Capabilities.hasEmbeddedVideo,
                        "hasIME":Capabilities.hasIME,
                        "hasMP3":Capabilities.hasMP3,
                        "hasPrinting":Capabilities.hasPrinting,
                        "hasScreenBroadcast":Capabilities.hasScreenBroadcast,
                        "hasScreenPlayback":Capabilities.hasScreenPlayback,
                        "hasStreamingAudio":Capabilities.hasStreamingAudio,
                        "hasStreamingVideo":Capabilities.hasStreamingVideo,
                        "hasTLS":Capabilities.hasTLS,
                        "hasVideoEncoder":Capabilities.hasVideoEncoder,
                        "isDebugger":Capabilities.isDebugger,
                        "isEmbeddedInAcrobat":Capabilities.isEmbeddedInAcrobat,
                        "language":Capabilities.language,
                        "localFileReadDisable":Capabilities.localFileReadDisable,
                        "manufacturer":Capabilities.manufacturer,
                        "maxLevelIDC":Capabilities.maxLevelIDC,
                        "os":Capabilities.os,
                        "pixelAspectRatio":Capabilities.pixelAspectRatio,
                        "playerType":Capabilities.playerType,
                        "screenColor":Capabilities.screenColor,
                        "screenDPI":Capabilities.screenDPI,
                        "screenResolutionX":Capabilities.screenResolutionX,
                        "screenResolutionY":Capabilities.screenResolutionY,
                        "supports32BitProcesses":Capabilities["supports32BitProcesses"],
                        "supports64BitProcesses":Capabilities["supports64BitProcesses"],
                        "touchscreenType":Capabilities["touchscreenType"],
                        "version":Capabilities.version,
                        "frameRate":this._stage.frameRate,
                        "displayState":this._stage.displayState,
                        "quality":this._stage.quality,
                        "scaleMode":this._stage.scaleMode,
                        "wmodeGPU":this._stage.wmodeGPU,
                        "width":this._stage.width,
                        "height":this._stage.height,
                        "stageWidth":this._stage.stageWidth,
                        "stageHeight":this._stage.stageHeight,
                        "parameters":this._stage.loaderInfo.parameters
                     };
                     if(_loc4_)
                     {
                        this.doTrack("flash.capabilities",caps);
                        if(!_loc5_)
                        {
                           try
                           {
                              addr286:
                           }
                           catch(error:Error)
                           {
                              log("EventStreamClient.setStage: enterFrame " + error);
                           }
                           §§push(§§newactivation());
                        }
                        §§goto(addr369);
                     }
                     §§goto(addr352);
                  }
                  §§pop().§§slot[3] = getTimer();
                  if(!_loc5_)
                  {
                     this._frameCounter = 0;
                     if(_loc5_ && _loc2_)
                     {
                     }
                     §§goto(addr369);
                  }
                  §§goto(addr303);
               }
               catch(error:Error)
               {
                  var _loc3_:* = error;
                  log("EventStreamClient.setStage: systemInfo " + error);
                  §§goto(addr286);
               }
            }
            catch(error:Error)
            {
               _loc3_ = error;
               log("EventStreamClient.setStage: uncaughtErrorEvents " + error);
               §§goto(addr95);
            }
            return;
            §§push(§§newactivation());
         }
         §§pop().§§slot[3] = NaN;
         if(!_loc5_)
         {
            §§goto(addr37);
         }
         §§goto(addr46);
      }
      
      private function handleEnterFrame(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.enterFrame();
         }
      }
   }
}

