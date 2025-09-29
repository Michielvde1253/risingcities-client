package com.greensock
{
   import com.greensock.core.*;
   import com.greensock.plugins.*;
   import flash.display.*;
   import flash.events.*;
   import flash.utils.*;
   
   public class TweenLite extends TweenCore
   {
      public static var rootTimeline:SimpleTimeline;
      
      public static var fastEaseLookup:Dictionary;
      
      public static var onPluginEvent:Function;
      
      public static var rootFramesTimeline:SimpleTimeline;
      
      public static const version:Number = 11.63;
      
      public static var masterList:Dictionary;
      
      public static var overwriteManager:Object;
      
      public static var rootFrame:Number;
      
      public static var killDelayedCallsTo:Function;
      
      private static var _shape:Shape;
      
      protected static var _reservedProps:Object;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         version = 11.63;
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr59);
      }
      
      public static var plugins:Object = {};
      
      if(_loc2_ || _loc2_)
      {
         fastEaseLookup = new Dictionary(false);
         if(!(_loc1_ && TweenLite))
         {
            killDelayedCallsTo = TweenLite.killTweensOf;
            if(_loc2_)
            {
            }
            §§goto(addr90);
         }
         §§goto(addr72);
      }
      addr59:
      
      public static var defaultEase:Function = TweenLite.easeOut;
      
      if(!_loc1_)
      {
         masterList = new Dictionary(false);
         if(_loc2_)
         {
            _shape = new Shape();
            addr72:
            if(_loc1_ && TweenLite)
            {
            }
         }
         _reservedProps = {
            "ease":1,
            "delay":1,
            "overwrite":1,
            "onComplete":1,
            "onCompleteParams":1,
            "useFrames":1,
            "runBackwards":1,
            "startAt":1,
            "onUpdate":1,
            "onUpdateParams":1,
            "onStart":1,
            "onStartParams":1,
            "onInit":1,
            "onInitParams":1,
            "onReverseComplete":1,
            "onReverseCompleteParams":1,
            "onRepeat":1,
            "onRepeatParams":1,
            "proxiedEase":1,
            "easeParams":1,
            "yoyo":1,
            "onCompleteListener":1,
            "onUpdateListener":1,
            "onStartListener":1,
            "onReverseCompleteListener":1,
            "onRepeatListener":1,
            "orientToBezier":1,
            "timeScale":1,
            "immediateRender":1,
            "repeat":1,
            "repeatDelay":1,
            "timeline":1,
            "data":1,
            "paused":1
         };
         addr90:
      }
      
      protected var _hasPlugins:Boolean;
      
      public var propTweenLookup:Object;
      
      public var cachedPT1:PropTween;
      
      protected var _overwrite:int;
      
      protected var _ease:Function;
      
      public var target:Object;
      
      public var ratio:Number = 0;
      
      protected var _overwrittenProps:Object;
      
      protected var _notifyPluginsOfEnabled:Boolean;
      
      public function TweenLite(param1:Object, param2:Number, param3:Object)
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:TweenLite = null;
         if(!_loc9_)
         {
            super(param2,param3);
            if(_loc8_ || Boolean(param1))
            {
               if(param1 == null)
               {
                  if(_loc8_ || Boolean(param2))
                  {
                     throw new Error("Cannot tween a null object.");
                  }
               }
               else
               {
                  this.target = param1;
                  if(_loc8_)
                  {
                     §§push(this.target is TweenCore);
                     if(!_loc9_)
                     {
                        if(§§pop())
                        {
                           if(!_loc9_)
                           {
                              §§pop();
                              if(_loc8_)
                              {
                              }
                              addr75:
                              this.cachedTimeScale = 1;
                              if(_loc8_)
                              {
                                 addr80:
                                 propTweenLookup = {};
                                 if(_loc9_ && Boolean(this))
                                 {
                                 }
                              }
                              _ease = defaultEase;
                              if(_loc8_ || Boolean(param3))
                              {
                              }
                           }
                        }
                     }
                     addr67:
                     if(§§pop())
                     {
                        if(_loc9_ && Boolean(param1))
                        {
                        }
                        §§goto(addr75);
                     }
                     §§goto(addr80);
                  }
               }
               §§push(§§findproperty(_overwrite));
               if(_loc8_)
               {
                  §§push(Number(param3.overwrite) > -1);
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     §§push(!§§pop());
                     if(_loc8_ || Boolean(param3))
                     {
                        §§push(§§pop());
                        if(!_loc9_)
                        {
                           if(!§§pop())
                           {
                              if(_loc9_)
                              {
                              }
                              addr154:
                              §§pop();
                              addr167:
                              if(_loc8_ || Boolean(param1))
                              {
                                 addr162:
                                 §§push(param3.overwrite > 1);
                              }
                              §§push(int(overwriteManager.mode));
                              if(_loc9_ && Boolean(param2))
                              {
                              }
                              §§pop()._overwrite = §§pop();
                           }
                        }
                        addr139:
                        if(§§pop())
                        {
                           if(_loc8_ || Boolean(param1))
                           {
                              §§goto(addr154);
                           }
                        }
                     }
                     if(§§pop())
                     {
                        §§goto(addr167);
                     }
                     else
                     {
                        §§push(int(param3.overwrite));
                     }
                     §§goto(addr154);
                  }
                  §§pop();
                  if(_loc9_)
                  {
                  }
                  §§goto(addr162);
               }
               §§push(!overwriteManager.enabled);
               if(_loc8_)
               {
                  §§goto(addr139);
                  §§push(§§pop());
               }
               §§goto(addr154);
            }
            var _loc4_:Array = masterList[param1];
            if(!_loc4_)
            {
               if(_loc8_ || Boolean(param2))
               {
                  masterList[param1] = [this];
                  §§goto(addr304);
               }
               addr263:
               §§push(this.active);
               if(_loc8_ || Boolean(param1))
               {
                  if(!§§pop())
                  {
                     if(_loc8_)
                     {
                     }
                  }
                  §§goto(addr296);
               }
               §§pop();
               if(!(_loc9_ && Boolean(param2)))
               {
                  addr292:
                  addr296:
                  if(§§pop())
                  {
                     if(_loc8_)
                     {
                        addr299:
                        renderTime(0,false,true);
                     }
                  }
                  addr304:
                  if(!(_loc8_ || Boolean(param2)))
                  {
                     addr221:
                     §§push(0);
                  }
                  return;
                  §§push(Boolean(this.vars.immediateRender));
               }
               §§goto(addr299);
            }
            else
            {
               §§push(_overwrite);
               if(!(_loc9_ && Boolean(param2)))
               {
                  if(§§pop() == 1)
                  {
                     §§goto(addr221);
                  }
                  else
                  {
                     _loc4_[_loc4_.length] = this;
                     if(!_loc9_)
                     {
                        §§goto(addr263);
                     }
                  }
                  §§goto(addr292);
               }
            }
            for each(_loc5_ in _loc4_)
            {
               if(!_loc5_.gc)
               {
                  if(!_loc9_)
                  {
                     _loc5_.setEnabled(false,false);
                  }
               }
            }
            if(!_loc9_)
            {
               masterList[param1] = [this];
               if(_loc8_)
               {
               }
               §§goto(addr263);
            }
            §§goto(addr304);
         }
         §§goto(addr67);
         §§push(Boolean(this.vars.timeScale));
      }
      
      public static function initClass() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            rootFrame = 0;
            if(!_loc2_)
            {
               rootTimeline = new SimpleTimeline(null);
               if(!(_loc2_ && _loc2_))
               {
                  rootFramesTimeline = new SimpleTimeline(null);
                  if(_loc1_ || _loc2_)
                  {
                     §§push(rootTimeline);
                     if(_loc1_)
                     {
                        §§pop().cachedStartTime = getTimer() * 0.001;
                        if(_loc1_ || _loc1_)
                        {
                           addr94:
                           §§push(rootFramesTimeline);
                           if(_loc1_ || _loc2_)
                           {
                              §§pop().cachedStartTime = rootFrame;
                              if(_loc1_ || _loc2_)
                              {
                                 §§push(rootTimeline);
                              }
                           }
                           §§pop().autoRemoveChildren = true;
                           if(_loc1_ || _loc1_)
                           {
                              _shape.addEventListener(Event.ENTER_FRAME,updateAll,false,0,true);
                              addr103:
                              if(_loc2_ && _loc1_)
                              {
                              }
                           }
                        }
                        addr93:
                        §§goto(addr94);
                        §§push(rootFramesTimeline);
                     }
                     §§pop().autoRemoveChildren = true;
                     if(_loc1_)
                     {
                        §§goto(addr93);
                     }
                     §§goto(addr103);
                  }
               }
               addr130:
               overwriteManager = {
                  "mode":1,
                  "enabled":false
               };
            }
            if(overwriteManager == null)
            {
               if(!_loc2_)
               {
                  §§goto(addr130);
               }
            }
         }
      }
      
      public static function killTweensOf(param1:Object, param2:Boolean = false, param3:Object = null) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:Array = null;
         var _loc5_:* = 0;
         var _loc6_:TweenLite = null;
         if(!_loc7_)
         {
            if(param1 in masterList)
            {
            }
            §§goto(addr203);
         }
         _loc4_ = masterList[param1];
         _loc5_ = int(_loc4_.length);
         while(true)
         {
            §§push(_loc5_);
            if(!_loc7_)
            {
               §§push(§§pop() - 1);
               if(_loc8_ || Boolean(param3))
               {
               }
               addr185:
               if(§§pop() <= -1)
               {
                  break;
               }
               _loc6_ = _loc4_[_loc5_];
               if(_loc6_.gc)
               {
                  continue;
               }
               if(_loc8_)
               {
                  §§push(param2);
                  if(_loc8_)
                  {
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                           _loc6_.complete(false,false);
                           if(!(_loc8_ || Boolean(param1)))
                           {
                              continue;
                           }
                        }
                        addr76:
                        _loc6_.killVars(param3);
                        if(_loc8_ || param2)
                        {
                        }
                        §§push(_loc6_.initted);
                     }
                     if(param3 != null)
                     {
                        if(_loc8_ || Boolean(param3))
                        {
                        }
                        §§goto(addr76);
                     }
                  }
                  addr138:
                  if(§§pop())
                  {
                     if(_loc8_ || Boolean(param3))
                     {
                        addr146:
                        _loc6_.setEnabled(false,false);
                     }
                  }
                  continue;
               }
               §§push(param3 == null);
               if(!_loc7_)
               {
                  §§push(§§pop());
                  if(!_loc7_)
                  {
                     if(!§§pop())
                     {
                        if(_loc8_ || TweenLite)
                        {
                           §§pop();
                           if(!(_loc7_ && param2))
                           {
                              §§push(_loc6_.cachedPT1 == null);
                              if(!_loc7_)
                              {
                                 §§push(§§pop());
                              }
                           }
                           §§goto(addr146);
                        }
                     }
                     §§goto(addr138);
                  }
                  if(§§pop())
                  {
                     if(_loc7_)
                     {
                     }
                  }
                  §§goto(addr138);
               }
               §§pop();
               if(_loc8_ || Boolean(param3))
               {
                  §§goto(addr76);
               }
               §§goto(addr146);
            }
            §§push(§§pop());
            if(_loc8_ || Boolean(param3))
            {
               §§push(§§pop());
               if(!(_loc7_ && Boolean(param1)))
               {
                  _loc5_ = §§pop();
                  §§goto(addr185);
               }
            }
            §§goto(addr185);
         }
         if(_loc8_)
         {
            if(param3 == null)
            {
               if(_loc8_ || param2)
               {
               }
            }
            §§goto(addr203);
         }
         delete masterList[param1];
         addr203:
      }
      
      public static function from(param1:Object, param2:Number, param3:Object) : TweenLite
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            if(param3.isGSVars)
            {
               if(!_loc4_)
               {
                  param3 = param3.vars;
               }
            }
            param3.runBackwards = true;
            if(_loc5_)
            {
               if(!("immediateRender" in param3))
               {
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr46);
            }
         }
         param3.immediateRender = true;
         addr46:
         return new TweenLite(param1,param2,param3);
      }
      
      protected static function easeOut(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         §§push(1);
         §§push(1);
         §§push(param1);
         if(_loc7_)
         {
            §§push(§§pop() / param4);
         }
         §§push(§§pop() - §§pop());
         if(_loc7_)
         {
            §§push(§§pop());
            if(_loc7_)
            {
               var _loc5_:* = §§pop();
               if(!(_loc6_ && Boolean(param2)))
               {
                  §§push(§§pop());
                  if(_loc7_ || TweenLite)
                  {
                     param1 = §§pop();
                     §§push(_loc5_);
                  }
               }
               if(_loc7_ || Boolean(param3))
               {
                  §§push(param1);
               }
            }
            §§push(§§pop() * §§pop());
         }
         return §§pop() - §§pop();
      }
      
      public static function delayedCall(param1:Number, param2:Function, param3:Array = null, param4:Boolean = false) : TweenLite
      {
         return new TweenLite(param2,0,{
            "delay":param1,
            "onComplete":param2,
            "onCompleteParams":param3,
            "immediateRender":false,
            "useFrames":param4,
            "overwrite":0
         });
      }
      
      protected static function updateAll(param1:Event = null) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:Dictionary = null;
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:* = 0;
         if(_loc9_)
         {
            §§goto(addr110);
         }
         §§push(rootFrame);
         if(_loc9_)
         {
            §§push(§§pop() % 60);
         }
         if(!§§pop())
         {
            §§goto(addr110);
         }
         addr110:
         §§push(rootTimeline);
         §§push(getTimer() * 0.001);
         if(_loc9_)
         {
            §§push(rootTimeline);
            if(!_loc8_)
            {
               §§push(§§pop() - §§pop().cachedStartTime);
               if(!_loc8_)
               {
                  §§push(rootTimeline);
               }
            }
            §§push(§§pop() * §§pop().cachedTimeScale);
         }
         §§pop().renderTime(§§pop(),false,false);
         if(_loc9_)
         {
            §§push(§§findproperty(rootFrame));
            §§push(rootFrame);
            if(_loc9_ || Boolean(_loc2_))
            {
               §§push(§§pop() + 1);
            }
            §§pop().rootFrame = §§pop();
            if(_loc9_ || TweenLite)
            {
               §§push(rootFramesTimeline);
               §§push(rootFrame);
               if(!_loc8_)
               {
                  §§push(rootFramesTimeline);
                  if(_loc9_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() - §§pop().cachedStartTime);
                     if(_loc8_)
                     {
                     }
                     addr87:
                     §§pop().renderTime(§§pop(),false,false);
                     if(_loc8_ && Boolean(_loc2_))
                     {
                     }
                  }
                  addr85:
                  §§goto(addr87);
                  §§push(§§pop() * §§pop().cachedTimeScale);
               }
               §§goto(addr85);
               §§push(rootFramesTimeline);
            }
         }
         _loc2_ = masterList;
         loop0:
         for(_loc3_ in _loc2_)
         {
            _loc4_ = _loc2_[_loc3_];
            §§push(int(_loc4_.length));
            if(_loc9_ || Boolean(param1))
            {
               _loc5_ = §§pop();
               if(!_loc8_)
               {
                  loop1:
                  while(true)
                  {
                     §§push(_loc5_);
                     if(_loc9_)
                     {
                     }
                     addr189:
                     while(true)
                     {
                        §§push(-1);
                        addr190:
                        while(true)
                        {
                           if(§§pop() <= §§pop())
                           {
                              addr191:
                              if(_loc9_ || Boolean(param1))
                              {
                                 break loop1;
                              }
                              continue loop0;
                           }
                           if(!TweenLite(_loc4_[_loc5_]).gc)
                           {
                              continue loop1;
                           }
                           if(_loc8_)
                           {
                              break loop1;
                           }
                        }
                     }
                  }
                  if(_loc4_.length == 0)
                  {
                     if(!(_loc8_ && Boolean(_loc3_)))
                     {
                        addr216:
                        delete _loc2_[_loc3_];
                     }
                  }
                  continue;
                  addr166:
               }
               while(true)
               {
                  _loc4_.splice(_loc5_,1);
                  if(_loc9_ || Boolean(param1))
                  {
                     §§goto(addr166);
                  }
                  break;
               }
               §§goto(addr216);
            }
            while(true)
            {
               §§push(§§pop() - 1);
               if(!_loc8_)
               {
                  §§push(§§pop());
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§push(§§pop());
                     if(_loc8_ && TweenLite)
                     {
                     }
                     §§goto(addr190);
                  }
                  _loc5_ = §§pop();
               }
               §§goto(addr189);
            }
            §§goto(addr191);
         }
      }
      
      public static function to(param1:Object, param2:Number, param3:Object) : TweenLite
      {
         return new TweenLite(param1,param2,param3);
      }
      
      protected function easeProxy(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         return this.vars.proxiedEase.apply(null,arguments.concat(this.vars.easeParams));
      }
      
      override public function renderTime(param1:Number, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc4_:* = false;
         var _loc5_:Number = this.cachedTime;
         if(!_loc9_)
         {
            §§push(param1);
            if(!(_loc9_ && Boolean(this)))
            {
               if(§§pop() >= this.cachedDuration)
               {
                  if(!_loc9_)
                  {
                     this.cachedTotalTime = this.cachedTime = this.cachedDuration;
                     if(_loc8_ || param3)
                     {
                        this.ratio = 1;
                        if(_loc8_)
                        {
                           §§push(true);
                           if(!_loc9_)
                           {
                              _loc4_ = §§pop();
                              if(!(_loc9_ && Boolean(param1)))
                              {
                                 if(this.cachedDuration == 0)
                                 {
                                    if(_loc8_)
                                    {
                                       §§push(param1);
                                       if(_loc8_ || Boolean(this))
                                       {
                                          §§push(0);
                                          if(_loc8_ || param2)
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc8_)
                                             {
                                                §§push(§§pop());
                                                if(!(_loc9_ && param2))
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(!_loc9_)
                                                      {
                                                         §§pop();
                                                         if(!(_loc9_ && Boolean(param1)))
                                                         {
                                                            §§push(_rawPrevTime < 0);
                                                            if(_loc8_)
                                                            {
                                                            }
                                                            addr509:
                                                            §§push(§§pop());
                                                            if(!_loc9_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(!(_loc9_ && Boolean(param1)))
                                                                  {
                                                                     addr520:
                                                                     §§pop();
                                                                     if(_loc8_ || param2)
                                                                     {
                                                                        addr528:
                                                                        §§push(!this.cachedPaused);
                                                                        if(_loc8_ || param3)
                                                                        {
                                                                        }
                                                                     }
                                                                     addr546:
                                                                     addr547:
                                                                     addr548:
                                                                     §§push(_loc5_ == 0);
                                                                     if(_loc8_)
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(§§pop())
                                                                        {
                                                                           §§pop();
                                                                           addr643:
                                                                           if(_loc8_)
                                                                           {
                                                                              addr557:
                                                                              §§push(this.vars.onStart);
                                                                           }
                                                                           §§push(param2);
                                                                           if(_loc8_ || Boolean(param1))
                                                                           {
                                                                              addr642:
                                                                              §§push(!§§pop());
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc8_ || param3)
                                                                              {
                                                                                 addr651:
                                                                                 this.vars.onStart.apply(null,this.vars.onStartParams);
                                                                              }
                                                                           }
                                                                        }
                                                                        §§push(§§pop());
                                                                        if(_loc8_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(_loc8_)
                                                                           {
                                                                              addr568:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc8_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                           }
                                                                           addr596:
                                                                           if(!§§pop())
                                                                           {
                                                                              if(!_loc9_)
                                                                              {
                                                                                 addr599:
                                                                                 §§pop();
                                                                                 if(!(_loc9_ && Boolean(this)))
                                                                                 {
                                                                                    addr607:
                                                                                    §§push(this.cachedDuration == 0);
                                                                                    if(_loc9_ && Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr643);
                                                                                 }
                                                                                 §§goto(addr651);
                                                                              }
                                                                              addr626:
                                                                              §§pop();
                                                                              if(!(_loc9_ && Boolean(this)))
                                                                              {
                                                                                 §§goto(addr643);
                                                                              }
                                                                              §§goto(addr651);
                                                                           }
                                                                           §§push(§§pop());
                                                                           if(_loc8_)
                                                                           {
                                                                           }
                                                                           §§goto(addr642);
                                                                        }
                                                                        addr588:
                                                                        §§push(§§pop());
                                                                        if(!(_loc9_ && Boolean(this)))
                                                                        {
                                                                           §§goto(addr596);
                                                                        }
                                                                     }
                                                                     addr585:
                                                                     §§push(!§§pop());
                                                                     if(_loc8_)
                                                                     {
                                                                        §§goto(addr588);
                                                                     }
                                                                     §§goto(addr626);
                                                                  }
                                                                  addr571:
                                                                  §§pop();
                                                                  if(!_loc9_)
                                                                  {
                                                                     §§push(this.cachedTime == 0);
                                                                     if(!(_loc9_ && param2))
                                                                     {
                                                                        §§goto(addr585);
                                                                     }
                                                                     §§goto(addr626);
                                                                  }
                                                                  §§goto(addr643);
                                                               }
                                                               addr538:
                                                               if(§§pop())
                                                               {
                                                                  if(!_loc9_)
                                                                  {
                                                                     this.active = true;
                                                                     if(_loc8_)
                                                                     {
                                                                     }
                                                                     §§goto(addr651);
                                                                  }
                                                               }
                                                               §§goto(addr546);
                                                            }
                                                            if(§§pop())
                                                            {
                                                               if(!_loc9_)
                                                               {
                                                                  §§goto(addr626);
                                                               }
                                                            }
                                                            §§goto(addr643);
                                                         }
                                                         else
                                                         {
                                                            addr226:
                                                            §§push(param1);
                                                            if(_loc9_)
                                                            {
                                                            }
                                                         }
                                                      }
                                                      addr387:
                                                      §§push(§§pop());
                                                      if(!_loc9_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc8_)
                                                            {
                                                               addr393:
                                                               §§pop();
                                                               if(!(_loc9_ && param2))
                                                               {
                                                                  addr401:
                                                                  §§push(param3);
                                                                  if(_loc8_ || Boolean(param1))
                                                                  {
                                                                     §§push(!§§pop());
                                                                     if(_loc8_ || Boolean(param1))
                                                                     {
                                                                     }
                                                                     §§goto(addr599);
                                                                  }
                                                                  §§goto(addr596);
                                                               }
                                                            }
                                                            §§goto(addr520);
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(_loc8_)
                                                            {
                                                               return;
                                                            }
                                                            §§goto(addr528);
                                                         }
                                                         else
                                                         {
                                                            if(!this.initted)
                                                            {
                                                               if(_loc8_)
                                                               {
                                                               }
                                                            }
                                                            addr499:
                                                            §§push(!this.active);
                                                            if(_loc8_ || Boolean(this))
                                                            {
                                                               §§goto(addr509);
                                                            }
                                                         }
                                                         §§goto(addr520);
                                                      }
                                                      §§goto(addr568);
                                                   }
                                                   §§push(§§pop());
                                                   if(_loc8_)
                                                   {
                                                   }
                                                   addr458:
                                                   if(§§pop())
                                                   {
                                                      if(_loc8_ || param3)
                                                      {
                                                         §§pop();
                                                         if(_loc8_ || param2)
                                                         {
                                                            §§push(Boolean(this.cachedTime));
                                                            if(_loc9_)
                                                            {
                                                            }
                                                            §§goto(addr588);
                                                         }
                                                         §§goto(addr607);
                                                      }
                                                      §§goto(addr509);
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc8_)
                                                      {
                                                         addr482:
                                                         this.ratio = _ease(this.cachedTime,0,1,this.cachedDuration);
                                                         if(_loc9_ && Boolean(param1))
                                                         {
                                                         }
                                                         §§goto(addr607);
                                                      }
                                                   }
                                                   §§goto(addr499);
                                                }
                                                if(§§pop())
                                                {
                                                   if(!(_loc9_ && param3))
                                                   {
                                                      §§pop();
                                                      if(!_loc9_)
                                                      {
                                                         §§push(_rawPrevTime == param1);
                                                         if(_loc8_ || Boolean(param1))
                                                         {
                                                            §§push(!§§pop());
                                                            if(_loc9_ && param3)
                                                            {
                                                            }
                                                            addr329:
                                                            if(§§pop())
                                                            {
                                                               if(_loc8_)
                                                               {
                                                               }
                                                            }
                                                            §§push(this.cachedTime == _loc5_);
                                                            if(_loc8_ || param2)
                                                            {
                                                               §§goto(addr387);
                                                            }
                                                            §§goto(addr599);
                                                            addr348:
                                                         }
                                                         §§goto(addr520);
                                                      }
                                                      §§push(true);
                                                      if(!(_loc9_ && param2))
                                                      {
                                                         _loc4_ = §§pop();
                                                         if(_loc8_ || param2)
                                                         {
                                                            §§goto(addr348);
                                                         }
                                                         §§goto(addr528);
                                                      }
                                                   }
                                                   §§goto(addr643);
                                                }
                                                if(§§pop())
                                                {
                                                   if(_loc8_ || Boolean(param1))
                                                   {
                                                      §§push(true);
                                                      if(_loc8_ || param2)
                                                      {
                                                         param3 = §§pop();
                                                         if(_loc9_)
                                                         {
                                                            addr288:
                                                            §§push(this.cachedReversed);
                                                            if(_loc9_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr393);
                                                      }
                                                      addr455:
                                                      §§push(§§pop());
                                                      if(_loc8_)
                                                      {
                                                         §§goto(addr458);
                                                      }
                                                      §§goto(addr596);
                                                   }
                                                   §§goto(addr557);
                                                }
                                             }
                                             §§push(§§pop());
                                             if(_loc8_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc9_ && param3))
                                                   {
                                                      §§pop();
                                                      if(!_loc9_)
                                                      {
                                                         addr307:
                                                         §§push(_loc5_);
                                                         if(_loc8_ || param3)
                                                         {
                                                         }
                                                         §§goto(addr547);
                                                      }
                                                   }
                                                   §§goto(addr571);
                                                }
                                                §§goto(addr329);
                                             }
                                             §§goto(addr596);
                                          }
                                          addr232:
                                          if(§§pop() < §§pop())
                                          {
                                             if(_loc8_ || param3)
                                             {
                                                this.active = false;
                                                if(_loc8_ || Boolean(param1))
                                                {
                                                }
                                                §§goto(addr329);
                                             }
                                             if(this.cachedDuration == 0)
                                             {
                                                if(!_loc9_)
                                                {
                                                   if(_rawPrevTime >= 0)
                                                   {
                                                      if(!_loc9_)
                                                      {
                                                         §§push(true);
                                                         if(_loc8_)
                                                         {
                                                            param3 = §§pop();
                                                            if(!_loc9_)
                                                            {
                                                               §§push(true);
                                                               if(!_loc9_)
                                                               {
                                                                  _loc4_ = §§pop();
                                                                  if(_loc9_ && param3)
                                                                  {
                                                                  }
                                                                  §§goto(addr401);
                                                               }
                                                               §§goto(addr571);
                                                            }
                                                            §§goto(addr499);
                                                         }
                                                      }
                                                      §§goto(addr307);
                                                   }
                                                   _rawPrevTime = param1;
                                                   if(_loc8_ || Boolean(param1))
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr288);
                                       }
                                    }
                                    init();
                                    if(_loc8_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr643);
                                 }
                              }
                           }
                           §§goto(addr509);
                           §§push(§§pop());
                        }
                        §§push(_loc4_);
                        if(_loc8_)
                        {
                           §§push(!§§pop());
                           if(_loc8_ || param3)
                           {
                              §§goto(addr455);
                           }
                           §§goto(addr538);
                        }
                        §§goto(addr599);
                     }
                     _rawPrevTime = param1;
                     if(_loc9_ && Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr329);
               }
               else
               {
                  §§push(param1);
                  if(!_loc9_)
                  {
                     §§push(0);
                     if(!(_loc9_ && param2))
                     {
                        if(§§pop() <= §§pop())
                        {
                           if(!(_loc9_ && Boolean(this)))
                           {
                              var _loc7_:*;
                              this.ratio = _loc7_ = 0;
                              §§push(this);
                              §§push(this);
                              §§push(_loc7_);
                              if(_loc8_ || param3)
                              {
                                 _loc7_ = §§pop();
                                 §§push(_loc7_);
                              }
                              §§pop().cachedTime = §§pop();
                              §§pop().cachedTotalTime = _loc7_;
                              if(!(_loc9_ && param3))
                              {
                                 §§goto(addr226);
                              }
                              §§goto(addr329);
                           }
                           §§goto(addr607);
                        }
                        else
                        {
                           this.cachedTotalTime = this.cachedTime = param1;
                           if(_loc8_ || Boolean(param1))
                           {
                              this.ratio = _ease(param1,0,1,this.cachedDuration);
                              if(_loc8_)
                              {
                                 §§goto(addr329);
                              }
                              §§goto(addr643);
                           }
                        }
                        §§goto(addr482);
                     }
                     §§goto(addr232);
                  }
               }
               §§push(0);
               if(!_loc9_)
               {
                  §§goto(addr232);
               }
               addr318:
               §§push(§§pop() == §§pop());
               if(!(_loc9_ && param3))
               {
                  §§push(!§§pop());
                  if(_loc8_)
                  {
                     §§goto(addr329);
                  }
                  §§goto(addr455);
               }
               §§goto(addr520);
            }
            §§push(0);
            if(_loc8_)
            {
               §§goto(addr318);
            }
            §§goto(addr548);
         }
         var _loc6_:PropTween = this.cachedPT1;
         while(true)
         {
            if(_loc6_)
            {
               _loc6_.target[_loc6_.property] = _loc6_.start + this.ratio * _loc6_.change;
               if(!_loc8_)
               {
                  break;
               }
               _loc6_ = _loc6_.nextNode;
               continue;
            }
            if(_loc8_)
            {
               §§push(_hasUpdate);
               if(!(_loc9_ && param3))
               {
                  §§push(§§pop());
                  if(_loc8_)
                  {
                     addr717:
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                        }
                        addr789:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           this.vars.onUpdate.apply(null,this.vars.onUpdateParams);
                           if(_loc9_ && param2)
                           {
                           }
                           addr778:
                           §§push(_hasPlugins);
                           if(!_loc9_)
                           {
                              §§push(§§pop());
                              if(_loc8_ || param2)
                              {
                              }
                              addr798:
                              §§pop();
                              if(_loc9_ && Boolean(this))
                              {
                              }
                              complete(true,param2);
                           }
                           §§goto(addr789);
                        }
                        §§goto(addr829);
                     }
                     addr740:
                     §§push(_loc4_);
                     if(!_loc9_)
                     {
                        §§push(§§pop());
                        if(!(_loc9_ && param3))
                        {
                           §§push(§§pop());
                           if(_loc8_ || Boolean(param1))
                           {
                              if(§§pop())
                              {
                                 if(_loc8_)
                                 {
                                    addr762:
                                    §§pop();
                                    if(_loc8_)
                                    {
                                       §§push(!this.gc);
                                       if(_loc9_ && param3)
                                       {
                                       }
                                       §§goto(addr789);
                                    }
                                    §§goto(addr829);
                                 }
                                 §§goto(addr798);
                              }
                              addr775:
                              if(§§pop())
                              {
                                 if(!_loc9_)
                                 {
                                    §§goto(addr778);
                                 }
                              }
                              §§goto(addr829);
                           }
                        }
                     }
                     addr816:
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                           onPluginEvent("onComplete",this);
                           if(_loc9_)
                           {
                           }
                        }
                        addr829:
                        return;
                     }
                     §§goto(addr798);
                  }
                  if(§§pop())
                  {
                     if(_loc8_ || param2)
                     {
                        §§goto(addr798);
                     }
                  }
                  §§goto(addr816);
               }
               §§pop();
               if(_loc8_)
               {
                  break;
               }
            }
            §§goto(addr740);
            §§push(Boolean(this.cachedPT1));
         }
         §§push(param2);
         if(!_loc9_)
         {
            §§push(!§§pop());
            if(!(_loc9_ && Boolean(this)))
            {
               §§goto(addr717);
            }
            §§goto(addr775);
         }
         §§goto(addr762);
      }
      
      override public function setEnabled(param1:Boolean, param2:Boolean = false) : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:Array = null;
         if(_loc4_ || Boolean(this))
         {
            §§push(param1);
            if(!_loc5_)
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(this))
                  {
                  }
                  §§goto(addr118);
               }
               addr79:
               super.setEnabled(param1,param2);
               if(!_loc5_)
               {
                  §§push(_notifyPluginsOfEnabled);
                  if(_loc5_)
                  {
                  }
                  addr115:
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        addr118:
                        §§push(§§findproperty(onPluginEvent));
                        if(!_loc5_)
                        {
                           §§goto(addr129);
                        }
                        §§push("onEnable");
                        if(_loc4_)
                        {
                           §§push(§§pop());
                        }
                        else
                        {
                           §§goto(addr129);
                        }
                        addr129:
                        if(!param1)
                        {
                           §§push("onDisable");
                        }
                        return §§pop().onPluginEvent(§§pop(),this);
                     }
                  }
               }
               addr134:
               return false;
               addr133:
            }
            §§push(§§pop());
            if(!_loc5_)
            {
               if(§§pop())
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§pop();
                     if(!_loc5_)
                     {
                        §§push(Boolean(this.cachedPT1));
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr133);
                  }
                  §§goto(addr134);
               }
            }
            §§goto(addr115);
         }
         _loc3_ = TweenLite.masterList[this.target];
         if(_loc4_)
         {
            if(!_loc3_)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  TweenLite.masterList[this.target] = [this];
                  if(_loc5_ && Boolean(this))
                  {
                  }
               }
            }
            else
            {
               _loc3_[_loc3_.length] = this;
            }
         }
         §§goto(addr79);
      }
      
      protected function init() : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:* = 0;
         var _loc3_:* = undefined;
         var _loc4_:* = false;
         var _loc5_:Array = null;
         var _loc6_:PropTween = null;
         if(!(_loc11_ && _loc3_))
         {
            if(this.vars.onInit)
            {
               if(!(_loc11_ && Boolean(this)))
               {
                  this.vars.onInit.apply(null,this.vars.onInitParams);
                  if(_loc11_)
                  {
                  }
                  addr65:
                  _ease = this.vars.ease;
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     addr77:
                     if(this.vars.easeParams)
                     {
                        if(_loc10_)
                        {
                           this.vars.proxiedEase = _ease;
                           if(_loc11_)
                           {
                           }
                           addr107:
                           var _loc7_:* = 0;
                           var _loc8_:* = this.vars;
                           loop0:
                           for(_loc7_ in _loc8_)
                           {
                              §§push(_loc7_);
                              if(_loc10_ || _loc3_)
                              {
                                 _loc1_ = §§pop();
                                 if(_loc10_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc10_)
                                    {
                                    }
                                    addr168:
                                    §§push("timeScale");
                                    if(!(_loc11_ && Boolean(this)))
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc10_ || _loc3_)
                                       {
                                          §§push(§§pop());
                                          if(_loc10_ || Boolean(this))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc11_ && Boolean(_loc2_))
                                                {
                                                }
                                             }
                                             addr214:
                                             §§push(!§§pop());
                                             if(_loc10_)
                                             {
                                                addr217:
                                                if(§§pop())
                                                {
                                                   if(_loc10_ || _loc3_)
                                                   {
                                                      continue;
                                                   }
                                                   this.cachedPT1 = new PropTween(_loc3_,"changeFactor",0,1,_loc3_.overwriteProps.length == 1 ? _loc3_.overwriteProps[0] : "_MULTIPLE_",true,this.cachedPT1);
                                                   addr281:
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                      addr409:
                                                      §§push(this.cachedPT1);
                                                      if(_loc10_)
                                                      {
                                                         §§push(§§pop().name);
                                                      }
                                                      §§pop().priority = _loc3_.priority;
                                                      if(_loc10_)
                                                      {
                                                         §§push(true);
                                                         if(_loc10_)
                                                         {
                                                            addr417:
                                                            _loc4_ = §§pop();
                                                            if(!_loc11_)
                                                            {
                                                               addr420:
                                                               §§push(Boolean(_loc3_.onDisable));
                                                               if(!(_loc11_ && Boolean(_loc2_)))
                                                               {
                                                                  addr431:
                                                                  if(!§§pop())
                                                                  {
                                                                     if(_loc11_ && Boolean(this))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr445:
                                                                  if(§§pop())
                                                                  {
                                                                     if(!(_loc10_ || Boolean(_loc1_)))
                                                                     {
                                                                        continue;
                                                                     }
                                                                  }
                                                                  _hasPlugins = true;
                                                                  if(_loc11_)
                                                                  {
                                                                     addr515:
                                                                     this.propTweenLookup[_loc1_] = this.cachedPT1;
                                                                     continue;
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         §§pop();
                                                         if(!_loc10_)
                                                         {
                                                            continue;
                                                         }
                                                         addr442:
                                                         §§goto(addr445);
                                                         §§push(Boolean(_loc3_.onEnable));
                                                      }
                                                      continue;
                                                   }
                                                   _notifyPluginsOfEnabled = true;
                                                   if(_loc10_)
                                                   {
                                                      §§goto(addr445);
                                                   }
                                                   §§goto(addr515);
                                                }
                                                else
                                                {
                                                   §§push(_loc1_);
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                      §§push(§§pop() in plugins);
                                                      if(_loc10_)
                                                      {
                                                      }
                                                      §§goto(addr445);
                                                   }
                                                }
                                                addr316:
                                                §§push("_MULTIPLE_");
                                             }
                                             §§push(§§pop());
                                             if(_loc10_)
                                             {
                                             }
                                             §§goto(addr431);
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc10_)
                                             {
                                                addr244:
                                                §§pop();
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   _loc3_ = new (plugins[_loc1_] as Class)();
                                                   §§push(Boolean(_loc3_.onInitTween(this.target,this.vars[_loc1_],this)));
                                                }
                                                §§goto(addr281);
                                             }
                                             §§goto(addr417);
                                          }
                                          if(§§pop())
                                          {
                                             if(!(_loc11_ && _loc3_))
                                             {
                                                §§goto(addr281);
                                             }
                                             §§goto(addr420);
                                          }
                                          else
                                          {
                                             this.cachedPT1 = new PropTween(this.target,_loc1_,Number(this.target[_loc1_]),typeof this.vars[_loc1_] == "number" ? Number(this.vars[_loc1_]) - this.target[_loc1_] : Number(this.vars[_loc1_]),_loc1_,false,this.cachedPT1);
                                             if(!(_loc10_ || Boolean(this)))
                                             {
                                                continue;
                                             }
                                          }
                                          §§goto(addr515);
                                       }
                                       §§pop();
                                       if(!(_loc11_ && _loc3_))
                                       {
                                          §§push(this.target is TweenCore);
                                          if(_loc10_)
                                          {
                                          }
                                          §§goto(addr214);
                                       }
                                       addr320:
                                       §§push(int(_loc3_.overwriteProps.length));
                                       if(!(_loc11_ && Boolean(this)))
                                       {
                                          _loc2_ = §§pop();
                                          if(!(_loc11_ && Boolean(_loc2_)))
                                          {
                                             loop1:
                                             while(true)
                                             {
                                                §§push(_loc2_);
                                                if(_loc11_ && _loc3_)
                                                {
                                                }
                                                addr387:
                                                while(true)
                                                {
                                                   §§push(-1);
                                                   addr388:
                                                   while(true)
                                                   {
                                                      if(§§pop() <= §§pop())
                                                      {
                                                         break loop1;
                                                      }
                                                      this.propTweenLookup[_loc3_.overwriteProps[_loc2_]] = this.cachedPT1;
                                                      if(!_loc11_)
                                                      {
                                                         continue loop1;
                                                      }
                                                      continue loop0;
                                                   }
                                                }
                                             }
                                             if(_loc11_)
                                             {
                                             }
                                             addr352:
                                          }
                                          §§goto(addr442);
                                       }
                                       while(true)
                                       {
                                          §§push(§§pop() - 1);
                                          if(!(_loc11_ && Boolean(_loc1_)))
                                          {
                                             §§push(§§pop());
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                                §§push(§§pop());
                                                if(_loc10_)
                                                {
                                                }
                                                §§goto(addr388);
                                             }
                                             _loc2_ = §§pop();
                                          }
                                          §§goto(addr387);
                                       }
                                    }
                                    if(§§pop() == §§pop())
                                    {
                                       if(_loc10_)
                                       {
                                          §§goto(addr320);
                                       }
                                       §§goto(addr442);
                                    }
                                    else
                                    {
                                       this.propTweenLookup[this.cachedPT1.name] = this.cachedPT1;
                                       if(!_loc11_)
                                       {
                                          addr402:
                                          if(_loc3_.priority)
                                          {
                                             if(!_loc10_)
                                             {
                                                continue;
                                             }
                                             §§goto(addr409);
                                             §§push(this.cachedPT1);
                                          }
                                          §§goto(addr420);
                                       }
                                    }
                                    §§goto(addr515);
                                 }
                                 §§goto(addr402);
                              }
                              §§push(§§pop() in _reservedProps);
                              if(!_loc11_)
                              {
                                 §§push(§§pop());
                                 if(_loc10_ || Boolean(_loc2_))
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc11_ && Boolean(this)))
                                       {
                                          §§pop();
                                          if(_loc10_ || _loc3_)
                                          {
                                             §§push(_loc1_);
                                             if(!(_loc11_ && Boolean(_loc1_)))
                                             {
                                                §§goto(addr168);
                                             }
                                             §§goto(addr316);
                                          }
                                          §§goto(addr352);
                                       }
                                    }
                                    §§goto(addr217);
                                 }
                                 §§goto(addr431);
                              }
                              §§goto(addr244);
                           }
                           if(!(_loc11_ && Boolean(_loc1_)))
                           {
                              §§push(_loc4_);
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc11_)
                                    {
                                       onPluginEvent("onInitAllProps",this);
                                       if(_loc10_ || Boolean(this))
                                       {
                                       }
                                       addr632:
                                       killVars(_overwrittenProps);
                                       if(!(_loc11_ && Boolean(_loc2_)))
                                       {
                                          §§push(this.cachedPT1);
                                          if(!(_loc11_ && _loc3_))
                                          {
                                             addr651:
                                             if(§§pop() == null)
                                             {
                                                if(!(_loc11_ && _loc3_))
                                                {
                                                   this.setEnabled(false,false);
                                                   if(_loc10_ || Boolean(this))
                                                   {
                                                   }
                                                   addr737:
                                                   addr741:
                                                   if(_loc5_.length > 1)
                                                   {
                                                      if(!(_loc11_ && Boolean(this)))
                                                      {
                                                         addr756:
                                                         if(overwriteManager.manageOverwrites(this,this.propTweenLookup,_loc5_,_overwrite))
                                                         {
                                                            if(_loc10_ || Boolean(_loc1_))
                                                            {
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr778);
                                                   }
                                                   §§goto(addr775);
                                                }
                                                §§goto(addr771);
                                             }
                                             addr671:
                                             §§push(_overwrite > 1);
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                             }
                                             addr705:
                                             §§pop();
                                             if(_loc10_ || Boolean(_loc2_))
                                             {
                                             }
                                             §§goto(addr737);
                                          }
                                          addr694:
                                          §§push(§§pop());
                                          if(_loc10_)
                                          {
                                             §§push(§§pop());
                                             if(!_loc11_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc10_)
                                                   {
                                                      §§goto(addr705);
                                                   }
                                                   §§goto(addr734);
                                                }
                                                addr725:
                                                §§push(§§pop());
                                             }
                                             if(§§pop())
                                             {
                                                if(!(_loc11_ && Boolean(this)))
                                                {
                                                   addr734:
                                                   §§pop();
                                                   if(_loc10_)
                                                   {
                                                      §§goto(addr737);
                                                   }
                                                   §§goto(addr771);
                                                }
                                             }
                                          }
                                          §§goto(addr741);
                                       }
                                       §§goto(addr725);
                                       _loc5_ = masterList[this.target];
                                       §§push(_loc5_);
                                    }
                                 }
                                 if(this.vars.runBackwards)
                                 {
                                    if(_loc11_)
                                    {
                                    }
                                    §§goto(addr671);
                                 }
                                 §§goto(addr611);
                              }
                              §§push(§§pop());
                              if(§§pop())
                              {
                                 §§pop();
                                 if(!(_loc11_ && _loc3_))
                                 {
                                    §§goto(addr694);
                                    §§push(this.cachedPT1);
                                 }
                                 §§goto(addr737);
                              }
                              §§goto(addr694);
                           }
                           §§push(this.cachedPT1);
                           if(!(_loc11_ && _loc3_))
                           {
                              _loc6_ = §§pop();
                              if(!_loc11_)
                              {
                                 while(_loc6_)
                                 {
                                    §§push(_loc6_);
                                    §§push(_loc6_.start);
                                    if(_loc10_)
                                    {
                                       §§push(§§pop() + _loc6_.change);
                                    }
                                    §§pop().start = §§pop();
                                    if(_loc11_)
                                    {
                                       break;
                                    }
                                    §§push(_loc6_);
                                    §§push(_loc6_.change);
                                    if(!(_loc11_ && _loc3_))
                                    {
                                       §§push(-§§pop());
                                    }
                                    §§pop().change = §§pop();
                                    if(!(_loc10_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    _loc6_ = _loc6_.nextNode;
                                 }
                              }
                              addr611:
                              _hasUpdate = Boolean(this.vars.onUpdate != null);
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 if(_overwrittenProps)
                                 {
                                    if(_loc10_)
                                    {
                                       §§goto(addr632);
                                    }
                                    §§goto(addr756);
                                 }
                                 §§goto(addr671);
                              }
                              addr771:
                              init();
                              if(!_loc11_)
                              {
                                 addr775:
                                 this.initted = true;
                                 §§goto(addr778);
                              }
                              addr778:
                              return;
                           }
                           §§goto(addr651);
                        }
                     }
                  }
                  this.cachedPT1 = null;
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     addr104:
                     this.propTweenLookup = {};
                  }
                  §§goto(addr107);
               }
            }
            if(typeof this.vars.ease == "function")
            {
               if(_loc10_)
               {
                  §§goto(addr65);
               }
               §§goto(addr107);
            }
            §§goto(addr77);
         }
         _ease = easeProxy;
         if(_loc10_)
         {
            §§goto(addr65);
         }
         §§goto(addr104);
      }
      
      public function killVars(param1:Object, param2:Boolean = true) : Boolean
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc3_:* = null;
         var _loc4_:PropTween = null;
         var _loc5_:* = false;
         if(_loc9_ || Boolean(param1))
         {
            if(_overwrittenProps == null)
            {
               if(_loc9_)
               {
               }
            }
            §§goto(addr37);
         }
         _overwrittenProps = {};
         addr37:
         var _loc6_:* = 0;
         var _loc7_:* = param1;
         for(_loc6_ in _loc7_)
         {
            §§push(_loc6_);
            if(!_loc8_)
            {
               _loc3_ = §§pop();
               addr398:
               if(!_loc8_)
               {
                  §§push(_loc3_);
               }
               _overwrittenProps[_loc3_] = 1;
               continue;
            }
            §§push(§§pop() in propTweenLookup);
            if(_loc9_)
            {
               if(§§pop())
               {
                  if(!(_loc9_ || Boolean(param1)))
                  {
                     continue;
                  }
                  _loc4_ = propTweenLookup[_loc3_];
                  §§push(_loc4_.isPlugin);
                  if(_loc9_ || param2)
                  {
                     §§push(§§pop());
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        §§push(§§pop());
                        if(!(_loc8_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(!_loc8_)
                              {
                                 §§pop();
                                 if(_loc9_)
                                 {
                                    §§push(_loc4_.name);
                                    if(_loc9_)
                                    {
                                       §§push("_MULTIPLE_");
                                       if(!(_loc8_ && Boolean(this)))
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(_loc8_ && Boolean(this))
                                          {
                                          }
                                          addr177:
                                          §§pop();
                                          if(!_loc8_)
                                          {
                                             §§push(_loc4_.name);
                                             if(_loc9_ || Boolean(this))
                                             {
                                             }
                                             addr220:
                                             if(§§pop() != "_MULTIPLE_")
                                             {
                                                if(!_loc8_)
                                                {
                                                   §§push(_loc4_.nextNode);
                                                   if(_loc9_ || param2)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         addr290:
                                                         if(_loc9_ || Boolean(_loc3_))
                                                         {
                                                            addr241:
                                                            §§push(_loc4_.nextNode);
                                                         }
                                                         §§push(_loc4_.isPlugin);
                                                         if(_loc9_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc9_)
                                                            {
                                                            }
                                                            addr358:
                                                            §§pop();
                                                         }
                                                      }
                                                      addr248:
                                                      §§push(_loc4_.prevNode);
                                                      if(!_loc8_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!_loc8_)
                                                            {
                                                               §§push(_loc4_.prevNode);
                                                            }
                                                         }
                                                         else if(this.cachedPT1 == _loc4_)
                                                         {
                                                            if(!(_loc8_ && Boolean(this)))
                                                            {
                                                               this.cachedPT1 = _loc4_.nextNode;
                                                               if(_loc8_ && Boolean(param1))
                                                               {
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr290);
                                                      }
                                                      §§pop().nextNode = _loc4_.nextNode;
                                                      if(!(_loc8_ && Boolean(this)))
                                                      {
                                                         addr267:
                                                         §§goto(addr290);
                                                      }
                                                      §§goto(addr358);
                                                      §§push(delete propTweenLookup[_loc3_]);
                                                   }
                                                   §§pop().prevNode = _loc4_.prevNode;
                                                   if(!_loc8_)
                                                   {
                                                      §§goto(addr248);
                                                   }
                                                   §§goto(addr267);
                                                }
                                             }
                                          }
                                          addr323:
                                          _loc4_.target.onDisable();
                                          if(_loc9_)
                                          {
                                          }
                                          §§goto(addr248);
                                       }
                                       addr204:
                                       §§push(§§pop() == §§pop());
                                       if(!_loc8_)
                                       {
                                          addr207:
                                          if(§§pop())
                                          {
                                             if(_loc9_)
                                             {
                                                addr210:
                                                §§push(delete propTweenLookup[_loc3_]);
                                                if(!_loc8_)
                                                {
                                                   §§pop();
                                                   if(_loc9_)
                                                   {
                                                   }
                                                   §§goto(addr323);
                                                }
                                                if(§§pop())
                                                {
                                                   if(_loc9_)
                                                   {
                                                      §§goto(addr323);
                                                   }
                                                   addr339:
                                                   §§push(true);
                                                   if(_loc9_ || Boolean(_loc3_))
                                                   {
                                                      _loc5_ = §§pop();
                                                      if(_loc9_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr358);
                                                }
                                                §§goto(addr248);
                                             }
                                             §§goto(addr241);
                                          }
                                          addr218:
                                          §§goto(addr220);
                                          §§push(_loc4_.name);
                                       }
                                    }
                                    §§push("");
                                    if(_loc9_ || Boolean(param1))
                                    {
                                       §§goto(addr204);
                                    }
                                    §§goto(addr220);
                                 }
                                 if(_loc4_.target.activeDisable)
                                 {
                                    if(!(_loc8_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr339);
                                    }
                                 }
                                 §§goto(addr248);
                              }
                           }
                           if(§§pop())
                           {
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 _loc4_.target.killProps(param1);
                                 if(!(_loc8_ && Boolean(this)))
                                 {
                                    if(_loc4_.target.overwriteProps.length == 0)
                                    {
                                       if(!(_loc8_ && Boolean(this)))
                                       {
                                          _loc4_.name = "";
                                          if(_loc9_)
                                          {
                                          }
                                       }
                                       §§goto(addr210);
                                    }
                                    §§push(_loc3_);
                                    if(_loc9_)
                                    {
                                       §§push(§§pop() == _loc4_.target.propName);
                                       if(!_loc8_)
                                       {
                                          §§push(!§§pop());
                                          if(!_loc8_)
                                          {
                                             §§push(§§pop());
                                             if(_loc8_)
                                             {
                                             }
                                             addr298:
                                             if(§§pop())
                                             {
                                                if(_loc9_ || Boolean(this))
                                                {
                                                }
                                                §§goto(addr358);
                                             }
                                          }
                                          §§goto(addr177);
                                       }
                                       §§goto(addr210);
                                    }
                                    §§goto(addr220);
                                 }
                              }
                              §§goto(addr248);
                           }
                           §§goto(addr218);
                        }
                        if(!§§pop())
                        {
                           if(_loc9_)
                           {
                              §§goto(addr177);
                           }
                        }
                        §§goto(addr207);
                     }
                     §§pop();
                     if(_loc9_ || param2)
                     {
                        §§push(Boolean(_loc4_.target.onDisable));
                        if(!_loc8_)
                        {
                           §§goto(addr210);
                        }
                        §§goto(addr358);
                     }
                     §§goto(addr177);
                  }
                  §§goto(addr298);
                  §§push(§§pop());
               }
               §§push(param2);
               if(!(_loc8_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(_loc9_)
                  {
                  }
                  addr395:
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(!_loc9_)
                  {
                     continue;
                  }
                  §§goto(addr398);
               }
            }
            if(§§pop())
            {
               if(_loc9_ || Boolean(this))
               {
                  §§pop();
                  if(_loc9_)
                  {
                     §§push(param1 == _overwrittenProps);
                     if(_loc9_)
                     {
                     }
                  }
                  §§goto(addr398);
               }
               §§push(!§§pop());
            }
            §§goto(addr395);
         }
         return _loc5_;
      }
      
      override public function invalidate() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(_notifyPluginsOfEnabled);
            if(!_loc3_)
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr36:
               if(§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                     onPluginEvent("onDisable",this);
                     if(_loc3_)
                     {
                     }
                     addr116:
                     this.propTweenLookup = {};
                  }
               }
               this.cachedPT1 = null;
               if(_loc2_)
               {
                  addr62:
                  _overwrittenProps = null;
                  if(!(_loc3_ && _loc1_))
                  {
                     var _loc1_:*;
                     _notifyPluginsOfEnabled = _loc1_ = false;
                     §§push(§§findproperty(_hasUpdate));
                     §§push(this);
                     §§push(this);
                     §§push(_loc1_);
                     if(!_loc3_)
                     {
                        _loc1_ = §§pop();
                        §§push(_loc1_);
                     }
                     §§pop().active = §§pop();
                     §§push(_loc1_);
                     if(_loc2_ || _loc1_)
                     {
                        _loc1_ = §§pop();
                        §§push(_loc1_);
                     }
                     §§pop().initted = §§pop();
                     §§pop()._hasUpdate = _loc1_;
                     if(_loc2_ || _loc1_)
                     {
                     }
                  }
               }
               §§goto(addr116);
            }
            §§pop();
            if(!_loc3_)
            {
               §§goto(addr36);
               §§push(Boolean(this.cachedPT1));
            }
            §§goto(addr62);
         }
      }
   }
}

