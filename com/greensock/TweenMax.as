package com.greensock
{
   import com.greensock.core.*;
   import com.greensock.events.TweenEvent;
   import com.greensock.plugins.*;
   import flash.display.*;
   import flash.events.*;
   import flash.utils.*;
   
   public class TweenMax extends TweenLite implements IEventDispatcher
   {
      private static var _overwriteMode:int;
      
      public static const version:Number = 11.69;
      
      public static var killDelayedCallsTo:Function;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         version = 11.69;
         if(_loc2_ || _loc1_)
         {
            §§push(§§findproperty(_overwriteMode));
            if(_loc2_)
            {
               addr58:
               if(!OverwriteManager.enabled)
               {
                  §§push(OverwriteManager.init(2));
                  if(!_loc1_)
                  {
                     addr57:
                     §§push(§§pop());
                  }
               }
               §§pop()._overwriteMode = §§pop();
               if(_loc1_ && TweenMax)
               {
               }
            }
            §§push(OverwriteManager.mode);
            if(!(_loc1_ && _loc2_))
            {
               §§push(§§pop());
               if(_loc2_)
               {
               }
            }
            else
            {
               §§goto(addr57);
            }
            §§goto(addr58);
         }
         §§goto(addr95);
      }
      
      public static var killTweensOf:Function = TweenLite.killTweensOf;
      
      if(!(_loc1_ && _loc1_))
      {
         killDelayedCallsTo = TweenLite.killTweensOf;
         if(_loc2_ || TweenMax)
         {
            §§goto(addr95);
         }
      }
      addr95:
      TweenPlugin.activate([AutoAlphaPlugin,EndArrayPlugin,FramePlugin,RemoveTintPlugin,TintPlugin,VisiblePlugin,VolumePlugin,BevelFilterPlugin,BezierPlugin,BezierThroughPlugin,BlurFilterPlugin,ColorMatrixFilterPlugin,ColorTransformPlugin,DropShadowFilterPlugin,FrameLabelPlugin,GlowFilterPlugin,HexColorsPlugin,RoundPropsPlugin,ShortRotationPlugin,{}]);
      
      protected var _cyclesComplete:int = 0;
      
      protected var _dispatcher:EventDispatcher;
      
      protected var _hasUpdateListener:Boolean;
      
      protected var _easeType:int;
      
      protected var _repeatDelay:Number = 0;
      
      public var yoyo:Boolean;
      
      protected var _easePower:int;
      
      protected var _repeat:int = 0;
      
      public function TweenMax(param1:Object, param2:Number, param3:Object)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            super(param1,param2,param3);
            if(_loc5_)
            {
               if(TweenLite.version < 11.2)
               {
                  if(!(_loc4_ && Boolean(param3)))
                  {
                     throw new Error("TweenMax error! Please update your TweenLite class or try deleting your ASO files. TweenMax requires a more recent version. Download updates at http://www.TweenMax.com.");
                  }
                  addr259:
                  §§push(param2 == 0);
                  if(!(_loc4_ && Boolean(param3)))
                  {
                     addr269:
                     §§push(§§pop());
                     if(!_loc4_)
                     {
                        addr293:
                        addr272:
                        if(§§pop())
                        {
                           if(_loc4_ && Boolean(param1))
                           {
                           }
                           addr328:
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              addr296:
                              _dispatcher.dispatchEvent(new TweenEvent(TweenEvent.UPDATE));
                              if(_loc5_ || Boolean(this))
                              {
                              }
                           }
                           addr309:
                           _dispatcher.dispatchEvent(new TweenEvent(TweenEvent.COMPLETE));
                           if(_loc5_ || Boolean(param1))
                           {
                           }
                           §§goto(addr367);
                        }
                        addr322:
                        §§push(Boolean(this.vars.timeScale));
                        if(_loc5_)
                        {
                           §§goto(addr328);
                        }
                        addr353:
                        if(!§§pop())
                        {
                           if(!(_loc4_ && Boolean(param2)))
                           {
                              addr362:
                              this.cachedTimeScale = this.vars.timeScale;
                           }
                        }
                        §§goto(addr367);
                     }
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                           §§pop();
                           if(_loc5_)
                           {
                              §§push(this.target is TweenCore);
                              if(_loc5_ || Boolean(param3))
                              {
                              }
                           }
                           addr367:
                           return;
                        }
                     }
                     §§goto(addr353);
                  }
                  §§pop();
                  if(_loc4_)
                  {
                  }
                  §§goto(addr309);
               }
               else
               {
                  this.yoyo = Boolean(this.vars.yoyo);
                  if(_loc5_ || Boolean(param3))
                  {
                     _repeat = uint(this.vars.repeat);
                     if(_loc5_)
                     {
                        §§push(§§findproperty(_repeatDelay));
                        if(!_loc4_)
                        {
                           addr86:
                           if(!this.vars.repeatDelay)
                           {
                              §§push(0);
                           }
                           §§pop()._repeatDelay = §§pop();
                           if(!(_loc4_ && Boolean(this)))
                           {
                              this.cacheIsDirty = true;
                              if(_loc5_ || Boolean(param1))
                              {
                              }
                           }
                           §§goto(addr362);
                        }
                        §§push(Number(this.vars.repeatDelay));
                        if(_loc4_)
                        {
                        }
                        §§goto(addr86);
                     }
                     §§goto(addr259);
                  }
                  §§push(Boolean(this.vars.onCompleteListener));
                  if(!(_loc4_ && Boolean(param3)))
                  {
                     §§push(§§pop());
                     if(_loc5_)
                     {
                        if(!§§pop())
                        {
                           if(!(_loc4_ && Boolean(param2)))
                           {
                              §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(Boolean(this.vars.onInitListener));
                                 if(_loc5_ || Boolean(param2))
                                 {
                                 }
                                 addr151:
                                 §§pop();
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr259);
                              }
                              §§goto(addr362);
                           }
                           addr160:
                           §§push(§§pop());
                           if(!(_loc4_ && Boolean(this)))
                           {
                              if(!§§pop())
                              {
                                 if(_loc5_ || Boolean(this))
                                 {
                                    §§pop();
                                    if(_loc5_)
                                    {
                                       §§push(Boolean(this.vars.onStartListener));
                                       if(_loc4_ && Boolean(param1))
                                       {
                                       }
                                       §§goto(addr293);
                                    }
                                    §§goto(addr362);
                                 }
                              }
                              §§push(§§pop());
                              if(_loc5_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc4_ && Boolean(param3))
                                    {
                                    }
                                    addr252:
                                    if(§§pop())
                                    {
                                       if(_loc5_)
                                       {
                                       }
                                       §§goto(addr309);
                                    }
                                    §§goto(addr322);
                                 }
                                 addr227:
                                 §§push(§§pop());
                                 if(_loc5_ || Boolean(param3))
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§pop();
                                          if(!_loc4_)
                                          {
                                             §§push(Boolean(this.vars.onReverseCompleteListener));
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                          §§goto(addr293);
                                       }
                                       §§goto(addr269);
                                    }
                                    §§goto(addr252);
                                 }
                                 §§goto(addr269);
                              }
                           }
                        }
                        §§push(§§pop());
                        if(!_loc4_)
                        {
                           if(!§§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§goto(addr151);
                              }
                              §§goto(addr293);
                           }
                           §§goto(addr160);
                        }
                        §§goto(addr269);
                     }
                     §§goto(addr272);
                  }
                  §§pop();
                  if(_loc5_ || Boolean(param2))
                  {
                     §§push(Boolean(this.vars.onRepeatListener));
                     if(_loc5_ || Boolean(param3))
                     {
                        §§goto(addr227);
                     }
                     §§goto(addr252);
                  }
               }
               §§push(_delay == 0);
               if(_loc4_ && Boolean(param2))
               {
               }
               §§goto(addr293);
            }
            §§push(Boolean(this.vars.onUpdateListener));
            if(!_loc4_)
            {
               §§goto(addr160);
            }
            §§goto(addr259);
         }
         initDispatcher();
         if(!_loc4_)
         {
            §§goto(addr259);
         }
         §§goto(addr296);
      }
      
      public static function set globalTimeScale(param1:Number) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_)
         {
            §§push(param1);
            if(_loc6_)
            {
               if(§§pop() == 0)
               {
                  if(!_loc5_)
                  {
                     §§push(0.0001);
                     if(_loc6_)
                     {
                     }
                     addr27:
                     param1 = §§pop();
                     if(_loc6_ || Boolean(param1))
                     {
                     }
                  }
                  addr41:
                  TweenLite.to({},0,{});
               }
               if(TweenLite.rootTimeline == null)
               {
                  if(_loc6_)
                  {
                     §§goto(addr41);
                  }
               }
            }
            §§goto(addr27);
            §§push(§§pop());
         }
         var _loc2_:SimpleTimeline = TweenLite.rootTimeline;
         §§push(getTimer() * 0.001);
         if(_loc6_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(!_loc5_)
         {
            §§push(_loc2_);
            §§push(_loc3_);
            if(_loc6_ || _loc3_)
            {
               §§push(_loc3_);
               if(_loc6_ || _loc3_)
               {
                  §§push(§§pop() - _loc2_.cachedStartTime);
                  if(_loc6_ || _loc3_)
                  {
                     §§push(§§pop() * _loc2_.cachedTimeScale);
                     if(_loc6_)
                     {
                     }
                  }
                  §§push(§§pop() / param1);
               }
               §§push(§§pop() - §§pop());
            }
            §§pop().cachedStartTime = §§pop();
         }
         _loc2_ = TweenLite.rootFramesTimeline;
         if(!(_loc5_ && Boolean(param1)))
         {
            _loc3_ = TweenLite.rootFrame;
            if(_loc6_)
            {
               §§push(_loc2_);
               §§push(_loc3_);
               if(_loc6_)
               {
                  §§push(_loc3_);
                  if(_loc6_ || TweenMax)
                  {
                     §§push(§§pop() - _loc2_.cachedStartTime);
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() * _loc2_.cachedTimeScale);
                        if(_loc6_ || Boolean(_loc3_))
                        {
                        }
                     }
                     §§push(§§pop() / param1);
                  }
                  §§push(§§pop() - §§pop());
               }
               §§pop().cachedStartTime = §§pop();
               if(_loc6_ || TweenMax)
               {
                  TweenLite.rootFramesTimeline.cachedTimeScale = TweenLite.rootTimeline.cachedTimeScale = param1;
               }
            }
         }
      }
      
      public static function fromTo(param1:Object, param2:Number, param3:Object, param4:Object) : TweenMax
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!_loc5_)
         {
            if(param4.isGSVars)
            {
               if(_loc6_)
               {
                  param4 = param4.vars;
               }
               addr44:
               param3 = param3.vars;
               param4.startAt = param3;
               if(!_loc5_)
               {
                  §§goto(addr53);
               }
            }
            if(param3.isGSVars)
            {
               if(_loc6_)
               {
                  §§goto(addr44);
               }
               §§goto(addr53);
            }
            §§goto(addr44);
         }
         param4.immediateRender = true;
         addr53:
         if(param3.immediateRender)
         {
            if(_loc6_)
            {
            }
         }
         return new TweenMax(param1,param2,param4);
      }
      
      public static function allFromTo(param1:Array, param2:Number, param3:Object, param4:Object, param5:Number = 0, param6:Function = null, param7:Array = null) : Array
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         if(!_loc8_)
         {
            if(param4.isGSVars)
            {
               if(_loc9_ || Boolean(param3))
               {
                  param4 = param4.vars;
               }
               §§goto(addr81);
            }
            if(param3.isGSVars)
            {
               if(!(_loc8_ && TweenMax))
               {
                  param3 = param3.vars;
               }
               addr78:
               param4.immediateRender = true;
               §§goto(addr81);
            }
            param4.startAt = param3;
            if(_loc9_ || Boolean(param3))
            {
            }
            §§goto(addr81);
         }
         if(param3.immediateRender)
         {
            if(!(_loc8_ && Boolean(param3)))
            {
               §§goto(addr78);
            }
         }
         addr81:
         return allTo(param1,param2,param4,param5,param6,param7);
      }
      
      public static function pauseAll(param1:Boolean = true, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || param1)
         {
            changePause(true,param1,param2);
         }
      }
      
      public static function getTweensOf(param1:Object) : Array
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc2_:Array = masterList[param1];
         var _loc3_:Array = [];
         if(_loc7_)
         {
            if(_loc2_)
            {
               if(_loc8_ && Boolean(_loc2_))
               {
               }
               addr63:
               while(true)
               {
                  §§push(_loc4_);
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(§§pop() - 1);
                     if(_loc7_ || TweenMax)
                     {
                     }
                     addr124:
                     if(§§pop() <= -1)
                     {
                        break;
                     }
                     if(!TweenLite(_loc2_[_loc4_]).gc)
                     {
                        if(!_loc8_)
                        {
                           var _loc6_:*;
                           _loc3_[_loc6_ = _loc5_++] = _loc2_[_loc4_];
                           if(_loc8_)
                           {
                              break;
                           }
                        }
                     }
                     continue;
                  }
                  §§push(§§pop());
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(§§pop());
                     if(_loc7_)
                     {
                     }
                     §§goto(addr124);
                  }
                  _loc4_ = §§pop();
                  §§goto(addr124);
               }
            }
            return _loc3_;
         }
         §§push(int(_loc2_.length));
         if(!(_loc8_ && TweenMax))
         {
            _loc4_ = §§pop();
            if(_loc7_ || Boolean(param1))
            {
               §§push(0);
            }
            §§goto(addr63);
         }
         _loc5_ = §§pop();
         §§goto(addr63);
      }
      
      public static function get globalTimeScale() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§goto(addr29);
         }
         §§push(1);
         if(_loc2_)
         {
         }
         addr29:
         if(TweenLite.rootTimeline != null)
         {
            §§push(TweenLite.rootTimeline.cachedTimeScale);
         }
         return §§pop();
      }
      
      public static function killChildTweensOf(param1:DisplayObjectContainer, param2:Boolean = false) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:Object = null;
         var _loc5_:DisplayObjectContainer = null;
         var _loc3_:Array = getAllTweens();
         var _loc6_:* = int(_loc3_.length);
         loop0:
         while(true)
         {
            §§push(_loc6_);
            if(_loc7_ || param2)
            {
               §§push(§§pop() - 1);
               if(!(_loc8_ && param2))
               {
                  §§push(§§pop());
                  if(_loc7_)
                  {
                     §§push(§§pop());
                     if(_loc8_)
                     {
                     }
                     addr126:
                     if(§§pop() <= §§pop())
                     {
                        break;
                     }
                     _loc4_ = _loc3_[_loc6_].target;
                     if(!(_loc4_ is DisplayObject))
                     {
                        continue;
                     }
                     _loc5_ = _loc4_.parent;
                     if(_loc7_)
                     {
                        loop1:
                        while(_loc5_)
                        {
                           if(_loc5_ == param1)
                           {
                              if(!_loc7_)
                              {
                                 break;
                              }
                           }
                           while(true)
                           {
                              _loc5_ = _loc5_.parent;
                              continue loop1;
                           }
                        }
                        continue;
                     }
                     while(true)
                     {
                        if(param2)
                        {
                           if(_loc8_ && TweenMax)
                           {
                              continue loop0;
                           }
                           _loc3_[_loc6_].complete(false);
                           if(!_loc7_)
                           {
                              continue loop0;
                           }
                        }
                        else
                        {
                           _loc3_[_loc6_].setEnabled(false,false);
                           if(!(_loc7_ || param2))
                           {
                              continue loop0;
                           }
                        }
                        §§goto(addr89);
                     }
                  }
                  _loc6_ = §§pop();
               }
            }
            §§goto(addr126);
         }
      }
      
      public static function delayedCall(param1:Number, param2:Function, param3:Array = null, param4:Boolean = false) : TweenMax
      {
         return new TweenMax(param2,0,{
            "delay":param1,
            "onComplete":param2,
            "onCompleteParams":param3,
            "immediateRender":false,
            "useFrames":param4,
            "overwrite":0
         });
      }
      
      public static function isTweening(param1:Object) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:TweenLite = null;
         var _loc2_:Array = getTweensOf(param1);
         var _loc3_:* = int(_loc2_.length);
         while(true)
         {
            §§push(_loc3_);
            if(_loc5_ || Boolean(param1))
            {
               §§push(§§pop() - 1);
               if(_loc5_ || TweenMax)
               {
                  §§push(§§pop());
                  if(!_loc6_)
                  {
                     §§push(§§pop());
                     if(!_loc6_)
                     {
                        _loc3_ = §§pop();
                     }
                  }
                  addr135:
                  if(§§pop() <= §§pop())
                  {
                     return false;
                  }
                  _loc4_ = _loc2_[_loc3_];
                  §§push(_loc4_.active);
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     §§push(§§pop());
                     if(!_loc6_)
                     {
                        if(!§§pop())
                        {
                           if(_loc5_ || Boolean(_loc3_))
                           {
                              §§pop();
                              if(_loc6_)
                              {
                                 continue;
                              }
                              §§push(_loc4_.cachedStartTime == _loc4_.timeline.cachedTime);
                              if(_loc6_ && Boolean(param1))
                              {
                              }
                           }
                           break;
                        }
                        addr99:
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              addr102:
                              §§push(true);
                              break;
                           }
                        }
                        continue;
                     }
                     addr77:
                     if(§§pop())
                     {
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§pop();
                           if(!_loc6_)
                           {
                              §§push(_loc4_.timeline.active);
                              if(_loc6_ && Boolean(param1))
                              {
                              }
                              break;
                           }
                           §§goto(addr102);
                        }
                        break;
                     }
                     §§goto(addr99);
                  }
                  §§goto(addr77);
                  §§push(§§pop());
               }
            }
            §§goto(addr135);
         }
         return §§pop();
      }
      
      public static function killAll(param1:Boolean = false, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc5_:* = false;
         var _loc4_:Array = getAllTweens();
         var _loc6_:* = int(_loc4_.length);
         while(true)
         {
            §§push(_loc6_);
            if(!_loc7_)
            {
               §§push(§§pop() - 1);
               if(_loc7_ && param3)
               {
               }
               addr164:
               if(§§pop() > -1)
               {
                  §§push(_loc4_[_loc6_].target == _loc4_[_loc6_].vars.onComplete);
                  if(!_loc7_)
                  {
                     §§push(§§pop());
                     if(_loc8_)
                     {
                        _loc5_ = §§pop();
                        if(!_loc7_)
                        {
                           §§push(param3);
                           if(!_loc7_)
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc8_)
                              {
                                 §§push(§§pop());
                                 if(_loc8_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc8_ || param1)
                                       {
                                       }
                                    }
                                 }
                              }
                              addr101:
                              if(§§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    addr104:
                                    if(param1)
                                    {
                                       if(_loc8_ || TweenMax)
                                       {
                                          _loc4_[_loc6_].complete(false);
                                          if(!(_loc8_ || param1))
                                          {
                                             break;
                                          }
                                       }
                                       break;
                                    }
                                    _loc4_[_loc6_].setEnabled(false,false);
                                    if(_loc7_)
                                    {
                                       break;
                                    }
                                    continue;
                                 }
                              }
                              continue;
                           }
                        }
                        §§pop();
                        if(!(_loc7_ && param3))
                        {
                           §§push(_loc5_);
                           if(!(_loc7_ && param3))
                           {
                              §§push(param2);
                           }
                           §§goto(addr101);
                        }
                        §§goto(addr104);
                     }
                     §§push(§§pop() == §§pop());
                     if(_loc8_ || param2)
                     {
                     }
                     §§goto(addr104);
                  }
                  §§push(!§§pop());
                  if(!(_loc7_ && param1))
                  {
                     §§goto(addr101);
                  }
                  §§goto(addr104);
               }
               break;
            }
            §§push(§§pop());
            if(!_loc7_)
            {
               §§push(§§pop());
               if(_loc8_ || param1)
               {
                  _loc6_ = §§pop();
                  §§goto(addr164);
               }
            }
            §§goto(addr164);
         }
      }
      
      private static function changePause(param1:Boolean, param2:Boolean = true, param3:Boolean = false) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc5_:* = false;
         var _loc4_:Array = getAllTweens();
         var _loc6_:* = int(_loc4_.length);
         while(true)
         {
            §§push(_loc6_);
            if(!(_loc8_ && TweenMax))
            {
               §§push(§§pop() - 1);
               if(_loc8_ && param3)
               {
               }
               addr160:
               if(§§pop() > -1)
               {
                  §§push(TweenLite(_loc4_[_loc6_]).target == TweenLite(_loc4_[_loc6_]).vars.onComplete);
                  if(_loc7_ || param2)
                  {
                     §§push(§§pop());
                     if(!_loc8_)
                     {
                        _loc5_ = §§pop();
                        if(_loc8_ && param2)
                        {
                        }
                        addr63:
                        §§push(§§pop());
                        if(_loc8_)
                        {
                        }
                        addr93:
                        §§push(§§pop() == §§pop());
                        if(_loc7_)
                        {
                           addr96:
                           §§push(!§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc8_ && param2)
                           {
                              break;
                           }
                           TweenCore(_loc4_[_loc6_]).paused = param1;
                           if(!(_loc7_ || param2))
                           {
                              break;
                           }
                        }
                        continue;
                     }
                     if(!§§pop())
                     {
                        if(!(_loc8_ && param1))
                        {
                           §§pop();
                           if(_loc8_)
                           {
                              continue;
                           }
                           §§push(_loc5_);
                           if(!(_loc8_ && param2))
                           {
                              §§goto(addr93);
                              §§push(param2);
                           }
                        }
                        §§goto(addr96);
                     }
                     §§goto(addr93);
                  }
                  §§push(param3);
                  if(_loc7_)
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc8_)
                     {
                     }
                  }
                  §§goto(addr63);
               }
               break;
            }
            §§push(§§pop());
            if(!(_loc8_ && param3))
            {
               §§push(§§pop());
               if(_loc8_ && param1)
               {
               }
               §§goto(addr160);
            }
            _loc6_ = §§pop();
            §§goto(addr160);
         }
      }
      
      public static function from(param1:Object, param2:Number, param3:Object) : TweenMax
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            if(param3.isGSVars)
            {
               if(_loc5_ || Boolean(param1))
               {
               }
               addr60:
               param3.immediateRender = true;
               §§goto(addr63);
            }
            param3.runBackwards = true;
            addr37:
            if(!(_loc4_ && Boolean(param1)))
            {
               if(!("immediateRender" in param3))
               {
                  if(_loc5_)
                  {
                  }
               }
               addr63:
               return new TweenMax(param1,param2,param3);
            }
            §§goto(addr60);
         }
         param3 = param3.vars;
         §§goto(addr37);
      }
      
      public static function allFrom(param1:Array, param2:Number, param3:Object, param4:Number = 0, param5:Function = null, param6:Array = null) : Array
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         if(_loc8_)
         {
            if(param3.isGSVars)
            {
               if(!_loc7_)
               {
                  param3 = param3.vars;
               }
            }
            param3.runBackwards = true;
            if(_loc8_)
            {
               if(!("immediateRender" in param3))
               {
                  if(_loc8_)
                  {
                  }
               }
            }
            param3.immediateRender = true;
         }
         return allTo(param1,param2,param3,param4,param5,param6);
      }
      
      public static function getAllTweens() : Array
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc4_:Array = null;
         var _loc5_:* = 0;
         var _loc1_:Dictionary = masterList;
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         loop0:
         for each(_loc4_ in _loc1_)
         {
            §§push(int(_loc4_.length));
            if(!(_loc10_ && TweenMax))
            {
               _loc5_ = §§pop();
               if(!_loc10_)
               {
                  loop1:
                  while(true)
                  {
                     §§push(_loc5_);
                     if(_loc9_ || Boolean(_loc3_))
                     {
                     }
                     addr104:
                     while(true)
                     {
                        §§push(§§pop());
                        if(_loc9_ || Boolean(_loc1_))
                        {
                           §§push(§§pop());
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              _loc5_ = §§pop();
                              while(true)
                              {
                                 §§push(-1);
                              }
                              addr128:
                           }
                        }
                        while(true)
                        {
                           if(§§pop() <= §§pop())
                           {
                              break loop1;
                           }
                           if(TweenLite(_loc4_[_loc5_]).gc)
                           {
                              continue loop1;
                           }
                           if(_loc10_ && Boolean(_loc2_))
                           {
                              continue loop1;
                           }
                        }
                     }
                  }
                  continue;
                  addr88:
               }
               while(true)
               {
                  var _loc8_:*;
                  _loc3_[_loc8_ = _loc2_++] = _loc4_[_loc5_];
                  if(_loc10_)
                  {
                     continue loop0;
                  }
                  §§goto(addr88);
               }
            }
            while(true)
            {
               §§push(§§pop() - 1);
               if(!(_loc10_ && Boolean(_loc2_)))
               {
                  §§goto(addr104);
               }
               §§goto(addr128);
            }
         }
         return _loc3_;
      }
      
      public static function resumeAll(param1:Boolean = true, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            changePause(false,param1,param2);
         }
      }
      
      public static function to(param1:Object, param2:Number, param3:Object) : TweenMax
      {
         return new TweenMax(param1,param2,param3);
      }
      
      public static function allTo(param1:Array, param2:Number, param3:Object, param4:Number = 0, param5:Function = null, param6:Array = null) : Array
      {
         var targets:Array;
         var onCompleteAll:Function;
         var duration:Number;
         var onCompleteProxy:Function;
         var lastIndex:int;
         var a:Array;
         var curDelay:Number;
         var i:int;
         var vars:Object;
         var stagger:Number;
         var onCompleteAllParams:Array;
         var p:String;
         var varsDup:Object;
         var onCompleteParamsProxy:Array;
         var l:int;
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc11_ && Boolean(param1)))
         {
            §§push(0);
            if(!(_loc11_ && Boolean(param3)))
            {
               §§pop().§§slot[7] = §§pop();
               if(!_loc11_)
               {
                  §§push(§§newactivation());
                  if(!(_loc11_ && TweenMax))
                  {
                     §§push(null);
                     if(!_loc11_)
                     {
                        §§pop().§§slot[8] = §§pop();
                        addr94:
                        if(!(_loc11_ && Boolean(param2)))
                        {
                           §§push(§§newactivation());
                           if(_loc10_)
                           {
                              §§push(null);
                              if(_loc10_)
                              {
                              }
                              addr82:
                              §§pop().§§slot[13] = §§pop();
                              if(_loc10_)
                              {
                                 addr86:
                                 §§push(§§newactivation());
                                 if(_loc11_)
                                 {
                                 }
                              }
                           }
                           addr221:
                           §§pop().§§slot[11] = [];
                           if(_loc10_ || Boolean(param2))
                           {
                              §§push(§§newactivation());
                              if(!_loc11_)
                              {
                                 addr234:
                                 if(§§pop().§§slot[3].isGSVars)
                                 {
                                    addr307:
                                    if(_loc10_ || Boolean(param3))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc10_ || Boolean(param1))
                                       {
                                          addr252:
                                          §§push(§§newactivation());
                                          if(_loc10_)
                                          {
                                             addr255:
                                             §§pop().§§slot[3] = §§pop().§§slot[3].vars;
                                             if(_loc11_)
                                             {
                                             }
                                             addr331:
                                             §§push(§§newactivation());
                                             if(!_loc11_)
                                             {
                                                addr334:
                                                §§push(§§newactivation());
                                                if(!_loc11_)
                                                {
                                                   §§pop().§§slot[14] = §§pop().§§slot[3].onCompleteParams;
                                                   addr365:
                                                   if(_loc10_)
                                                   {
                                                      addr343:
                                                      §§push(§§newactivation());
                                                      if(!_loc11_)
                                                      {
                                                         addr346:
                                                         §§push(§§newactivation());
                                                      }
                                                   }
                                                   loop0:
                                                   while(true)
                                                   {
                                                      §§push(§§newactivation());
                                                      if(!_loc11_)
                                                      {
                                                         loop1:
                                                         while(true)
                                                         {
                                                            §§push(§§pop().§§slot[7]);
                                                            loop2:
                                                            while(true)
                                                            {
                                                               §§push(§§newactivation());
                                                               loop3:
                                                               while(true)
                                                               {
                                                                  §§push(§§pop().§§slot[10]);
                                                                  while(§§pop() < §§pop())
                                                                  {
                                                                     §§push(§§newactivation());
                                                                     if(!(_loc11_ && TweenMax))
                                                                     {
                                                                        §§pop().§§slot[8] = {};
                                                                        if(_loc10_ || TweenMax)
                                                                        {
                                                                           §§push(0);
                                                                           if(!_loc10_)
                                                                           {
                                                                              continue loop2;
                                                                           }
                                                                           var _loc8_:* = §§pop();
                                                                           if(!(_loc11_ && TweenMax))
                                                                           {
                                                                              var _loc9_:* = vars;
                                                                              if(_loc11_)
                                                                              {
                                                                              }
                                                                              while(§§hasnext(_loc9_,_loc8_))
                                                                              {
                                                                                 §§push(§§newactivation());
                                                                                 if(!(_loc11_ && Boolean(param2)))
                                                                                 {
                                                                                    §§pop().§§slot[9] = §§nextname(_loc8_,_loc9_);
                                                                                    if(_loc11_ && Boolean(param3))
                                                                                    {
                                                                                       continue;
                                                                                    }
                                                                                    §§push(§§newactivation());
                                                                                 }
                                                                                 §§pop().§§slot[8][p] = vars[p];
                                                                              }
                                                                           }
                                                                           if(!(_loc11_ && TweenMax))
                                                                           {
                                                                              §§push(§§newactivation());
                                                                              if(!_loc11_)
                                                                              {
                                                                                 §§pop().§§slot[8].delay = curDelay;
                                                                                 if(!_loc11_)
                                                                                 {
                                                                                    §§push(§§newactivation());
                                                                                    if(!(_loc11_ && Boolean(param2)))
                                                                                    {
                                                                                       §§push(§§pop().§§slot[7]);
                                                                                       if(!(_loc10_ || Boolean(param2)))
                                                                                       {
                                                                                          continue loop2;
                                                                                       }
                                                                                       §§push(§§newactivation());
                                                                                       if(!(_loc10_ || Boolean(param2)))
                                                                                       {
                                                                                          continue loop3;
                                                                                       }
                                                                                       §§push(§§pop().§§slot[15]);
                                                                                       if(!_loc10_)
                                                                                       {
                                                                                          continue;
                                                                                       }
                                                                                       §§push(§§pop() == §§pop());
                                                                                       if(!_loc11_)
                                                                                       {
                                                                                          if(§§pop())
                                                                                          {
                                                                                             if(_loc10_)
                                                                                             {
                                                                                                §§pop();
                                                                                                if(!(_loc11_ && Boolean(param1)))
                                                                                                {
                                                                                                   §§push(§§newactivation());
                                                                                                   if(_loc10_)
                                                                                                   {
                                                                                                      §§push(§§pop().§§slot[5] == null);
                                                                                                      if(_loc10_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                   addr611:
                                                                                                   §§push(i);
                                                                                                   if(_loc10_)
                                                                                                   {
                                                                                                      addr624:
                                                                                                      §§push(int(§§pop() + 1));
                                                                                                   }
                                                                                                   §§pop().§§slot[7] = §§pop();
                                                                                                   if(_loc11_ && TweenMax)
                                                                                                   {
                                                                                                      break;
                                                                                                   }
                                                                                                }
                                                                                                continue loop0;
                                                                                             }
                                                                                          }
                                                                                          addr505:
                                                                                          if(§§pop())
                                                                                          {
                                                                                             if(!(_loc11_ && Boolean(param1)))
                                                                                             {
                                                                                                §§push(§§newactivation());
                                                                                                if(_loc10_ || Boolean(param3))
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr611);
                                                                                             }
                                                                                          }
                                                                                          §§push(§§newactivation());
                                                                                          if(_loc10_ || Boolean(param1))
                                                                                          {
                                                                                             §§push(§§pop().§§slot[11]);
                                                                                             if(_loc10_ || Boolean(param2))
                                                                                             {
                                                                                                §§pop()[i] = new TweenMax(targets[i],duration,varsDup);
                                                                                                if(_loc10_ || TweenMax)
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr642);
                                                                                          }
                                                                                          §§goto(addr611);
                                                                                       }
                                                                                       §§goto(addr505);
                                                                                       §§push(!§§pop());
                                                                                    }
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr603:
                                                                           §§push(§§newactivation());
                                                                           if(!(_loc11_ && Boolean(param2)))
                                                                           {
                                                                              §§goto(addr611);
                                                                           }
                                                                        }
                                                                        §§push(§§newactivation());
                                                                        if(_loc11_)
                                                                        {
                                                                           continue loop1;
                                                                        }
                                                                        §§push(§§newactivation());
                                                                        if(!(_loc11_ && Boolean(param1)))
                                                                        {
                                                                           §§push(§§pop().§§slot[12]);
                                                                           if(!(_loc11_ && Boolean(param2)))
                                                                           {
                                                                              §§push(§§pop() + stagger);
                                                                              if(_loc10_)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(_loc11_ && Boolean(param3))
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§pop().§§slot[12] = §§pop();
                                                                              if(_loc11_)
                                                                              {
                                                                                 continue loop0;
                                                                              }
                                                                              §§goto(addr603);
                                                                           }
                                                                           §§goto(addr624);
                                                                        }
                                                                        §§goto(addr611);
                                                                     }
                                                                     §§pop().§§slot[8].onComplete = function():void
                                                                     {
                                                                        if(onCompleteProxy != null)
                                                                        {
                                                                           onCompleteProxy.apply(null,onCompleteParamsProxy);
                                                                        }
                                                                        onCompleteAll.apply(null,onCompleteAllParams);
                                                                     };
                                                                     if(_loc10_ || Boolean(param2))
                                                                     {
                                                                        §§goto(addr505);
                                                                     }
                                                                  }
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr642:
                                                      return §§pop();
                                                   }
                                                }
                                                addr347:
                                                §§push(§§pop().§§slot[10]);
                                                if(_loc10_)
                                                {
                                                }
                                                addr364:
                                                §§pop().§§slot[7] = §§pop();
                                                §§goto(addr365);
                                             }
                                          }
                                          addr325:
                                          §§pop().§§slot[13] = §§pop().§§slot[3].onComplete;
                                          if(_loc10_)
                                          {
                                             §§goto(addr331);
                                          }
                                          §§goto(addr343);
                                       }
                                       addr363:
                                       §§goto(addr364);
                                       §§push(0);
                                    }
                                    §§push(§§newactivation());
                                    if(_loc11_ && Boolean(param3))
                                    {
                                    }
                                    §§goto(addr334);
                                 }
                                 §§push(§§newactivation());
                                 if(_loc10_ || TweenMax)
                                 {
                                    if("delay" in vars)
                                    {
                                       if(!(_loc11_ && Boolean(param1)))
                                       {
                                          §§push(Number(vars.delay));
                                          if(!(_loc11_ && Boolean(param2)))
                                          {
                                             addr301:
                                             §§push(§§pop());
                                             if(_loc10_)
                                             {
                                                addr304:
                                                §§pop().§§slot[12] = §§pop();
                                                if(!_loc11_)
                                                {
                                                   §§goto(addr307);
                                                }
                                                §§goto(addr343);
                                             }
                                          }
                                          addr351:
                                          §§push(§§pop());
                                          if(_loc11_ && TweenMax)
                                          {
                                          }
                                          §§goto(addr334);
                                       }
                                       §§goto(addr346);
                                    }
                                    else
                                    {
                                       §§push(0);
                                       if(!_loc11_)
                                       {
                                          §§push(§§pop());
                                          if(_loc10_)
                                          {
                                             §§goto(addr301);
                                          }
                                          §§goto(addr304);
                                       }
                                    }
                                    §§pop().§§slot[15] = §§pop();
                                    if(_loc11_)
                                    {
                                    }
                                    §§goto(addr365);
                                 }
                              }
                              §§push(§§newactivation());
                              if(_loc10_)
                              {
                                 §§goto(addr325);
                              }
                              §§goto(addr347);
                           }
                           §§goto(addr363);
                           §§push(§§newactivation());
                        }
                        §§push(§§newactivation());
                        if(_loc11_ && Boolean(param2))
                        {
                        }
                        §§goto(addr334);
                     }
                     §§pop().§§slot[9] = §§pop();
                     if(!(_loc11_ && TweenMax))
                     {
                        §§push(§§newactivation());
                        if(!(_loc11_ && Boolean(param2)))
                        {
                           §§push(null);
                           if(!_loc11_)
                           {
                              §§goto(addr82);
                           }
                           addr90:
                           §§pop().§§slot[14] = §§pop();
                           if(_loc10_)
                           {
                              §§goto(addr94);
                           }
                           addr213:
                           §§push(§§newactivation());
                           if(!(_loc11_ && Boolean(param1)))
                           {
                              §§goto(addr221);
                           }
                        }
                        §§goto(addr234);
                     }
                     §§goto(addr86);
                  }
                  §§push(param1);
                  if(!_loc11_)
                  {
                     §§pop().§§slot[1] = §§pop();
                     if(_loc10_ || Boolean(param1))
                     {
                        §§push(§§newactivation());
                        if(!_loc11_)
                        {
                           §§push(param2);
                           if(!(_loc11_ && Boolean(param2)))
                           {
                              §§pop().§§slot[2] = §§pop();
                              if(_loc11_)
                              {
                              }
                              addr163:
                              §§push(§§newactivation());
                              if(_loc11_ && Boolean(param2))
                              {
                              }
                              §§goto(addr252);
                           }
                           §§goto(addr351);
                        }
                        §§pop().§§slot[5] = param5;
                        if(!_loc11_)
                        {
                           §§push(§§newactivation());
                           if(_loc10_ || TweenMax)
                           {
                              §§push(param6);
                              if(_loc10_)
                              {
                              }
                              addr206:
                              §§push(int(§§pop().length));
                              if(_loc10_)
                              {
                                 §§pop().§§slot[10] = §§pop();
                                 if(!_loc11_)
                                 {
                                    §§goto(addr213);
                                 }
                                 §§goto(addr365);
                              }
                           }
                           §§goto(addr252);
                        }
                        §§goto(addr331);
                     }
                     addr144:
                     §§push(§§newactivation());
                     if(!_loc11_)
                     {
                        §§push(param4);
                        if(!(_loc11_ && Boolean(param3)))
                        {
                           §§pop().§§slot[4] = §§pop();
                           if(!(_loc11_ && Boolean(param2)))
                           {
                              §§goto(addr163);
                           }
                           §§goto(addr365);
                        }
                        §§goto(addr351);
                     }
                     §§goto(addr234);
                  }
                  §§pop().§§slot[6] = §§pop();
                  if(_loc10_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc11_ && Boolean(param3)))
                     {
                        §§push(§§newactivation());
                        if(!(_loc11_ && Boolean(param1)))
                        {
                           §§goto(addr206);
                           §§push(§§pop().§§slot[1]);
                        }
                        §§goto(addr255);
                     }
                     §§goto(addr221);
                  }
                  §§goto(addr213);
               }
               §§push(§§newactivation());
               if(!(_loc11_ && Boolean(param2)))
               {
                  §§pop().§§slot[3] = param3;
                  if(_loc10_ || Boolean(param2))
                  {
                     §§goto(addr144);
                  }
                  §§goto(addr365);
               }
               §§goto(addr221);
            }
            §§goto(addr351);
            §§push(§§pop() - 1);
         }
         §§goto(addr90);
         §§push(null);
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§goto(addr31);
         }
         §§push(false);
         if(_loc2_ || Boolean(this))
         {
         }
         addr31:
         if(_dispatcher != null)
         {
            §§push(_dispatcher.dispatchEvent(param1));
         }
         return §§pop();
      }
      
      public function set timeScale(param1:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1);
            if(_loc3_)
            {
               if(§§pop() == 0)
               {
                  if(_loc3_)
                  {
                     §§push(0.0001);
                     if(_loc4_)
                     {
                     }
                     addr33:
                     param1 = §§pop();
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
               }
               §§push(Boolean(this.cachedPauseTime));
               if(_loc3_ || _loc2_)
               {
                  if(!§§pop())
                  {
                     if(_loc3_)
                     {
                        §§pop();
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr75);
                     }
                  }
               }
               §§goto(addr74);
            }
            §§push(§§pop());
            if(_loc3_ || _loc2_)
            {
               §§goto(addr33);
            }
            §§goto(addr75);
         }
         addr74:
         if(§§pop())
         {
            addr75:
            §§goto(addr93);
         }
         else
         {
            §§push(this.timeline.cachedTotalTime);
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr92);
            }
         }
         addr93:
         §§push(this.cachedPauseTime);
         if(!_loc4_)
         {
            addr92:
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc3_)
         {
            §§push(this);
            §§push(_loc2_);
            if(!(_loc4_ && _loc3_))
            {
               §§push(_loc2_);
               if(!_loc4_)
               {
                  §§push(§§pop() - this.cachedStartTime);
                  if(_loc3_)
                  {
                     §§push(§§pop() * this.cachedTimeScale);
                     if(_loc4_)
                     {
                     }
                     addr127:
                     §§push(§§pop() - §§pop());
                  }
               }
               §§goto(addr127);
               §§push(§§pop() / param1);
            }
            §§pop().cachedStartTime = §§pop();
            if(_loc3_ || Boolean(this))
            {
               this.cachedTimeScale = param1;
               if(_loc3_)
               {
               }
            }
            §§goto(addr144);
         }
         setDirtyCache(false);
         addr144:
         this.cachedPauseTime == 0;
      }
      
      override public function renderTime(param1:Number, param2:Boolean = false, param3:Boolean = false) : void
      {
         /*
          * Decompilatie fout
          * Timeout (1 minuut) werd bereikt
          * Aantal instructies: 1957
          */
         throw new flash.errors.IllegalOperationError("Niet gedecompileerd vanwege timeout");
      }
      
      override public function set totalDuration(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(_repeat == -1)
            {
               if(_loc3_)
               {
                  return;
               }
            }
            §§goto(addr72);
         }
         §§push(this);
         §§push(param1);
         if(_loc3_)
         {
            addr68:
            §§push(_repeat);
            if(_loc3_ || Boolean(this))
            {
               §§push(§§pop() * _repeatDelay);
               if(_loc3_)
               {
                  §§push(§§pop() - §§pop());
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr71);
               }
               addr70:
               addr71:
               §§pop().duration = §§pop();
               addr72:
               return;
               §§push(§§pop() / §§pop());
            }
            §§goto(addr70);
            §§push(§§pop() + 1);
         }
         §§goto(addr68);
         §§push(_repeat);
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_ || Boolean(param1))
         {
            if(_dispatcher == null)
            {
               if(!_loc6_)
               {
                  initDispatcher();
                  if(_loc6_)
                  {
                  }
               }
               §§goto(addr55);
            }
         }
         if(param1 == TweenEvent.UPDATE)
         {
            if(_loc7_ || param3)
            {
               §§goto(addr55);
            }
            addr55:
            _hasUpdateListener = true;
            if(_loc7_)
            {
               addr60:
               _dispatcher.addEventListener(param1,param2,param3,param4,param5);
            }
            return;
         }
         §§goto(addr60);
      }
      
      override protected function init() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TweenMax = null;
         if(_loc3_)
         {
            if(this.vars.startAt)
            {
               if(_loc3_)
               {
                  this.vars.startAt.overwrite = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     this.vars.startAt.immediateRender = true;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr95);
                  }
                  addr78:
                  super.init();
                  if(!_loc2_)
                  {
                     addr82:
                     if(_ease in fastEaseLookup)
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr95);
                        }
                     }
                  }
                  §§goto(addr95);
               }
               _easePower = fastEaseLookup[_ease][1];
               addr95:
               _easeType = fastEaseLookup[_ease][0];
               if(_loc2_ && _loc2_)
               {
               }
               return;
            }
            addr61:
            if(_dispatcher)
            {
               if(_loc3_ || Boolean(this))
               {
                  _dispatcher.dispatchEvent(new TweenEvent(TweenEvent.INIT));
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr78);
         }
         _loc1_ = new TweenMax(this.target,0,this.vars.startAt);
         §§goto(addr61);
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            if(_dispatcher)
            {
               if(_loc5_ || Boolean(param2))
               {
               }
            }
            §§goto(addr30);
         }
         _dispatcher.removeEventListener(param1,param2,param3);
         addr30:
      }
      
      public function setDestination(param1:String, param2:*, param3:Boolean = true) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:Object = {};
         _loc4_[param1] = param2;
         if(!(_loc5_ && param2))
         {
            updateTo(_loc4_,!param3);
         }
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr31);
         }
         §§push(false);
         if(_loc3_)
         {
         }
         addr31:
         if(_dispatcher != null)
         {
            §§push(_dispatcher.willTrigger(param1));
         }
         return §§pop();
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§goto(addr27);
         }
         §§push(false);
         if(_loc2_)
         {
         }
         addr27:
         if(_dispatcher != null)
         {
            §§push(_dispatcher.hasEventListener(param1));
         }
         return §§pop();
      }
      
      protected function initDispatcher() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(_dispatcher == null)
            {
               if(!_loc2_)
               {
                  _dispatcher = new EventDispatcher(this);
                  if(_loc2_)
                  {
                  }
                  addr52:
                  _dispatcher.addEventListener(TweenEvent.INIT,this.vars.onInitListener,false,0,true);
                  if(_loc1_ || _loc2_)
                  {
                     addr69:
                     §§push(this.vars.onStartListener is Function);
                     if(_loc1_)
                     {
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              _dispatcher.addEventListener(TweenEvent.START,this.vars.onStartListener,false,0,true);
                              if(_loc1_)
                              {
                              }
                           }
                           §§goto(addr224);
                        }
                        §§push(this.vars.onUpdateListener is Function);
                        if(!(_loc2_ && _loc1_))
                        {
                           if(§§pop())
                           {
                              if(!(_loc2_ && _loc2_))
                              {
                                 _dispatcher.addEventListener(TweenEvent.UPDATE,this.vars.onUpdateListener,false,0,true);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    _hasUpdateListener = true;
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 addr201:
                                 if(this.vars.onReverseCompleteListener is Function)
                                 {
                                    if(_loc1_ || _loc1_)
                                    {
                                       addr214:
                                       _dispatcher.addEventListener(TweenEvent.REVERSE_COMPLETE,this.vars.onReverseCompleteListener,false,0,true);
                                    }
                                 }
                              }
                              §§goto(addr224);
                           }
                           §§push(this.vars.onCompleteListener is Function);
                           if(_loc1_)
                           {
                           }
                        }
                        addr174:
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr201);
                     }
                     addr147:
                     if(§§pop())
                     {
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     addr167:
                     §§push(this.vars.onRepeatListener is Function);
                     if(!_loc2_)
                     {
                        §§goto(addr174);
                     }
                     §§goto(addr201);
                  }
                  §§goto(addr177);
               }
               _dispatcher.addEventListener(TweenEvent.COMPLETE,this.vars.onCompleteListener,false,0,true);
               if(!_loc2_)
               {
                  §§goto(addr167);
               }
               addr177:
               _dispatcher.addEventListener(TweenEvent.REPEAT,this.vars.onRepeatListener,false,0,true);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr201);
               }
               addr224:
               return;
            }
         }
         §§push(this.vars.onInitListener is Function);
         if(!(_loc2_ && _loc2_))
         {
            if(§§pop())
            {
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr52);
               }
               §§goto(addr214);
            }
            §§goto(addr69);
         }
         §§goto(addr147);
      }
      
      public function set currentProgress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(_cyclesComplete == 0)
            {
               if(_loc3_)
               {
               }
               addr49:
            }
            else
            {
               §§push(§§findproperty(setTotalTime));
               §§push(this.duration * param1);
               if(_loc3_)
               {
                  §§push(§§pop() + _cyclesComplete * this.cachedDuration);
               }
               §§pop().setTotalTime(§§pop(),false);
            }
            §§goto(addr64);
         }
         setTotalTime(this.duration * param1,false);
         if(!_loc2_)
         {
            §§goto(addr49);
         }
         addr64:
      }
      
      public function get totalProgress() : Number
      {
         return this.cachedTotalTime / this.totalDuration;
      }
      
      public function set totalProgress(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(§§findproperty(setTotalTime));
            §§push(this.totalDuration);
            if(_loc2_ || Boolean(param1))
            {
               §§push(§§pop() * param1);
            }
            §§pop().setTotalTime(§§pop(),false);
         }
      }
      
      public function updateTo(param1:Object, param2:Boolean = false) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc4_:String = null;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:PropTween = null;
         var _loc8_:* = NaN;
         var _loc3_:Number = this.ratio;
         if(_loc12_)
         {
            §§push(param2);
            if(!_loc11_)
            {
               §§push(§§pop());
               if(!_loc11_)
               {
                  §§push(§§pop());
                  if(!_loc11_)
                  {
                     if(§§pop())
                     {
                        if(!_loc11_)
                        {
                           §§pop();
                           if(_loc12_ || Boolean(this))
                           {
                              §§push(this.timeline == null);
                              if(_loc12_)
                              {
                                 §§push(!§§pop());
                                 if(_loc11_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                        }
                        addr70:
                        §§pop();
                        if(!(_loc11_ && param2))
                        {
                           addr84:
                           if(this.cachedStartTime < this.timeline.cachedTime)
                           {
                              if(_loc12_)
                              {
                                 this.cachedStartTime = this.timeline.cachedTime;
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    this.setDirtyCache(false);
                                    if(_loc11_)
                                    {
                                    }
                                 }
                                 if(this.gc)
                                 {
                                    if(_loc11_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    this.timeline.insert(this,this.cachedStartTime - _delay);
                                 }
                              }
                           }
                           addr129:
                           for(_loc4_ in param1)
                           {
                              if(_loc12_)
                              {
                                 this.vars[_loc4_] = param1[_loc4_];
                              }
                           }
                           if(!_loc11_)
                           {
                              if(this.initted)
                              {
                                 if(_loc12_ || Boolean(param1))
                                 {
                                    §§push(param2);
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc12_ || Boolean(this)))
                                          {
                                             addr279:
                                             this.renderTime(_loc5_,true,false);
                                             if(_loc11_ && param2)
                                             {
                                             }
                                          }
                                          addr313:
                                          init();
                                          if(_loc12_ || Boolean(param1))
                                          {
                                             addr322:
                                             §§push(1 / (1 - _loc3_));
                                             if(!_loc11_)
                                             {
                                                addr329:
                                                §§push(§§pop());
                                             }
                                             _loc6_ = §§pop();
                                          }
                                       }
                                       else
                                       {
                                          §§push(_notifyPluginsOfEnabled);
                                          if(_loc11_)
                                          {
                                          }
                                          addr224:
                                          if(§§pop())
                                          {
                                             if(!_loc11_)
                                             {
                                                onPluginEvent("onDisable",this);
                                                if(_loc12_ || Boolean(_loc3_))
                                                {
                                                }
                                                addr249:
                                                §§push(this.cachedTime);
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   addr259:
                                                   _loc5_ = §§pop();
                                                   if(_loc12_)
                                                   {
                                                      this.renderTime(0,true,false);
                                                      if(_loc11_)
                                                      {
                                                      }
                                                      §§goto(addr279);
                                                   }
                                                }
                                                §§goto(addr329);
                                             }
                                             this.initted = false;
                                             if(_loc12_ || Boolean(this))
                                             {
                                                §§goto(addr279);
                                             }
                                          }
                                          §§push(this.cachedTime / this.cachedDuration);
                                          if(_loc12_)
                                          {
                                             if(§§pop() > 0.998)
                                             {
                                                if(_loc12_)
                                                {
                                                   §§goto(addr249);
                                                }
                                                §§goto(addr322);
                                             }
                                             else if(this.cachedTime > 0)
                                             {
                                                if(!(_loc11_ && Boolean(param1)))
                                                {
                                                   addr303:
                                                   this.initted = false;
                                                   if(_loc11_ && Boolean(this))
                                                   {
                                                   }
                                                }
                                                §§goto(addr313);
                                             }
                                          }
                                          §§goto(addr259);
                                       }
                                       addr291:
                                    }
                                    if(§§pop())
                                    {
                                       if(!(_loc11_ && param2))
                                       {
                                          §§pop();
                                          if(_loc12_ || Boolean(_loc3_))
                                          {
                                             §§push(Boolean(this.cachedPT1));
                                          }
                                          §§goto(addr291);
                                       }
                                    }
                                    §§goto(addr224);
                                 }
                                 this.initted = false;
                                 if(_loc11_ && Boolean(param1))
                                 {
                                    §§goto(addr303);
                                 }
                              }
                              §§goto(addr400);
                           }
                           _loc7_ = this.cachedPT1;
                           if(_loc12_ || param2)
                           {
                              while(_loc7_)
                              {
                                 §§push(_loc7_.start);
                                 if(!(_loc11_ && Boolean(param1)))
                                 {
                                    §§push(§§pop() + _loc7_.change);
                                    if(_loc12_ || Boolean(_loc3_))
                                    {
                                       §§push(§§pop());
                                    }
                                 }
                                 _loc8_ = §§pop();
                                 if(!_loc11_)
                                 {
                                    §§push(_loc7_);
                                    §§push(_loc7_.change);
                                    if(_loc12_)
                                    {
                                       §§push(§§pop() * _loc6_);
                                    }
                                    §§pop().change = §§pop();
                                    if(_loc11_)
                                    {
                                       break;
                                    }
                                    §§push(_loc7_);
                                    §§push(_loc8_);
                                    if(_loc12_)
                                    {
                                       §§push(§§pop() - _loc7_.change);
                                    }
                                    §§pop().start = §§pop();
                                    if(!_loc12_)
                                    {
                                       break;
                                    }
                                 }
                              }
                              addr400:
                              return;
                              addr398:
                           }
                           while(true)
                           {
                              _loc7_ = _loc7_.nextNode;
                              §§goto(addr398);
                           }
                        }
                        this.setEnabled(true,false);
                        if(_loc11_ && Boolean(param1))
                        {
                        }
                        §§goto(addr129);
                     }
                  }
                  addr67:
                  if(§§pop())
                  {
                     if(_loc12_)
                     {
                        §§goto(addr70);
                     }
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr67);
            §§push(§§pop());
         }
         §§goto(addr84);
      }
      
      public function get currentProgress() : Number
      {
         return this.cachedTime / this.duration;
      }
      
      public function get repeat() : int
      {
         return _repeat;
      }
      
      override public function set currentTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(_cyclesComplete);
            if(!(_loc2_ && Boolean(param1)))
            {
               §§push(0);
               if(!_loc2_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                     addr163:
                     setTotalTime(param1,false);
                  }
                  else
                  {
                     §§push(this.yoyo);
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(§§pop());
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        §§pop();
                        addr124:
                        if(!_loc2_)
                        {
                           §§push(_cyclesComplete);
                        }
                        §§goto(addr163);
                     }
                     addr86:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr163);
                     }
                     else
                     {
                        §§push(param1);
                        if(_loc3_ || _loc2_)
                        {
                           addr146:
                           addr134:
                           §§push(§§pop() + _cyclesComplete * (this.duration + _repeatDelay));
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           addr155:
                           param1 = §§pop();
                           if(!(_loc2_ && _loc3_))
                           {
                              §§goto(addr163);
                           }
                        }
                     }
                     §§goto(addr155);
                     §§push(§§pop());
                  }
                  §§goto(addr167);
               }
               addr67:
               §§push(§§pop() % §§pop());
               if(!(_loc2_ && _loc3_))
               {
                  addr98:
                  §§push(1);
                  if(_loc3_)
                  {
                     §§goto(addr86);
                     §§push(§§pop() == §§pop());
                  }
                  §§push(§§pop() * (this.cachedDuration + _repeatDelay));
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(§§pop() + §§pop());
                     if(!_loc2_)
                     {
                        §§push(§§pop());
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        addr167:
                        return;
                     }
                     §§goto(addr86);
                  }
                  else
                  {
                     §§goto(addr146);
                  }
               }
               param1 = §§pop();
               if(_loc3_)
               {
                  §§goto(addr124);
               }
               §§goto(addr163);
            }
            §§goto(addr67);
            §§push(2);
         }
         §§push(this.duration - param1);
         if(_loc3_)
         {
            §§push(_cyclesComplete);
            if(!_loc2_)
            {
               §§goto(addr98);
            }
            else
            {
               §§goto(addr134);
            }
         }
         §§goto(addr67);
      }
      
      public function get repeatDelay() : Number
      {
         return _repeatDelay;
      }
      
      public function killProperties(param1:Array) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Object = {};
         var _loc3_:* = int(param1.length);
         do
         {
            §§push(_loc3_);
            if(_loc4_ || Boolean(param1))
            {
               §§push(§§pop() - 1);
               if(_loc4_)
               {
                  §§push(§§pop());
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                     }
                     addr68:
                     if(§§pop() <= §§pop())
                     {
                        if(_loc4_)
                        {
                           break;
                        }
                        §§goto(addr74);
                     }
                     continue;
                  }
                  _loc3_ = §§pop();
               }
            }
            §§goto(addr68);
         }
         while(_loc2_[param1[_loc3_]] = true, _loc4_);
         
         killVars(_loc2_);
         addr74:
      }
      
      public function set repeatDelay(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            _repeatDelay = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr40);
         }
         setDirtyCache(true);
         addr40:
      }
      
      public function set repeat(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            _repeat = param1;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr28);
         }
         setDirtyCache(true);
         addr28:
      }
      
      override public function complete(param1:Boolean = false, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super.complete(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr156);
         }
         §§push(param2);
         if(!_loc3_)
         {
            §§push(!§§pop());
            if(_loc4_ || _loc3_)
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(Boolean(_dispatcher));
                           if(_loc3_ && param2)
                           {
                           }
                           addr142:
                           if(§§pop())
                           {
                              if(!(_loc3_ && param1))
                              {
                                 addr150:
                                 _dispatcher.dispatchEvent(new TweenEvent(TweenEvent.REVERSE_COMPLETE));
                              }
                           }
                           §§goto(addr156);
                        }
                        addr108:
                        §§goto(addr156);
                     }
                     addr115:
                     if(§§pop())
                     {
                        if(!(_loc3_ && param2))
                        {
                           addr123:
                           §§pop();
                           if(!(_loc3_ && param1))
                           {
                              addr138:
                              §§push(this.cachedTotalTime == 0);
                           }
                           §§goto(addr150);
                        }
                     }
                     §§goto(addr142);
                  }
                  if(§§pop())
                  {
                     if(_loc4_ || param2)
                     {
                        §§push(this.cachedTotalTime == this.cachedTotalDuration);
                        if(!_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc4_)
                           {
                           }
                           §§goto(addr115);
                        }
                        §§goto(addr142);
                     }
                     §§goto(addr150);
                  }
                  §§goto(addr156);
               }
               if(§§pop())
               {
                  if(_loc3_ && param1)
                  {
                  }
                  §§goto(addr123);
               }
               addr92:
               if(§§pop())
               {
                  if(_loc4_ || param2)
                  {
                     _dispatcher.dispatchEvent(new TweenEvent(TweenEvent.COMPLETE));
                     if(_loc3_)
                     {
                        §§goto(addr138);
                     }
                     addr156:
                     return;
                  }
                  §§goto(addr108);
               }
               else
               {
                  §§push(this.cachedReversed);
                  if(_loc4_)
                  {
                     §§goto(addr115);
                  }
                  §§goto(addr123);
               }
            }
         }
         §§pop();
         if(!_loc3_)
         {
            §§push(!this.cachedReversed);
            if(!_loc3_)
            {
               §§goto(addr92);
            }
            §§goto(addr123);
         }
         §§goto(addr108);
      }
      
      override public function invalidate() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.yoyo = Boolean(this.vars.yoyo == true);
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§findproperty(_repeat));
               if(_loc1_)
               {
                  §§goto(addr53);
               }
               §§push(int(Number(this.vars.repeat)));
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr53);
            }
            _hasUpdateListener = false;
            if(_loc1_ || Boolean(this))
            {
               §§push(this.vars.onCompleteListener == null);
               if(_loc1_ || _loc1_)
               {
                  §§push(!§§pop());
                  if(!_loc2_)
                  {
                     §§push(§§pop());
                     if(!_loc2_)
                     {
                        if(!§§pop())
                        {
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                        addr158:
                        §§push(§§pop());
                     }
                     if(!§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(_loc2_ && _loc1_)
                           {
                           }
                           addr53:
                           if(!this.vars.repeat)
                           {
                              §§push(0);
                           }
                           §§pop()._repeat = §§pop();
                           if(_loc1_)
                           {
                              §§push(§§findproperty(_repeatDelay));
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 addr84:
                                 if(!this.vars.repeatDelay)
                                 {
                                    §§push(0);
                                 }
                                 §§pop()._repeatDelay = §§pop();
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                              }
                              §§push(Number(this.vars.repeatDelay));
                              if(_loc1_ || _loc1_)
                              {
                              }
                              §§goto(addr84);
                           }
                           §§goto(addr188);
                        }
                     }
                     addr178:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           addr188:
                           initDispatcher();
                           if(_loc1_ || _loc2_)
                           {
                              addr197:
                              setDirtyCache(true);
                              if(_loc1_ || _loc2_)
                              {
                              }
                              §§goto(addr209);
                           }
                           super.invalidate();
                           addr209:
                           return;
                        }
                     }
                     §§goto(addr197);
                  }
                  §§pop();
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this.vars.onUpdateListener == null);
                     if(_loc1_ || _loc1_)
                     {
                        §§push(!§§pop());
                        if(_loc1_)
                        {
                           §§goto(addr158);
                        }
                     }
                     §§goto(addr178);
                  }
                  §§goto(addr197);
               }
               addr177:
               §§goto(addr178);
               §§push(!§§pop());
            }
            §§goto(addr197);
         }
         §§push(this.vars.onStartListener == null);
         if(_loc1_)
         {
            §§goto(addr177);
         }
         §§goto(addr178);
      }
      
      public function get timeScale() : Number
      {
         return this.cachedTimeScale;
      }
      
      override public function get totalDuration() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this.cacheIsDirty)
            {
               if(_loc2_)
               {
                  §§push(this);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     if(_repeat != -1)
                     {
                        §§push(this.cachedDuration * (_repeat + 1));
                        if(!_loc1_)
                        {
                           addr54:
                           §§push(_repeatDelay);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(§§pop() * _repeat);
                           }
                           §§push(§§pop() + §§pop());
                           if(_loc2_)
                           {
                           }
                           addr75:
                           §§pop().cachedTotalDuration = §§pop();
                           if(_loc1_ && Boolean(this))
                           {
                           }
                        }
                     }
                     §§goto(addr75);
                     §§push(§§pop());
                  }
                  §§push(999999999999);
                  if(_loc2_)
                  {
                     §§push(§§pop());
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr54);
               }
               this.cacheIsDirty = false;
            }
         }
         return this.cachedTotalDuration;
      }
   }
}

