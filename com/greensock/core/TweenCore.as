package com.greensock.core
{
   import com.greensock.*;
   
   public class TweenCore
   {
      public static const version:Number = 1.64;
      
      protected static var _classInitted:Boolean;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         version = 1.64;
      }
      
      public var initted:Boolean;
      
      protected var _hasUpdate:Boolean;
      
      public var active:Boolean;
      
      protected var _delay:Number;
      
      public var cachedReversed:Boolean;
      
      public var nextNode:TweenCore;
      
      public var cachedTime:Number;
      
      protected var _rawPrevTime:Number = -1;
      
      public var vars:Object;
      
      public var cachedTotalTime:Number;
      
      public var data:*;
      
      public var timeline:SimpleTimeline;
      
      public var cachedOrphan:Boolean;
      
      public var cachedStartTime:Number;
      
      public var prevNode:TweenCore;
      
      public var cachedDuration:Number;
      
      public var gc:Boolean;
      
      public var cachedPauseTime:Number;
      
      public var cacheIsDirty:Boolean;
      
      public var cachedPaused:Boolean;
      
      public var cachedTimeScale:Number;
      
      public var cachedTotalDuration:Number;
      
      public function TweenCore(param1:Number = 0, param2:Object = null)
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!_loc5_)
         {
            super();
            if(!_loc5_)
            {
               §§push(this);
               if(_loc6_ || _loc3_)
               {
                  addr36:
                  if(param2 == null)
                  {
                     §§push({});
                  }
                  §§pop().vars = §§pop();
                  if(!(_loc5_ && _loc3_))
                  {
                     if(this.vars.isGSVars)
                     {
                        if(_loc6_)
                        {
                           this.vars = this.vars.vars;
                           if(_loc6_ || Boolean(param1))
                           {
                           }
                           addr104:
                           §§push(this);
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              addr132:
                              if(!this.vars.timeScale)
                              {
                                 §§push(1);
                              }
                              §§pop().cachedTimeScale = §§pop();
                              if(_loc6_ || Boolean(param2))
                              {
                                 this.active = Boolean(param1 == 0 && _delay == 0 && this.vars.immediateRender != false);
                                 if(!_loc5_)
                                 {
                                    this.cachedTotalTime = this.cachedTime = 0;
                                    if(!_loc5_)
                                    {
                                       addr185:
                                       this.data = this.vars.data;
                                       if(!(_loc5_ && Boolean(param1)))
                                       {
                                          §§push(_classInitted);
                                          if(_loc6_ || Boolean(this))
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc6_ || Boolean(this))
                                                {
                                                }
                                                addr267:
                                                var _loc3_:SimpleTimeline = this.vars.timeline;
                                                addr251:
                                                if(!(_loc5_ && Boolean(param2)))
                                                {
                                                   _loc3_.insert(this,_loc3_.cachedTotalTime);
                                                   if(_loc5_ && Boolean(param2))
                                                   {
                                                   }
                                                   §§goto(addr306);
                                                }
                                                if(this.vars.reversed)
                                                {
                                                   if(_loc6_ || Boolean(param2))
                                                   {
                                                      §§goto(addr306);
                                                   }
                                                   addr306:
                                                   this.cachedReversed = true;
                                                   if(!_loc5_)
                                                   {
                                                      addr311:
                                                      if(this.vars.paused)
                                                      {
                                                         if(_loc6_)
                                                         {
                                                            this.paused = true;
                                                         }
                                                      }
                                                   }
                                                   return;
                                                }
                                                §§goto(addr311);
                                             }
                                             addr243:
                                             §§push(this.vars.timeline is SimpleTimeline);
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc6_)
                                             {
                                                §§goto(addr251);
                                             }
                                          }
                                          else if(!this.vars.useFrames)
                                          {
                                             §§push(TweenLite.rootTimeline);
                                          }
                                          §§goto(addr267);
                                       }
                                    }
                                 }
                              }
                           }
                           §§push(Number(this.vars.timeScale));
                           if(_loc5_ && Boolean(param2))
                           {
                           }
                           §§goto(addr132);
                        }
                        addr229:
                        _classInitted = true;
                        if(_loc6_)
                        {
                           addr234:
                        }
                        §§goto(addr243);
                     }
                     this.cachedDuration = this.cachedTotalDuration = param1;
                     if(_loc6_ || Boolean(param2))
                     {
                        §§push(§§findproperty(_delay));
                        if(!(_loc5_ && Boolean(param2)))
                        {
                           addr101:
                           if(!this.vars.delay)
                           {
                              §§push(0);
                           }
                           §§pop()._delay = §§pop();
                           if(!_loc5_)
                           {
                              §§goto(addr104);
                           }
                        }
                        §§push(Number(this.vars.delay));
                        if(_loc5_)
                        {
                        }
                        §§goto(addr101);
                     }
                     §§goto(addr185);
                  }
                  if(!isNaN(TweenLite.rootFrame))
                  {
                     return;
                  }
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr36);
               §§push(param2);
            }
            TweenLite.initClass();
            if(!(_loc5_ && Boolean(this)))
            {
               §§goto(addr229);
            }
            §§goto(addr234);
         }
         §§goto(addr267);
         §§push(TweenLite.rootFramesTimeline);
      }
      
      public function renderTime(param1:Number, param2:Boolean = false, param3:Boolean = false) : void
      {
      }
      
      public function get delay() : Number
      {
         return _delay;
      }
      
      public function get duration() : Number
      {
         return this.cachedDuration;
      }
      
      public function set reversed(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(param1 != this.cachedReversed)
            {
               if(!(_loc3_ && param1))
               {
                  this.cachedReversed = param1;
                  if(_loc2_ || param1)
                  {
                  }
               }
               setTotalTime(this.cachedTotalTime,true);
            }
         }
      }
      
      public function set startTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.timeline);
            if(!_loc2_)
            {
               §§push(§§pop() == null);
               if(_loc3_)
               {
                  §§push(!§§pop());
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(§§pop());
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr99);
                     }
                     if(!§§pop())
                     {
                        if(_loc2_ && Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr99);
                  }
                  §§pop();
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr94);
                  }
               }
               §§push(!§§pop());
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr77);
               }
               §§goto(addr99);
            }
            §§push(this);
            §§push(param1);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() - _delay);
            }
            §§pop().insert(§§pop(),§§pop());
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr99);
         }
         addr99:
         if(§§pop())
         {
            addr77:
            if(_loc3_ || Boolean(this))
            {
               §§pop();
               if(_loc3_ || Boolean(this))
               {
                  §§push(param1 == this.cachedStartTime);
                  if(_loc3_)
                  {
                  }
               }
               addr94:
               §§push(this.gc);
               if(_loc3_)
               {
                  §§push(§§pop());
               }
            }
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(!_loc2_)
            {
               §§push(this.timeline);
            }
         }
         else
         {
            this.cachedStartTime = param1;
         }
      }
      
      public function restart(param1:Boolean = false, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && param2))
         {
            this.reversed = false;
            if(_loc4_)
            {
            }
            §§goto(addr37);
         }
         this.paused = false;
         if(!_loc4_)
         {
            addr37:
            §§push(this);
            if(_loc3_)
            {
               §§goto(addr71);
            }
            §§push(_delay);
            if(_loc3_ || Boolean(this))
            {
               §§push(-§§pop());
               if(!_loc4_)
               {
                  §§push(§§pop());
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr71);
               }
            }
            §§goto(addr71);
         }
         addr71:
         if(!param1)
         {
            §§push(0);
         }
         §§pop().setTotalTime(§§pop(),param2);
      }
      
      public function set delay(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this);
            §§push(this.startTime);
            if(!(_loc2_ && _loc3_))
            {
               §§push(param1);
               if(!_loc2_)
               {
                  §§push(§§pop() - _delay);
               }
               §§push(§§pop() + §§pop());
            }
            §§pop().startTime = §§pop();
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr50);
         }
         _delay = param1;
         addr50:
      }
      
      public function resume() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.paused = false;
         }
      }
      
      public function get paused() : Boolean
      {
         return this.cachedPaused;
      }
      
      public function play() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.reversed = false;
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr28);
         }
         this.paused = false;
         addr28:
      }
      
      public function set duration(param1:Number) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(param1);
         if(!_loc5_)
         {
            §§push(§§pop() / this.cachedDuration);
            if(_loc5_ && _loc3_)
            {
            }
            addr27:
            var _loc2_:* = §§pop();
            if(!_loc5_)
            {
               var _loc3_:*;
               this.cachedTotalDuration = _loc3_ = param1;
               this.cachedDuration = _loc3_;
               if(_loc4_)
               {
                  §§push(this.active);
                  if(_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc4_ || Boolean(this))
                     {
                        addr116:
                        §§push(§§pop());
                        if(_loc4_)
                        {
                           if(§§pop())
                           {
                              if(_loc4_ || _loc2_)
                              {
                                 §§pop();
                                 if(_loc5_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                           }
                           addr91:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(!_loc5_)
                           {
                              addr95:
                              §§pop();
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(param1 == 0);
                                 if(_loc4_)
                                 {
                                    §§push(!§§pop());
                                 }
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              §§push(this);
                              §§push(this.cachedTotalTime);
                              if(!_loc5_)
                              {
                                 §§push(§§pop() * _loc2_);
                              }
                              §§pop().setTotalTime(§§pop(),true);
                              if(_loc4_ || _loc2_)
                              {
                              }
                              §§goto(addr138);
                           }
                        }
                     }
                  }
                  addr88:
                  §§push(!§§pop());
                  if(_loc4_)
                  {
                     §§goto(addr91);
                  }
                  §§goto(addr116);
               }
               setDirtyCache(false);
               addr138:
               return;
            }
            §§push(this.cachedPaused);
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr88);
            }
            §§goto(addr95);
         }
         §§goto(addr27);
         §§push(§§pop());
      }
      
      public function invalidate() : void
      {
      }
      
      public function complete(param1:Boolean = false, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(param1);
            if(!(_loc3_ && param2))
            {
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                  }
                  addr68:
                  §§push(param2);
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!§§pop())
                     {
                        if(_loc4_ || _loc3_)
                        {
                           §§push(this.vars.onComplete);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(§§pop());
                              if(!_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc4_ || param2)
                                    {
                                       §§pop();
                                       if(_loc4_ || Boolean(this))
                                       {
                                          addr115:
                                          §§push(this.cachedTotalTime);
                                          if(_loc4_)
                                          {
                                             §§push(§§pop() >= this.cachedTotalDuration);
                                             if(_loc4_)
                                             {
                                             }
                                             addr146:
                                             §§pop();
                                             if(!(_loc3_ && param1))
                                             {
                                                §§push(this.cachedReversed);
                                                if(_loc4_ || _loc3_)
                                                {
                                                }
                                                addr222:
                                                if(§§pop())
                                                {
                                                   if(_loc4_ || param1)
                                                   {
                                                      addr231:
                                                      §§pop();
                                                      if(_loc4_ || param1)
                                                      {
                                                         addr246:
                                                         §§push(Boolean(this.vars.onReverseComplete));
                                                      }
                                                      this.vars.onReverseComplete.apply(null,this.vars.onReverseCompleteParams);
                                                   }
                                                }
                                             }
                                             addr216:
                                             §§push(this.cachedTotalTime);
                                          }
                                          §§push(§§pop() == 0);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr222);
                                          }
                                       }
                                       addr174:
                                       this.vars.onComplete.apply(null,this.vars.onCompleteParams);
                                       if(_loc3_)
                                       {
                                          §§goto(addr216);
                                       }
                                    }
                                    addr163:
                                    §§push(!§§pop());
                                    if(_loc4_)
                                    {
                                       addr166:
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && param1))
                                          {
                                             §§goto(addr174);
                                          }
                                          §§goto(addr216);
                                       }
                                       else
                                       {
                                          §§push(this.cachedReversed);
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             addr194:
                                             §§push(§§pop());
                                             if(_loc4_ || _loc3_)
                                             {
                                             }
                                             §§goto(addr222);
                                          }
                                       }
                                       §§goto(addr231);
                                    }
                                    §§push(§§pop());
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr222);
                                 }
                                 addr140:
                                 §§push(§§pop());
                                 if(!_loc3_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc4_)
                                       {
                                          §§goto(addr146);
                                       }
                                       §§goto(addr194);
                                    }
                                    §§goto(addr166);
                                 }
                              }
                              if(§§pop())
                              {
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr231);
                              }
                              §§goto(addr222);
                           }
                           §§pop();
                           if(!_loc3_)
                           {
                              §§goto(addr146);
                           }
                           §§goto(addr246);
                        }
                     }
                     §§goto(addr266);
                  }
                  §§push(§§pop());
                  if(_loc4_ || param2)
                  {
                     §§goto(addr140);
                  }
                  §§goto(addr163);
               }
               addr43:
               §§push(this.timeline.autoRemoveChildren);
               if(_loc4_ || param1)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        this.setEnabled(false,false);
                        if(_loc4_)
                        {
                           §§goto(addr68);
                        }
                     }
                     §§goto(addr115);
                  }
                  else
                  {
                     this.active = false;
                     if(!_loc3_)
                     {
                        §§goto(addr68);
                     }
                  }
                  §§goto(addr246);
               }
               §§goto(addr166);
            }
            if(§§pop())
            {
               if(_loc4_ || param2)
               {
                  §§goto(addr231);
               }
            }
            addr266:
            return;
         }
         renderTime(this.totalDuration,param2,false);
         if(!(_loc3_ && param2))
         {
            return;
         }
         §§goto(addr43);
      }
      
      public function get totalTime() : Number
      {
         return this.cachedTotalTime;
      }
      
      public function get startTime() : Number
      {
         return this.cachedStartTime;
      }
      
      public function get reversed() : Boolean
      {
         return this.cachedReversed;
      }
      
      public function set currentTime(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            setTotalTime(param1,false);
         }
      }
      
      protected function setDirtyCache(param1:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§goto(addr30);
         }
         addr30:
         if(!param1)
         {
            §§push(this.timeline);
         }
         var _loc2_:TweenCore = §§pop();
         while(_loc2_)
         {
            _loc2_.cacheIsDirty = true;
            if(_loc4_)
            {
               break;
            }
            _loc2_ = _loc2_.timeline;
         }
         this;
      }
      
      public function reverse(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.reversed = true;
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(param1);
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr66:
                  }
                  else
                  {
                     §§push(this.gc);
                  }
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     addr72:
                     this.setEnabled(true,false);
                  }
               }
            }
            §§goto(addr76);
         }
         this.paused = false;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr66);
         }
         else
         {
            §§goto(addr72);
         }
      }
      
      public function set paused(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(param1);
            if(_loc3_ || param1)
            {
               §§push(this.cachedPaused);
               if(_loc3_ || param1)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc3_)
                  {
                     §§push(!§§pop());
                     if(_loc3_)
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc2_ && param1)
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr195);
                  }
                  §§pop();
                  addr129:
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(Boolean(this.timeline));
                     if(_loc3_ || param1)
                     {
                     }
                     addr172:
                     §§push(§§pop());
                  }
                  setDirtyCache(false);
                  if(_loc3_)
                  {
                     addr134:
                     this.cachedPaused = param1;
                     if(_loc3_)
                     {
                        this.active = Boolean(!this.cachedPaused && this.cachedTotalTime > 0 && this.cachedTotalTime < this.cachedTotalDuration);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr179);
                     }
                  }
                  §§goto(addr195);
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     addr176:
                     §§pop();
                     if(!_loc2_)
                     {
                        addr179:
                        §§push(this.gc);
                        if(_loc3_ || Boolean(this))
                        {
                           addr195:
                           §§goto(addr196);
                        }
                        addr196:
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              addr199:
                              this.setTotalTime(this.cachedTotalTime,false);
                              if(_loc3_ || param1)
                              {
                              }
                           }
                           addr211:
                           this.setEnabled(true,false);
                        }
                        return;
                     }
                  }
               }
               §§goto(addr195);
            }
            if(§§pop())
            {
               if(_loc3_)
               {
                  §§push(param1);
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           this.cachedPauseTime = this.timeline.rawTime;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                        §§goto(addr134);
                     }
                     else
                     {
                        §§push(this);
                        §§push(this.cachedStartTime);
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(this.timeline.rawTime);
                           if(!_loc2_)
                           {
                              §§push(§§pop() - this.cachedPauseTime);
                           }
                           §§push(§§pop() + §§pop());
                        }
                        §§pop().cachedStartTime = §§pop();
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr211);
                  }
                  addr169:
                  §§push(!§§pop());
                  if(_loc3_)
                  {
                     §§goto(addr172);
                  }
                  §§goto(addr176);
               }
               this.cachedPauseTime = NaN;
               if(_loc3_)
               {
                  §§goto(addr129);
               }
               §§goto(addr199);
            }
         }
         §§push(param1);
         if(_loc3_)
         {
            §§goto(addr169);
         }
         §§goto(addr172);
      }
      
      public function kill() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            setEnabled(false,false);
         }
      }
      
      public function set totalTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            setTotalTime(param1,false);
         }
      }
      
      public function get currentTime() : Number
      {
         return this.cachedTime;
      }
      
      protected function setTotalTime(param1:Number, param2:Boolean = false) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:* = NaN;
         var _loc4_:* = NaN;
         if(!(_loc5_ && Boolean(this)))
         {
            §§push(this.timeline);
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr270);
            }
            addr66:
            §§push(Number(§§pop().cachedTotalTime));
            if(_loc6_)
            {
               §§goto(addr256);
            }
            addr117:
            §§push(§§pop());
            if(!_loc5_)
            {
               §§goto(addr145);
            }
            §§goto(addr256);
         }
         §§push(this.cachedPaused);
         if(!_loc5_)
         {
            if(§§pop())
            {
               if(_loc6_)
               {
                  §§push(this.cachedPauseTime);
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(§§pop());
                     if(_loc6_ || Boolean(param1))
                     {
                        addr256:
                        §§push(§§pop());
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           addr78:
                           _loc3_ = §§pop();
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              addr100:
                              §§push(this.cachedReversed);
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 addr95:
                                 if(§§pop())
                                 {
                                    if(_loc6_)
                                    {
                                    }
                                    addr226:
                                    if(!this.timeline.cacheIsDirty)
                                    {
                                       if(_loc6_ || Boolean(this))
                                       {
                                          setDirtyCache(false);
                                          if(_loc6_ || param2)
                                          {
                                          }
                                       }
                                       §§goto(addr270);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this);
                                    §§push(_loc3_);
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§push(param1);
                                       if(!(_loc5_ && Boolean(_loc3_)))
                                       {
                                          §§push(§§pop() / this.cachedTimeScale);
                                       }
                                       §§push(§§pop() - §§pop());
                                    }
                                    §§pop().cachedStartTime = §§pop();
                                    if(!(_loc5_ && Boolean(param1)))
                                    {
                                       §§goto(addr226);
                                    }
                                 }
                                 §§push(this.cachedTotalTime);
                              }
                              if(§§pop())
                              {
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§push(this.totalDuration);
                                    if(!(_loc6_ || Boolean(this)))
                                    {
                                       addr137:
                                       §§push(§§pop());
                                       if(!(_loc5_ && Boolean(_loc3_)))
                                       {
                                          addr145:
                                          §§push(§§pop());
                                          if(_loc6_ || param2)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 addr196:
                                 §§goto(addr226);
                              }
                              else
                              {
                                 §§push(this.cachedTotalDuration);
                                 if(_loc6_ || param2)
                                 {
                                    §§goto(addr137);
                                 }
                              }
                              _loc4_ = §§pop();
                              if(_loc6_)
                              {
                                 addr156:
                                 §§push(this);
                                 §§push(_loc3_);
                                 if(_loc6_ || Boolean(this))
                                 {
                                    §§push(_loc4_);
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       addr186:
                                       §§push(param1);
                                       if(!_loc5_)
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc6_ || param2)
                                          {
                                          }
                                          addr187:
                                          §§push(§§pop() - §§pop());
                                       }
                                       §§goto(addr187);
                                       §§push(§§pop() / §§pop());
                                    }
                                    §§goto(addr186);
                                    §§push(this.cachedTimeScale);
                                 }
                                 §§pop().cachedStartTime = §§pop();
                                 if(_loc5_ && param2)
                                 {
                                 }
                                 §§goto(addr270);
                              }
                              §§goto(addr196);
                           }
                           §§goto(addr100);
                           §§push(this.cacheIsDirty);
                        }
                        if(§§pop() != param1)
                        {
                           if(_loc6_ || Boolean(param1))
                           {
                              renderTime(param1,param2,false);
                           }
                        }
                        addr270:
                        return;
                     }
                     §§goto(addr117);
                  }
                  §§goto(addr78);
               }
               §§goto(addr156);
            }
            else
            {
               §§push(this.timeline);
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§goto(addr66);
               }
            }
            §§goto(addr226);
         }
         §§goto(addr95);
      }
      
      public function pause() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            this.paused = true;
         }
      }
      
      public function set totalDuration(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.duration = param1;
         }
      }
      
      public function get totalDuration() : Number
      {
         return this.cachedTotalDuration;
      }
      
      public function setEnabled(param1:Boolean, param2:Boolean = false) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this);
            §§push(param1);
            if(_loc3_ || param1)
            {
               §§push(!§§pop());
            }
            §§pop().gc = §§pop();
            if(_loc3_ || param2)
            {
               §§push(param1);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        this.active = Boolean(!this.cachedPaused && this.cachedTotalTime > 0 && this.cachedTotalTime < this.cachedTotalDuration);
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                     else
                     {
                        addr153:
                        §§push(param2);
                        if(_loc3_ || _loc3_)
                        {
                           addr187:
                           §§push(!§§pop());
                           if(!_loc4_)
                           {
                              addr165:
                              if(§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    §§pop();
                                    if(_loc4_)
                                    {
                                    }
                                    addr198:
                                    §§push(false);
                                 }
                              }
                           }
                           §§push(!§§pop());
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     addr190:
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr198);
                  }
                  else
                  {
                     this.active = false;
                     if(_loc3_)
                     {
                        §§goto(addr153);
                     }
                  }
                  addr195:
                  this.timeline.remove(this,true);
                  §§goto(addr198);
               }
               §§goto(addr199);
            }
            §§push(param2);
            if(_loc3_)
            {
               §§push(!§§pop());
               if(_loc3_)
               {
               }
               addr88:
               §§pop();
               if(!_loc4_)
               {
                  §§push(this.cachedOrphan);
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§pop());
                     if(!(_loc4_ && param2))
                     {
                        addr115:
                        if(§§pop())
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(this.timeline);
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(this);
                                 §§push(this.cachedStartTime);
                                 if(_loc3_)
                                 {
                                    §§push(§§pop() - _delay);
                                 }
                                 §§pop().insert(§§pop(),§§pop());
                                 if(_loc4_ && param1)
                                 {
                                 }
                              }
                              §§goto(addr195);
                           }
                        }
                     }
                     addr199:
                     return §§pop();
                  }
                  §§goto(addr190);
               }
               §§goto(addr198);
            }
            §§push(§§pop());
            if(!(_loc4_ && param1))
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr88);
                  }
                  §§goto(addr187);
               }
               §§goto(addr115);
            }
            else
            {
               §§goto(addr165);
            }
         }
         §§push(this.cachedOrphan);
         if(_loc3_ || param2)
         {
            §§goto(addr187);
         }
         §§goto(addr190);
      }
   }
}

