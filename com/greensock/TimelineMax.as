package com.greensock
{
   import com.greensock.core.*;
   import com.greensock.events.TweenEvent;
   import flash.events.*;
   
   public class TimelineMax extends TimelineLite implements IEventDispatcher
   {
      public static const version:Number = 1.671;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         version = 1.671;
      }
      
      protected var _cyclesComplete:int;
      
      protected var _dispatcher:EventDispatcher;
      
      protected var _hasUpdateListener:Boolean;
      
      public var yoyo:Boolean;
      
      protected var _repeatDelay:Number;
      
      protected var _repeat:int;
      
      public function TimelineMax(param1:Object = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super(param1);
            if(!(_loc2_ && _loc3_))
            {
               §§push(§§findproperty(_repeat));
               if(!_loc2_)
               {
                  §§goto(addr48);
               }
               §§push(int(Number(this.vars.repeat)));
               if(_loc3_)
               {
               }
               §§goto(addr48);
            }
            §§goto(addr144);
         }
         _cyclesComplete = 0;
         if(_loc3_ || _loc2_)
         {
            this.yoyo = Boolean(this.vars.yoyo == true);
            if(_loc3_ || Boolean(param1))
            {
               this.cacheIsDirty = true;
               if(_loc3_ || _loc2_)
               {
                  §§push(this.vars.onCompleteListener == null);
                  if(_loc3_)
                  {
                     §§push(!§§pop());
                     if(!_loc2_)
                     {
                        §§push(§§pop());
                        if(!_loc2_)
                        {
                           if(!§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                              §§goto(addr263);
                           }
                           §§goto(addr164);
                        }
                        §§goto(addr233);
                     }
                     §§goto(addr203);
                  }
                  §§pop();
                  if(!_loc2_)
                  {
                     addr144:
                     §§push(this.vars.onUpdateListener == null);
                     if(_loc3_ || _loc3_)
                     {
                        §§push(!§§pop());
                        if(!(_loc2_ && Boolean(this)))
                        {
                           addr164:
                           §§push(§§pop());
                           if(!(_loc2_ && _loc3_))
                           {
                              if(!§§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§pop();
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§push(this.vars.onStartListener == null);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§push(!§§pop());
                                          if(_loc3_ || _loc3_)
                                          {
                                          }
                                          addr233:
                                          if(!§§pop())
                                          {
                                             if(_loc3_ || _loc2_)
                                             {
                                             }
                                             §§goto(addr263);
                                          }
                                       }
                                       addr48:
                                       if(!this.vars.repeat)
                                       {
                                          §§push(0);
                                       }
                                       §§pop()._repeat = §§pop();
                                       if(_loc3_)
                                       {
                                          §§push(§§findproperty(_repeatDelay));
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§goto(addr79);
                                          }
                                          §§push(Number(this.vars.repeatDelay));
                                          if(_loc3_ || _loc3_)
                                          {
                                          }
                                          §§goto(addr79);
                                       }
                                       §§push(this.vars.onReverseCompleteListener == null);
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          addr263:
                                          §§push(!§§pop());
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                             addr267:
                                             initDispatcher();
                                          }
                                       }
                                       §§goto(addr79);
                                    }
                                    §§goto(addr267);
                                 }
                              }
                              addr203:
                              §§push(§§pop());
                              if(_loc3_ || _loc2_)
                              {
                              }
                              §§goto(addr233);
                           }
                           if(!§§pop())
                           {
                              if(!_loc2_)
                              {
                                 §§pop();
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    addr222:
                                    §§push(this.vars.onRepeatListener == null);
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr263);
                                 }
                                 §§goto(addr79);
                              }
                           }
                           §§goto(addr233);
                        }
                        §§goto(addr248);
                     }
                     §§push(!§§pop());
                     if(!_loc2_)
                     {
                        §§goto(addr233);
                     }
                     addr248:
                     §§pop();
                     if(_loc3_)
                     {
                        §§goto(addr48);
                     }
                     addr79:
                     if(!this.vars.repeatDelay)
                     {
                        §§push(0);
                     }
                     §§pop()._repeatDelay = §§pop();
                     if(_loc2_)
                     {
                     }
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         §§goto(addr222);
      }
      
      private static function easeNone(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(param1);
         if(_loc5_ || Boolean(param1))
         {
            §§push(§§pop() / param4);
         }
         return §§pop();
      }
      
      private static function onInitTweenTo(param1:TweenLite, param2:TimelineMax, param3:Number) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            param2.paused = true;
            if(!_loc5_)
            {
               if(!isNaN(param3))
               {
                  if(_loc5_ && Boolean(param1))
                  {
                  }
                  §§goto(addr78);
               }
               §§goto(addr55);
            }
            param2.currentTime = param3;
            if(!(_loc5_ && Boolean(param3)))
            {
               addr55:
               if(param1.vars.currentTime != param2.currentTime)
               {
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr78);
            }
         }
         param1.duration = Math.abs(Number(param1.vars.currentTime) - param2.currentTime) / param2.cachedTimeScale;
         addr78:
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr31);
         }
         §§push(false);
         if(_loc2_)
         {
         }
         addr31:
         if(_dispatcher != null)
         {
            §§push(_dispatcher.dispatchEvent(param1));
         }
         return §§pop();
      }
      
      public function get currentLabel() : String
      {
         return getLabelBefore(this.cachedTime + 1e-8);
      }
      
      override public function renderTime(param1:Number, param2:Boolean = false, param3:Boolean = false) : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 2525
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
      
      public function addCallback(param1:Function, param2:*, param3:Array = null) : TweenLite
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:TweenLite = new TweenLite(param1,0,{
            "onComplete":param1,
            "onCompleteParams":param3,
            "overwrite":0,
            "immediateRender":false
         });
         if(_loc5_)
         {
            insert(_loc4_,param2);
         }
         return _loc4_;
      }
      
      public function tweenFromTo(param1:*, param2:*, param3:Object = null) : TweenLite
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:TweenLite = tweenTo(param2,param3);
         _loc4_.vars.onInitParams[2] = parseTimeOrLabel(param1);
         if(!_loc5_)
         {
            _loc4_.duration = Math.abs(Number(_loc4_.vars.currentTime) - _loc4_.vars.onInitParams[2]) / this.cachedTimeScale;
         }
         return _loc4_;
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            if(_dispatcher != null)
            {
               if(!_loc4_)
               {
                  _dispatcher.removeEventListener(param1,param2,param3);
               }
            }
         }
      }
      
      override public function set currentTime(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(_cyclesComplete);
            if(!_loc3_)
            {
               §§push(0);
               if(_loc2_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        setTotalTime(param1,false);
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                        §§goto(addr139);
                     }
                     addr77:
                     §§push(_cyclesComplete);
                  }
                  else
                  {
                     §§push(this.yoyo);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(§§pop());
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc2_ || Boolean(this))
                           {
                              §§goto(addr77);
                           }
                           §§goto(addr120);
                        }
                     }
                  }
                  §§goto(addr82);
               }
               addr79:
               addr82:
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(§§findproperty(setTotalTime));
                     §§push(this.duration - param1);
                     if(_loc2_ || Boolean(param1))
                     {
                        §§push(§§pop() + _cyclesComplete * (this.cachedDuration + _repeatDelay));
                     }
                     §§pop().setTotalTime(§§pop(),false);
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  addr120:
                  §§goto(addr139);
               }
               else
               {
                  §§push(§§findproperty(setTotalTime));
                  §§push(param1);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(§§pop() + _cyclesComplete * (this.duration + _repeatDelay));
                  }
                  §§pop().setTotalTime(§§pop(),false);
               }
               addr139:
               return;
               §§push(§§pop() % §§pop() == 1);
            }
            §§goto(addr79);
            §§push(2);
         }
         §§goto(addr139);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_ || param3)
         {
            if(_dispatcher == null)
            {
               if(_loc6_ || Boolean(param1))
               {
                  initDispatcher();
                  if(_loc7_)
                  {
                  }
               }
               §§goto(addr69);
            }
            if(param1 == TweenEvent.UPDATE)
            {
               if(_loc7_ && Boolean(param1))
               {
               }
            }
            §§goto(addr69);
         }
         _hasUpdateListener = true;
         if(!(_loc7_ && Boolean(this)))
         {
            §§goto(addr69);
         }
         addr69:
         _dispatcher.addEventListener(param1,param2,param3,param4,param5);
      }
      
      public function tweenTo(param1:*, param2:Object = null) : TweenLite
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc4_:String = null;
         var _loc5_:TweenLite = null;
         var _loc3_:Object = {
            "ease":easeNone,
            "overwrite":2,
            "useFrames":this.useFrames,
            "immediateRender":false
         };
         for(_loc4_ in param2)
         {
            if(!_loc8_)
            {
               _loc3_[_loc4_] = param2[_loc4_];
            }
         }
         if(!(_loc8_ && Boolean(this)))
         {
            _loc3_.onInit = onInitTweenTo;
            if(!(_loc8_ && Boolean(param2)))
            {
               _loc3_.onInitParams = [null,this,NaN];
               if(_loc8_)
               {
               }
            }
            addr93:
            §§push(§§findproperty(TweenLite));
            §§push(this);
            if(!(_loc8_ && Boolean(_loc3_)))
            {
               §§push(Math.abs(Number(_loc3_.currentTime) - this.cachedTime) / this.cachedTimeScale);
               if(_loc9_)
               {
                  §§push(§§pop());
                  if(_loc9_)
                  {
                     if(!§§pop())
                     {
                        if(_loc8_)
                        {
                        }
                     }
                     §§goto(addr135);
                  }
                  addr134:
                  addr135:
                  _loc5_ = new §§pop().TweenLite(§§pop(),§§pop(),_loc3_);
                  _loc5_.vars.onInitParams[0] = _loc5_;
                  return _loc5_;
                  §§push(§§pop());
               }
               §§pop();
            }
            §§push(0.001);
            if(_loc9_)
            {
               §§goto(addr134);
            }
            §§goto(addr135);
         }
         _loc3_.currentTime = parseTimeOrLabel(param1);
         §§goto(addr93);
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr43);
         }
         §§push(false);
         if(_loc2_ || _loc3_)
         {
         }
         addr43:
         if(_dispatcher != null)
         {
            §§push(_dispatcher.hasEventListener(param1));
         }
         return §§pop();
      }
      
      protected function initDispatcher() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(_dispatcher == null)
            {
               if(_loc1_ && _loc1_)
               {
               }
               addr70:
               §§push(this.vars.onUpdateListener is Function);
               if(!_loc1_)
               {
                  addr77:
                  if(§§pop())
                  {
                     addr129:
                     if(_loc2_ || Boolean(this))
                     {
                        _dispatcher.addEventListener(TweenEvent.UPDATE,this.vars.onUpdateListener,false,0,true);
                        if(!_loc1_)
                        {
                           _hasUpdateListener = true;
                           if(_loc1_)
                           {
                           }
                           addr146:
                           §§push(this.vars.onRepeatListener is Function);
                           if(_loc2_)
                           {
                              addr153:
                              if(§§pop())
                              {
                                 if(_loc2_)
                                 {
                                    _dispatcher.addEventListener(TweenEvent.REPEAT,this.vars.onRepeatListener,false,0,true);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 §§goto(addr198);
                              }
                           }
                           §§goto(addr180);
                        }
                        addr175:
                        addr180:
                        if(§§pop())
                        {
                           if(_loc2_ || Boolean(this))
                           {
                              addr188:
                              _dispatcher.addEventListener(TweenEvent.REVERSE_COMPLETE,this.vars.onReverseCompleteListener,false,0,true);
                           }
                        }
                        addr198:
                        return;
                        §§push(this.vars.onReverseCompleteListener is Function);
                     }
                     _dispatcher.addEventListener(TweenEvent.COMPLETE,this.vars.onCompleteListener,false,0,true);
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr146);
                     }
                     §§goto(addr175);
                  }
                  §§push(this.vars.onCompleteListener is Function);
                  if(_loc1_ && Boolean(this))
                  {
                  }
                  §§goto(addr153);
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr129);
                  }
                  §§goto(addr175);
               }
               §§goto(addr146);
            }
            addr38:
            §§push(this.vars.onStartListener is Function);
            if(_loc2_ || _loc2_)
            {
               if(§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     _dispatcher.addEventListener(TweenEvent.START,this.vars.onStartListener,false,0,true);
                     if(_loc1_)
                     {
                     }
                     §§goto(addr188);
                  }
                  §§goto(addr129);
               }
               §§goto(addr70);
            }
            §§goto(addr77);
         }
         _dispatcher = new EventDispatcher(this);
         if(_loc2_)
         {
            §§goto(addr38);
         }
         §§goto(addr146);
      }
      
      public function get repeat() : int
      {
         return _repeat;
      }
      
      public function getLabelBefore(param1:Number = NaN) : String
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || _loc2_)
         {
            §§push(param1);
            if(!_loc5_)
            {
               §§push(!§§pop());
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        §§pop();
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           §§push(param1);
                           if(_loc4_)
                           {
                              §§push(§§pop() == 0);
                              if(_loc5_ && Boolean(param1))
                              {
                              }
                           }
                        }
                        §§goto(addr65);
                     }
                     §§push(!§§pop());
                  }
               }
               if(§§pop())
               {
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr65);
            }
            §§goto(addr64);
         }
         addr64:
         param1 = §§pop();
         addr65:
         var _loc2_:Array = getLabelsArray();
         var _loc3_:* = int(_loc2_.length);
         while(true)
         {
            §§push(_loc3_);
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(§§pop() - 1);
               if(!_loc5_)
               {
                  §§push(§§pop());
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                     }
                     addr121:
                     if(§§pop() <= §§pop())
                     {
                        break;
                     }
                     if(_loc2_[_loc3_].time < param1)
                     {
                        if(!_loc5_)
                        {
                           return _loc2_[_loc3_].name;
                        }
                     }
                     continue;
                  }
                  _loc3_ = §§pop();
               }
            }
            §§goto(addr121);
         }
         this.cachedTime;
         return null;
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr44);
         }
         §§push(false);
         if(_loc3_ || _loc3_)
         {
         }
         addr44:
         if(_dispatcher != null)
         {
            §§push(_dispatcher.willTrigger(param1));
         }
         return §§pop();
      }
      
      public function get totalProgress() : Number
      {
         return this.cachedTotalTime / this.totalDuration;
      }
      
      public function set totalProgress(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(§§findproperty(setTotalTime));
            §§push(this.totalDuration);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop() * param1);
            }
            §§pop().setTotalTime(§§pop(),false);
         }
      }
      
      protected function getLabelsArray() : Array
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in _labels)
         {
            if(!_loc6_)
            {
               _loc1_[_loc1_.length] = {
                  "time":_labels[_loc2_],
                  "name":_loc2_
               };
            }
         }
         if(!_loc6_)
         {
            _loc1_.sortOn("time",Array.NUMERIC);
         }
         return _loc1_;
      }
      
      public function removeCallback(param1:Function, param2:* = null) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Array = null;
         var _loc4_:* = false;
         var _loc5_:* = 0;
         if(_loc6_ || param2)
         {
            if(param2 == null)
            {
               if(!(_loc7_ && Boolean(param1)))
               {
                  return killTweensOf(param1,false);
               }
            }
            §§goto(addr64);
         }
         if(typeof param2 == "string")
         {
            if(!_loc7_)
            {
               §§push(param2 in _labels);
               if(_loc6_)
               {
                  if(!§§pop())
                  {
                     if(_loc7_ && Boolean(param1))
                     {
                     }
                  }
                  param2 = _labels[param2];
               }
               §§goto(addr64);
            }
            addr64:
            return false;
         }
         _loc3_ = getTweensOf(param1,false);
         if(_loc6_)
         {
            _loc5_ = int(_loc3_.length);
         }
         while(true)
         {
            §§push(_loc5_);
            if(!_loc7_)
            {
               §§push(§§pop() - 1);
               if(_loc6_ || Boolean(this))
               {
               }
               addr154:
               if(§§pop() <= -1)
               {
                  break;
               }
               if(_loc3_[_loc5_].cachedStartTime == param2)
               {
                  if(_loc7_ && Boolean(this))
                  {
                     break;
                  }
                  remove(_loc3_[_loc5_] as TweenCore);
                  if(!_loc6_)
                  {
                     addr157:
                     break;
                  }
                  §§push(true);
                  if(!(_loc6_ || Boolean(_loc3_)))
                  {
                     return §§pop();
                  }
                  _loc4_ = §§pop();
                  if(_loc7_ && Boolean(this))
                  {
                     break;
                  }
               }
               continue;
            }
            §§push(§§pop());
            if(_loc6_)
            {
               §§push(§§pop());
               if(!_loc7_)
               {
                  _loc5_ = §§pop();
                  §§goto(addr154);
               }
            }
            §§goto(addr154);
         }
         §§goto(addr157);
         §§push(_loc4_);
      }
      
      public function get repeatDelay() : Number
      {
         return _repeatDelay;
      }
      
      public function set repeatDelay(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            _repeatDelay = param1;
            if(_loc2_)
            {
            }
            §§goto(addr29);
         }
         setDirtyCache(true);
         addr29:
      }
      
      public function set repeat(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            _repeat = param1;
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr40);
         }
         setDirtyCache(true);
         addr40:
      }
      
      override public function get totalDuration() : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = NaN;
         if(_loc3_ || _loc3_)
         {
            if(this.cacheIsDirty)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(super.totalDuration);
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop());
                  }
                  _loc1_ = §§pop();
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§push(this);
               if(!_loc2_)
               {
                  addr110:
                  if(_repeat != -1)
                  {
                     §§push(this.cachedDuration * (_repeat + 1));
                     if(!_loc2_)
                     {
                        §§push(_repeatDelay);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§pop() * _repeat);
                        }
                        §§push(§§pop() + §§pop());
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           addr109:
                           §§push(§§pop());
                        }
                     }
                  }
                  §§pop().cachedTotalDuration = §§pop();
               }
               §§push(999999999999);
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     §§goto(addr109);
                  }
               }
               §§goto(addr110);
            }
         }
         return this.cachedTotalDuration;
      }
      
      override public function complete(param1:Boolean = false, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super.complete(param1,param2);
            if(_loc3_ || param2)
            {
               §§push(Boolean(_dispatcher));
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(_loc3_ || param1)
                  {
                     if(§§pop())
                     {
                        addr47:
                        if(_loc3_)
                        {
                           §§pop();
                           if(_loc3_)
                           {
                           }
                           addr84:
                           §§push(this.cachedTotalTime == 0);
                           if(!_loc4_)
                           {
                              addr90:
                              §§push(§§pop());
                           }
                        }
                        §§push(!§§pop());
                        if(_loc4_ && param2)
                        {
                        }
                        addr118:
                        §§push(!§§pop());
                     }
                     if(§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§push(this.cachedReversed);
                           if(!_loc4_)
                           {
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr90);
                              }
                           }
                           addr81:
                           §§pop();
                           if(!_loc4_)
                           {
                              §§goto(addr84);
                           }
                        }
                     }
                     §§goto(addr154);
                  }
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        §§pop();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(this.cachedDuration == 0);
                           if(_loc4_ && param2)
                           {
                           }
                        }
                        §§goto(addr154);
                     }
                     §§goto(addr118);
                  }
               }
               if(§§pop())
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     _dispatcher.dispatchEvent(new TweenEvent(TweenEvent.REVERSE_COMPLETE));
                     if(_loc3_ || param1)
                     {
                     }
                  }
               }
               else
               {
                  _dispatcher.dispatchEvent(new TweenEvent(TweenEvent.COMPLETE));
               }
               §§goto(addr154);
            }
            addr154:
            return;
         }
         §§push(param2);
         if(_loc3_)
         {
            §§goto(addr47);
         }
         §§goto(addr81);
      }
      
      override public function invalidate() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(§§findproperty(_repeat));
            if(_loc1_)
            {
               §§goto(addr37);
            }
            §§push(int(Number(this.vars.repeat)));
            if(_loc2_ && _loc1_)
            {
            }
            addr37:
            if(!this.vars.repeat)
            {
               §§push(0);
            }
            §§pop()._repeat = §§pop();
            if(_loc1_ || _loc1_)
            {
               §§push(§§findproperty(_repeatDelay));
               if(!_loc2_)
               {
                  §§goto(addr68);
               }
               §§push(Number(this.vars.repeatDelay));
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr68);
            }
            §§push(this.vars.onStartListener == null);
            if(_loc1_)
            {
               addr68:
               if(!this.vars.repeatDelay)
               {
                  §§push(0);
               }
               §§pop()._repeatDelay = §§pop();
               if(_loc1_)
               {
                  this.yoyo = Boolean(this.vars.yoyo == true);
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr251:
                  initDispatcher();
                  if(_loc1_)
                  {
                     addr255:
                     setDirtyCache(true);
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr267);
                  }
                  §§goto(addr265);
               }
               §§push(this.vars.onCompleteListener == null);
               if(_loc1_ || _loc2_)
               {
                  §§push(!§§pop());
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(§§pop());
                     if(_loc1_ || Boolean(this))
                     {
                        if(!§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§pop();
                              if(_loc1_ || _loc2_)
                              {
                                 §§push(this.vars.onUpdateListener == null);
                                 if(_loc1_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc1_ || _loc2_)
                                    {
                                    }
                                 }
                                 addr159:
                                 §§pop();
                                 if(_loc1_ || _loc1_)
                                 {
                                 }
                              }
                              addr265:
                              super.invalidate();
                              §§goto(addr267);
                           }
                           addr212:
                           if(!§§pop())
                           {
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§goto(addr220);
                              }
                              addr235:
                              §§push(!§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc1_ || _loc1_)
                              {
                              }
                              §§goto(addr251);
                           }
                           §§goto(addr255);
                        }
                        §§push(§§pop());
                        if(!_loc2_)
                        {
                           if(!§§pop())
                           {
                              if(_loc1_ || Boolean(this))
                              {
                                 §§goto(addr159);
                              }
                           }
                           addr177:
                           §§push(§§pop());
                           if(_loc2_ && _loc1_)
                           {
                           }
                           §§goto(addr212);
                        }
                     }
                     if(!§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     §§goto(addr212);
                  }
                  §§pop();
                  if(_loc1_)
                  {
                     §§push(this.vars.onRepeatListener == null);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr203);
                     }
                     §§goto(addr235);
                  }
                  §§goto(addr251);
               }
               §§push(!§§pop());
               if(!_loc2_)
               {
                  §§goto(addr177);
               }
               §§goto(addr203);
            }
            addr203:
            §§push(!§§pop());
            if(_loc1_ || Boolean(this))
            {
               §§goto(addr212);
            }
            addr220:
            §§pop();
            if(_loc2_ && _loc2_)
            {
            }
            addr267:
            return;
         }
         §§push(this.vars.onReverseCompleteListener == null);
         if(_loc1_)
         {
            §§goto(addr235);
         }
         §§goto(addr212);
      }
      
      public function getActive(param1:Boolean = true, param2:Boolean = true, param3:Boolean = false) : Array
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc6_:* = 0;
         var _loc7_:TweenCore = null;
         var _loc4_:Array = [];
         var _loc5_:Array = getChildren(param1,param2,param3);
         var _loc8_:int = int(_loc5_.length);
         var _loc9_:int = 0;
         if(!_loc11_)
         {
            _loc6_ = 0;
         }
         while(_loc6_ < _loc8_)
         {
            _loc7_ = _loc5_[_loc6_];
            §§push(_loc7_.cachedPaused);
            if(_loc12_)
            {
               §§push(!§§pop());
               if(!_loc11_)
               {
                  §§push(§§pop());
                  if(_loc12_)
                  {
                     if(§§pop())
                     {
                        if(_loc11_ && param3)
                        {
                        }
                        addr156:
                        if(§§pop())
                        {
                           if(_loc12_ || param2)
                           {
                              var _loc10_:*;
                              _loc4_[_loc10_ = _loc9_++] = _loc5_[_loc6_];
                              if(_loc11_)
                              {
                                 continue;
                              }
                           }
                        }
                        §§push(_loc6_);
                        if(!_loc11_)
                        {
                           §§push(int(§§pop() + 1));
                        }
                        _loc6_ = §§pop();
                        continue;
                     }
                     addr87:
                     §§push(§§pop());
                     if(_loc11_ && Boolean(this))
                     {
                     }
                     addr133:
                     if(§§pop())
                     {
                        if(_loc11_ && param2)
                        {
                        }
                        addr155:
                        §§push(!§§pop());
                     }
                     §§goto(addr156);
                  }
                  if(§§pop())
                  {
                     if(_loc12_ || param3)
                     {
                        §§pop();
                        if(_loc12_ || param1)
                        {
                           addr120:
                           §§push(_loc7_.timeline.cachedTotalTime < _loc7_.cachedStartTime + _loc7_.cachedTotalDuration / _loc7_.cachedTimeScale);
                           if(_loc11_)
                           {
                           }
                        }
                     }
                     §§goto(addr156);
                  }
                  §§goto(addr133);
                  §§push(§§pop());
               }
               §§pop();
               if(!_loc11_)
               {
                  §§push(_loc7_.timeline);
                  if(!(_loc11_ && param1))
                  {
                     §§push(§§pop().cachedTotalTime >= _loc7_.cachedStartTime);
                     if(!(_loc11_ && param3))
                     {
                        §§goto(addr87);
                     }
                     §§goto(addr155);
                  }
                  §§goto(addr120);
               }
               §§goto(addr156);
            }
            §§pop();
            if(_loc12_)
            {
               §§push(OverwriteManager.getGlobalPaused(_loc7_.timeline));
               if(!(_loc11_ && param3))
               {
                  §§goto(addr155);
               }
            }
            §§goto(addr156);
         }
         return _loc4_;
      }
      
      public function getLabelAfter(param1:Number = NaN) : String
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!_loc5_)
         {
            §§push(param1);
            if(!_loc5_)
            {
               addr47:
               §§push(!§§pop());
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        §§pop();
                        if(_loc6_)
                        {
                        }
                        addr50:
                        §§push(this.cachedTime);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     §§goto(addr50);
                  }
               }
               var _loc2_:Array = getLabelsArray();
               var _loc3_:int = int(_loc2_.length);
               var _loc4_:* = 0;
               addr54:
               loop0:
               while(true)
               {
                  §§push(_loc4_);
                  while(true)
                  {
                     §§push(_loc3_);
                     while(true)
                     {
                        if(§§pop() < §§pop())
                        {
                           if(_loc2_[_loc4_].time > param1)
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 return _loc2_[_loc4_].name;
                              }
                           }
                           §§push(_loc4_);
                           if(_loc5_ && Boolean(param1))
                           {
                              break;
                           }
                           §§push(1);
                           if(_loc5_)
                           {
                              continue;
                           }
                           §§push(int(§§pop() + §§pop()));
                           if(_loc5_)
                           {
                              break;
                           }
                           _loc4_ = §§pop();
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              continue loop0;
                           }
                        }
                        return null;
                     }
                  }
               }
            }
            addr53:
            param1 = §§pop();
            §§goto(addr54);
         }
         §§push(param1);
         if(_loc6_ || Boolean(_loc2_))
         {
            §§push(§§pop() == 0);
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(!§§pop());
            }
            §§goto(addr47);
         }
         §§goto(addr53);
      }
   }
}

