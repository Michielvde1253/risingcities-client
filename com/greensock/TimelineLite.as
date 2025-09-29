package com.greensock
{
   import com.greensock.core.*;
   
   public class TimelineLite extends SimpleTimeline
   {
      public static const version:Number = 1.672;
      
      private static var _overwriteMode:int;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         version = 1.672;
         if(_loc2_)
         {
            §§push(§§findproperty(_overwriteMode));
            if(!_loc1_)
            {
               addr65:
               if(!OverwriteManager.enabled)
               {
                  §§push(OverwriteManager.init(2));
                  if(_loc2_)
                  {
                     addr64:
                     §§push(§§pop());
                  }
               }
               §§pop()._overwriteMode = §§pop();
            }
            §§push(OverwriteManager.mode);
            if(_loc2_)
            {
               §§push(§§pop());
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr65);
            }
            §§goto(addr64);
         }
      }
      
      protected var _endCaps:Array;
      
      protected var _labels:Object;
      
      public function TimelineLite(param1:Object = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super(param1);
            if(_loc3_)
            {
            }
            §§goto(addr117);
         }
         _endCaps = [null,null];
         if(!(_loc3_ && Boolean(this)))
         {
            _labels = {};
            if(_loc2_)
            {
            }
            §§goto(addr55);
         }
         this.autoRemoveChildren = Boolean(this.vars.autoRemoveChildren == true);
         if(!_loc3_)
         {
            addr55:
            _hasUpdate = Boolean(typeof this.vars.onUpdate == "function");
            if(_loc2_)
            {
               if(this.vars.tweens is Array)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.insertMultiple(this.vars.tweens,0,this.vars.align != null ? this.vars.align : "normal",!!this.vars.stagger ? Number(this.vars.stagger) : 0);
                  }
               }
            }
            §§goto(addr117);
         }
         addr117:
      }
      
      public function set timeScale(param1:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(param1);
            if(_loc4_)
            {
               if(§§pop() == 0)
               {
                  if(_loc4_ || _loc2_)
                  {
                  }
                  addr71:
                  §§push(this.cachedPauseTime);
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               addr47:
               §§push(Boolean(this.cachedPauseTime));
               if(!_loc3_)
               {
                  if(!§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           addr59:
                           §§push(this.cachedPauseTime == 0);
                        }
                        §§goto(addr71);
                     }
                  }
               }
               if(§§pop())
               {
                  §§goto(addr71);
               }
               else
               {
                  §§push(this.timeline.cachedTotalTime);
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr89);
            }
            addr88:
            addr89:
            var _loc2_:* = §§pop();
            if(_loc4_)
            {
               §§push(this);
               §§push(_loc2_);
               if(_loc4_ || Boolean(param1))
               {
                  §§push(_loc2_);
                  if(_loc4_ || _loc3_)
                  {
                     §§push(§§pop() - this.cachedStartTime);
                     if(_loc4_)
                     {
                        §§push(§§pop() * this.cachedTimeScale);
                        if(_loc4_)
                        {
                        }
                     }
                     addr128:
                     §§push(§§pop() - §§pop());
                  }
                  §§goto(addr128);
                  §§push(§§pop() / param1);
               }
               §§pop().cachedStartTime = §§pop();
               if(!_loc3_)
               {
                  this.cachedTimeScale = param1;
                  if(_loc4_ || _loc2_)
                  {
                  }
                  §§goto(addr145);
               }
            }
            setDirtyCache(false);
            addr145:
            return;
            §§push(§§pop());
         }
         §§push(0.0001);
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(§§pop());
            if(_loc4_)
            {
               param1 = §§pop();
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr47);
               }
               §§goto(addr59);
            }
            §§goto(addr47);
         }
         §§goto(addr88);
      }
      
      public function stop() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.paused = true;
         }
      }
      
      override public function renderTime(param1:Number, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc8_:TweenCore = null;
         var _loc9_:* = false;
         var _loc10_:* = false;
         var _loc11_:TweenCore = null;
         var _loc12_:* = NaN;
         if(!(_loc15_ && Boolean(param1)))
         {
            if(this.gc)
            {
               if(_loc15_ && param2)
               {
               }
               addr83:
               this.active = true;
               if(!_loc15_)
               {
                  addr105:
                  addr88:
                  if(!this.cacheIsDirty)
                  {
                     §§push(this.cachedTotalDuration);
                     if(_loc16_)
                     {
                        addr104:
                        §§push(§§pop());
                     }
                  }
                  var _loc4_:* = §§pop();
                  var _loc5_:Number = this.cachedTime;
                  var _loc6_:Number = this.cachedStartTime;
                  var _loc7_:Number = this.cachedTimeScale;
                  var _loc13_:Boolean = this.cachedPaused;
                  if(!_loc15_)
                  {
                     §§push(param1);
                     if(!_loc15_)
                     {
                        if(§§pop() >= _loc4_)
                        {
                           if(!(_loc15_ && param2))
                           {
                              §§push(_rawPrevTime <= _loc4_);
                              if(_loc16_ || param2)
                              {
                                 §§push(§§pop());
                                 if(_loc16_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc16_)
                                       {
                                          §§pop();
                                          if(_loc16_ || Boolean(this))
                                          {
                                             §§push(_rawPrevTime == param1);
                                             if(!_loc15_)
                                             {
                                                §§push(!§§pop());
                                                if(_loc15_ && param2)
                                                {
                                                }
                                                addr311:
                                                §§pop();
                                                if(_loc16_ || param3)
                                                {
                                                   §§push(_rawPrevTime < 0);
                                                   if(_loc16_)
                                                   {
                                                      addr324:
                                                      if(§§pop())
                                                      {
                                                         if(_loc16_)
                                                         {
                                                         }
                                                         addr577:
                                                         if(this.cachedReversed)
                                                         {
                                                            if(_loc16_)
                                                            {
                                                               §§push(true);
                                                               if(_loc16_ || param3)
                                                               {
                                                                  _loc9_ = §§pop();
                                                                  if(_loc15_)
                                                                  {
                                                                  }
                                                                  addr682:
                                                                  §§push(_loc5_);
                                                                  if(_loc16_)
                                                                  {
                                                                     addr685:
                                                                     §§push(0);
                                                                     if(_loc16_ || Boolean(this))
                                                                     {
                                                                        §§push(§§pop() == §§pop());
                                                                        if(!_loc15_)
                                                                        {
                                                                           addr696:
                                                                           §§push(§§pop());
                                                                           if(§§pop())
                                                                           {
                                                                              §§pop();
                                                                              addr819:
                                                                              addr1358:
                                                                              if(!(_loc15_ && Boolean(this)))
                                                                              {
                                                                                 addr707:
                                                                                 §§push(this.vars.onStart);
                                                                              }
                                                                              §§push(_hasUpdate);
                                                                              if(_loc16_)
                                                                              {
                                                                                 §§push(§§pop());
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc16_ || Boolean(param1))
                                                                                       {
                                                                                          §§pop();
                                                                                          if(_loc16_ || Boolean(this))
                                                                                          {
                                                                                             addr1488:
                                                                                             §§push(param2);
                                                                                             if(_loc16_ || Boolean(param1))
                                                                                             {
                                                                                                §§push(!§§pop());
                                                                                                if(_loc15_)
                                                                                                {
                                                                                                }
                                                                                                addr1499:
                                                                                                §§pop();
                                                                                                if(!(_loc15_ && Boolean(this)))
                                                                                                {
                                                                                                   §§goto(addr1508);
                                                                                                }
                                                                                                §§push(this.cachedTime == 0);
                                                                                             }
                                                                                             §§push(§§pop());
                                                                                             if(_loc16_)
                                                                                             {
                                                                                                if(§§pop())
                                                                                                {
                                                                                                   if(!(_loc15_ && Boolean(param1)))
                                                                                                   {
                                                                                                      §§goto(addr1499);
                                                                                                   }
                                                                                                   §§goto(addr1520);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1520);
                                                                                          }
                                                                                          addr1410:
                                                                                          §§push(_loc9_);
                                                                                          if(!(_loc15_ && Boolean(this)))
                                                                                          {
                                                                                             §§push(§§pop());
                                                                                             if(_loc15_)
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr1499);
                                                                                          }
                                                                                          §§push(§§pop());
                                                                                          if(!_loc15_)
                                                                                          {
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(_loc16_)
                                                                                                {
                                                                                                   §§pop();
                                                                                                   if(_loc16_ || param3)
                                                                                                   {
                                                                                                      §§push(_loc6_);
                                                                                                      if(!(_loc15_ && Boolean(this)))
                                                                                                      {
                                                                                                         §§push(§§pop() == this.cachedStartTime);
                                                                                                         if(_loc16_ || param3)
                                                                                                         {
                                                                                                         }
                                                                                                         §§goto(addr1499);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr1508);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1488);
                                                                                          }
                                                                                          §§goto(addr1520);
                                                                                       }
                                                                                       §§push(§§pop());
                                                                                       if(_loc16_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr1520);
                                                                                    }
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc16_ || param3)
                                                                                       {
                                                                                          this.vars.onUpdate.apply(null,this.vars.onUpdateParams);
                                                                                          if(_loc15_)
                                                                                          {
                                                                                          }
                                                                                          addr1472:
                                                                                          §§push(_loc7_);
                                                                                          if(!_loc15_)
                                                                                          {
                                                                                             §§push(§§pop() == this.cachedTimeScale);
                                                                                             if(_loc16_)
                                                                                             {
                                                                                                §§push(!§§pop());
                                                                                                if(!(_loc15_ && Boolean(param1)))
                                                                                                {
                                                                                                   §§goto(addr1488);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1520);
                                                                                          }
                                                                                          §§goto(addr1508);
                                                                                       }
                                                                                       addr1508:
                                                                                       §§goto(addr1507);
                                                                                    }
                                                                                    §§goto(addr1410);
                                                                                 }
                                                                                 if(!§§pop())
                                                                                 {
                                                                                    if(!(_loc15_ && param2))
                                                                                    {
                                                                                       §§pop();
                                                                                       if(_loc16_ || Boolean(this))
                                                                                       {
                                                                                          §§goto(addr1472);
                                                                                       }
                                                                                       addr1507:
                                                                                       §§push(_loc4_ >= this.totalDuration);
                                                                                       if(_loc16_)
                                                                                       {
                                                                                          addr1520:
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             if(_loc15_ && Boolean(param1))
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       §§pop();
                                                                                       if(_loc16_)
                                                                                       {
                                                                                       }
                                                                                       return;
                                                                                    }
                                                                                    §§goto(addr1499);
                                                                                 }
                                                                                 §§goto(addr1488);
                                                                              }
                                                                              if(§§pop())
                                                                              {
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    complete(true,param2);
                                                                                 }
                                                                              }
                                                                              §§goto(addr1508);
                                                                           }
                                                                           §§push(§§pop());
                                                                           if(_loc16_ || Boolean(param1))
                                                                           {
                                                                              addr720:
                                                                              §§push(§§pop());
                                                                              if(!_loc15_)
                                                                              {
                                                                                 addr723:
                                                                                 if(§§pop())
                                                                                 {
                                                                                    if(!(_loc15_ && Boolean(param1)))
                                                                                    {
                                                                                       addr731:
                                                                                       §§pop();
                                                                                       addr776:
                                                                                       if(_loc16_)
                                                                                       {
                                                                                          addr734:
                                                                                          §§push(this.cachedTime == 0);
                                                                                          if(_loc16_)
                                                                                          {
                                                                                             addr740:
                                                                                             §§push(!§§pop());
                                                                                             if(_loc16_)
                                                                                             {
                                                                                             }
                                                                                             addr779:
                                                                                             §§push(!§§pop());
                                                                                             if(_loc15_ && param3)
                                                                                             {
                                                                                             }
                                                                                             addr811:
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(!(_loc15_ && Boolean(param1)))
                                                                                                {
                                                                                                   §§goto(addr819);
                                                                                                }
                                                                                                §§goto(addr1358);
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                §§push(this.cachedTime - _loc5_);
                                                                                             }
                                                                                             addr826:
                                                                                             _loc8_ = _firstChild;
                                                                                             for(; _loc8_; _loc8_ = _loc11_)
                                                                                             {
                                                                                                _loc11_ = _loc8_.nextNode;
                                                                                                if(_loc15_)
                                                                                                {
                                                                                                   continue;
                                                                                                }
                                                                                                §§push(this.cachedPaused);
                                                                                                if(_loc16_)
                                                                                                {
                                                                                                   §§push(§§pop());
                                                                                                   if(!(_loc15_ && param3))
                                                                                                   {
                                                                                                      if(§§pop())
                                                                                                      {
                                                                                                         if(_loc16_)
                                                                                                         {
                                                                                                            §§pop();
                                                                                                            if(_loc16_ || param3)
                                                                                                            {
                                                                                                               §§push(_loc13_);
                                                                                                               if(!(_loc15_ && param3))
                                                                                                               {
                                                                                                                  §§push(!§§pop());
                                                                                                                  if(_loc15_)
                                                                                                                  {
                                                                                                                  }
                                                                                                               }
                                                                                                               addr969:
                                                                                                               §§push(!§§pop());
                                                                                                               if(!_loc15_)
                                                                                                               {
                                                                                                                  addr972:
                                                                                                                  if(!§§pop())
                                                                                                                  {
                                                                                                                     continue;
                                                                                                                  }
                                                                                                                  if(!_loc15_)
                                                                                                                  {
                                                                                                                     addr975:
                                                                                                                     §§push(_loc8_.cachedReversed);
                                                                                                                     if(!_loc15_)
                                                                                                                     {
                                                                                                                        addr979:
                                                                                                                        if(!§§pop())
                                                                                                                        {
                                                                                                                           if(!(_loc16_ || param3))
                                                                                                                           {
                                                                                                                              continue;
                                                                                                                           }
                                                                                                                           addr987:
                                                                                                                           §§push(_loc8_);
                                                                                                                           §§push(this.cachedTime - _loc8_.cachedStartTime);
                                                                                                                           if(_loc16_)
                                                                                                                           {
                                                                                                                              §§push(§§pop() * _loc8_.cachedTimeScale);
                                                                                                                           }
                                                                                                                           §§pop().renderTime(§§pop(),param2,false);
                                                                                                                           if(_loc16_ || param3)
                                                                                                                           {
                                                                                                                              addr1008:
                                                                                                                              continue;
                                                                                                                           }
                                                                                                                        }
                                                                                                                        else
                                                                                                                        {
                                                                                                                           §§push(_loc8_.cacheIsDirty);
                                                                                                                        }
                                                                                                                        addr1053:
                                                                                                                        §§push(_loc8_);
                                                                                                                        §§push(_loc12_);
                                                                                                                        if(!_loc15_)
                                                                                                                        {
                                                                                                                           §§push(this.cachedTime - _loc8_.cachedStartTime);
                                                                                                                           if(!(_loc15_ && Boolean(this)))
                                                                                                                           {
                                                                                                                              §§push(§§pop() * _loc8_.cachedTimeScale);
                                                                                                                           }
                                                                                                                           §§push(§§pop() - §§pop());
                                                                                                                        }
                                                                                                                        §§pop().renderTime(§§pop(),param2,false);
                                                                                                                        continue;
                                                                                                                     }
                                                                                                                  }
                                                                                                                  addr1014:
                                                                                                                  §§push(_loc8_.totalDuration);
                                                                                                                  if(!_loc15_)
                                                                                                                  {
                                                                                                                     §§push(§§pop());
                                                                                                                     if(_loc15_ && param2)
                                                                                                                     {
                                                                                                                        addr1036:
                                                                                                                        §§push(§§pop());
                                                                                                                        if(_loc15_ && param2)
                                                                                                                        {
                                                                                                                        }
                                                                                                                     }
                                                                                                                     addr1045:
                                                                                                                     _loc12_ = §§pop();
                                                                                                                     if(_loc15_ && param3)
                                                                                                                     {
                                                                                                                        continue;
                                                                                                                     }
                                                                                                                     §§goto(addr1053);
                                                                                                                  }
                                                                                                                  §§goto(addr1045);
                                                                                                                  §§push(§§pop());
                                                                                                               }
                                                                                                               if(§§pop())
                                                                                                               {
                                                                                                                  if(_loc16_)
                                                                                                                  {
                                                                                                                     §§goto(addr1014);
                                                                                                                  }
                                                                                                                  §§goto(addr1053);
                                                                                                               }
                                                                                                               else
                                                                                                               {
                                                                                                                  §§push(_loc8_.cachedTotalDuration);
                                                                                                                  if(_loc16_ || param2)
                                                                                                                  {
                                                                                                                     §§goto(addr1036);
                                                                                                                  }
                                                                                                               }
                                                                                                               §§goto(addr1045);
                                                                                                            }
                                                                                                            addr960:
                                                                                                            §§push(_loc8_.gc);
                                                                                                            if(_loc16_ || Boolean(param1))
                                                                                                            {
                                                                                                               §§goto(addr969);
                                                                                                            }
                                                                                                            §§goto(addr979);
                                                                                                         }
                                                                                                         addr943:
                                                                                                         if(§§pop())
                                                                                                         {
                                                                                                            if(!(_loc15_ && Boolean(param1)))
                                                                                                            {
                                                                                                               addr952:
                                                                                                               §§pop();
                                                                                                               if(_loc16_ || param2)
                                                                                                               {
                                                                                                                  §§goto(addr960);
                                                                                                               }
                                                                                                               §§goto(addr1008);
                                                                                                            }
                                                                                                            §§goto(addr969);
                                                                                                         }
                                                                                                         §§goto(addr972);
                                                                                                      }
                                                                                                      if(§§pop())
                                                                                                      {
                                                                                                         if(_loc16_ || Boolean(this))
                                                                                                         {
                                                                                                            break;
                                                                                                         }
                                                                                                         §§goto(addr987);
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         §§push(_loc8_.active);
                                                                                                         if(_loc16_)
                                                                                                         {
                                                                                                            §§push(§§pop());
                                                                                                            if(_loc15_)
                                                                                                            {
                                                                                                            }
                                                                                                            addr926:
                                                                                                            §§pop();
                                                                                                            if(_loc16_ || Boolean(this))
                                                                                                            {
                                                                                                               §§push(_loc8_.cachedStartTime);
                                                                                                               if(!_loc15_)
                                                                                                               {
                                                                                                                  §§push(§§pop() <= this.cachedTime);
                                                                                                                  if(!_loc15_)
                                                                                                                  {
                                                                                                                     §§goto(addr943);
                                                                                                                  }
                                                                                                                  §§goto(addr952);
                                                                                                               }
                                                                                                               §§goto(addr1014);
                                                                                                            }
                                                                                                            §§goto(addr987);
                                                                                                         }
                                                                                                      }
                                                                                                      §§goto(addr979);
                                                                                                   }
                                                                                                   addr892:
                                                                                                   if(!§§pop())
                                                                                                   {
                                                                                                      if(!(_loc15_ && Boolean(param1)))
                                                                                                      {
                                                                                                         §§pop();
                                                                                                         if(_loc16_ || param2)
                                                                                                         {
                                                                                                            §§push(_loc8_.cachedPaused);
                                                                                                            if(!_loc15_)
                                                                                                            {
                                                                                                               §§push(!§§pop());
                                                                                                               if(_loc16_)
                                                                                                               {
                                                                                                               }
                                                                                                               §§goto(addr979);
                                                                                                            }
                                                                                                            §§push(§§pop());
                                                                                                            if(!_loc15_)
                                                                                                            {
                                                                                                               addr918:
                                                                                                               if(§§pop())
                                                                                                               {
                                                                                                                  if(_loc16_ || Boolean(this))
                                                                                                                  {
                                                                                                                     §§goto(addr926);
                                                                                                                  }
                                                                                                                  §§goto(addr979);
                                                                                                               }
                                                                                                            }
                                                                                                            §§goto(addr943);
                                                                                                         }
                                                                                                         §§goto(addr975);
                                                                                                      }
                                                                                                   }
                                                                                                   §§goto(addr972);
                                                                                                }
                                                                                                §§push(§§pop());
                                                                                                if(!_loc15_)
                                                                                                {
                                                                                                   §§goto(addr892);
                                                                                                }
                                                                                                §§goto(addr918);
                                                                                             }
                                                                                             §§goto(addr819);
                                                                                          }
                                                                                          addr787:
                                                                                          if(§§pop())
                                                                                          {
                                                                                             if(_loc16_ || param3)
                                                                                             {
                                                                                                addr795:
                                                                                                this.vars.onStart.apply(null,this.vars.onStartParams);
                                                                                                if(_loc15_ && param2)
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr826);
                                                                                          }
                                                                                          §§goto(addr811);
                                                                                          §§push(_loc10_);
                                                                                       }
                                                                                       §§push(param2);
                                                                                       if(!_loc15_)
                                                                                       {
                                                                                          §§goto(addr779);
                                                                                       }
                                                                                       §§goto(addr787);
                                                                                    }
                                                                                    §§push(§§pop());
                                                                                    if(_loc16_ || param2)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr787);
                                                                                 }
                                                                              }
                                                                              addr753:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc16_ || param2)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§goto(addr787);
                                                                           }
                                                                           §§goto(addr753);
                                                                           §§push(§§pop());
                                                                        }
                                                                        §§pop();
                                                                        if(!(_loc15_ && param3))
                                                                        {
                                                                           §§goto(addr776);
                                                                        }
                                                                        §§goto(addr787);
                                                                     }
                                                                     addr825:
                                                                     if(§§pop() > §§pop())
                                                                     {
                                                                        §§goto(addr779);
                                                                     }
                                                                     else
                                                                     {
                                                                        _loc8_ = _lastChild;
                                                                        if(_loc16_)
                                                                        {
                                                                           for(; _loc8_; _loc8_ = _loc11_)
                                                                           {
                                                                              _loc11_ = _loc8_.prevNode;
                                                                              if(_loc16_ || param3)
                                                                              {
                                                                                 §§push(this.cachedPaused);
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    §§push(§§pop());
                                                                                    if(!(_loc15_ && param2))
                                                                                    {
                                                                                       if(§§pop())
                                                                                       {
                                                                                          if(!_loc15_)
                                                                                          {
                                                                                             §§pop();
                                                                                             if(!(_loc15_ && Boolean(param1)))
                                                                                             {
                                                                                                §§push(_loc13_);
                                                                                                if(_loc16_ || Boolean(param1))
                                                                                                {
                                                                                                   §§push(!§§pop());
                                                                                                   if(_loc15_ && param3)
                                                                                                   {
                                                                                                   }
                                                                                                   addr1159:
                                                                                                   §§push(§§pop());
                                                                                                   if(_loc15_)
                                                                                                   {
                                                                                                   }
                                                                                                   addr1219:
                                                                                                   §§pop();
                                                                                                   if(!(_loc15_ && param3))
                                                                                                   {
                                                                                                      addr1239:
                                                                                                      §§push(_loc8_.gc);
                                                                                                      if(_loc16_ || param3)
                                                                                                      {
                                                                                                         addr1236:
                                                                                                         §§push(!§§pop());
                                                                                                         if(_loc16_)
                                                                                                         {
                                                                                                         }
                                                                                                         addr1256:
                                                                                                         if(!§§pop())
                                                                                                         {
                                                                                                            if(!(_loc15_ && Boolean(this)))
                                                                                                            {
                                                                                                               addr1264:
                                                                                                               §§push(_loc8_);
                                                                                                               §§push(this.cachedTime - _loc8_.cachedStartTime);
                                                                                                               if(!_loc15_)
                                                                                                               {
                                                                                                                  §§push(§§pop() * _loc8_.cachedTimeScale);
                                                                                                               }
                                                                                                               §§pop().renderTime(§§pop(),param2,false);
                                                                                                               if(_loc15_ && Boolean(this))
                                                                                                               {
                                                                                                               }
                                                                                                               continue;
                                                                                                            }
                                                                                                            addr1296:
                                                                                                            §§push(_loc8_.totalDuration);
                                                                                                            if(_loc16_ || Boolean(this))
                                                                                                            {
                                                                                                               §§push(§§pop());
                                                                                                               if(_loc15_)
                                                                                                               {
                                                                                                                  addr1313:
                                                                                                                  §§push(§§pop());
                                                                                                                  if(_loc16_ || param3)
                                                                                                                  {
                                                                                                                  }
                                                                                                               }
                                                                                                               addr1322:
                                                                                                               _loc12_ = §§pop();
                                                                                                               if(!(_loc16_ || param2))
                                                                                                               {
                                                                                                                  continue;
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                         else
                                                                                                         {
                                                                                                            addr1288:
                                                                                                            if(_loc8_.cacheIsDirty)
                                                                                                            {
                                                                                                               if(!(_loc16_ || Boolean(param1)))
                                                                                                               {
                                                                                                                  continue;
                                                                                                               }
                                                                                                               §§goto(addr1296);
                                                                                                            }
                                                                                                            else
                                                                                                            {
                                                                                                               §§push(_loc8_.cachedTotalDuration);
                                                                                                               if(_loc16_)
                                                                                                               {
                                                                                                                  §§goto(addr1313);
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1322);
                                                                                                         §§push(§§pop());
                                                                                                      }
                                                                                                      if(!§§pop())
                                                                                                      {
                                                                                                         continue;
                                                                                                      }
                                                                                                      if(!(_loc16_ || Boolean(this)))
                                                                                                      {
                                                                                                         continue;
                                                                                                      }
                                                                                                   }
                                                                                                   §§push(_loc8_);
                                                                                                   §§push(_loc12_);
                                                                                                   if(_loc16_ || Boolean(this))
                                                                                                   {
                                                                                                      §§push(this.cachedTime - _loc8_.cachedStartTime);
                                                                                                      if(!_loc15_)
                                                                                                      {
                                                                                                         §§push(§§pop() * _loc8_.cachedTimeScale);
                                                                                                      }
                                                                                                      §§push(§§pop() - §§pop());
                                                                                                   }
                                                                                                   §§pop().renderTime(§§pop(),param2,false);
                                                                                                   continue;
                                                                                                }
                                                                                                §§push(§§pop());
                                                                                                if(_loc16_ || Boolean(this))
                                                                                                {
                                                                                                   if(!§§pop())
                                                                                                   {
                                                                                                      if(!_loc15_)
                                                                                                      {
                                                                                                         §§pop();
                                                                                                         if(!_loc15_)
                                                                                                         {
                                                                                                            §§push(_loc8_.cachedPaused);
                                                                                                            if(!(_loc15_ && Boolean(param1)))
                                                                                                            {
                                                                                                               §§push(!§§pop());
                                                                                                               if(_loc16_)
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1296);
                                                                                                      }
                                                                                                      §§goto(addr1219);
                                                                                                   }
                                                                                                   §§goto(addr1239);
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          §§push(§§pop());
                                                                                          if(!(_loc15_ && Boolean(param1)))
                                                                                          {
                                                                                             if(§§pop())
                                                                                             {
                                                                                                if(_loc16_ || Boolean(param1))
                                                                                                {
                                                                                                   §§pop();
                                                                                                   if(_loc16_)
                                                                                                   {
                                                                                                      §§push(_loc8_.cachedStartTime);
                                                                                                      if(_loc16_)
                                                                                                      {
                                                                                                         §§push(§§pop() <= _loc5_);
                                                                                                         if(_loc16_)
                                                                                                         {
                                                                                                         }
                                                                                                         §§goto(addr1239);
                                                                                                      }
                                                                                                      §§goto(addr1322);
                                                                                                   }
                                                                                                   §§goto(addr1264);
                                                                                                }
                                                                                                §§goto(addr1236);
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                       if(§§pop())
                                                                                       {
                                                                                          if(_loc16_ || Boolean(this))
                                                                                          {
                                                                                             break;
                                                                                          }
                                                                                          §§goto(addr1296);
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(_loc8_.active);
                                                                                          if(_loc16_ || Boolean(param1))
                                                                                          {
                                                                                             §§goto(addr1159);
                                                                                          }
                                                                                          §§goto(addr1256);
                                                                                       }
                                                                                    }
                                                                                    addr1216:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc16_)
                                                                                       {
                                                                                          §§goto(addr1159);
                                                                                       }
                                                                                       §§goto(addr1288);
                                                                                    }
                                                                                    §§goto(addr1239);
                                                                                 }
                                                                                 §§goto(addr1216);
                                                                                 §§push(§§pop());
                                                                              }
                                                                              §§push(_loc8_.cachedReversed);
                                                                              if(_loc16_ || param3)
                                                                              {
                                                                                 §§goto(addr1236);
                                                                              }
                                                                              §§goto(addr1288);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr819);
                                                                  }
                                                               }
                                                               addr631:
                                                               §§push(§§pop());
                                                               if(!_loc15_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc16_ || param3)
                                                                     {
                                                                     }
                                                                     §§goto(addr696);
                                                                  }
                                                                  addr656:
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc16_)
                                                                     {
                                                                        §§goto(addr659);
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr753);
                                                            }
                                                            addr645:
                                                            §§push(param3);
                                                            if(!(_loc15_ && Boolean(this)))
                                                            {
                                                               addr653:
                                                               §§push(!§§pop());
                                                               if(!_loc15_)
                                                               {
                                                                  §§goto(addr656);
                                                               }
                                                               §§goto(addr779);
                                                            }
                                                            §§goto(addr696);
                                                         }
                                                         addr610:
                                                         _rawPrevTime = param1;
                                                         if(_loc16_ || param2)
                                                         {
                                                            addr620:
                                                            §§push(this.cachedTime == _loc5_);
                                                            if(!(_loc15_ && param2))
                                                            {
                                                               §§goto(addr631);
                                                            }
                                                            §§goto(addr656);
                                                         }
                                                         §§goto(addr645);
                                                         addr593:
                                                      }
                                                      §§goto(addr610);
                                                   }
                                                   §§pop();
                                                   if(!_loc15_)
                                                   {
                                                      §§goto(addr645);
                                                   }
                                                   addr672:
                                                   this.initted = true;
                                                   if(!(_loc15_ && param3))
                                                   {
                                                      §§goto(addr682);
                                                   }
                                                   §§goto(addr819);
                                                }
                                                addr566:
                                                §§push(true);
                                                if(!(_loc15_ && param2))
                                                {
                                                   addr574:
                                                   _loc10_ = §§pop();
                                                   if(_loc15_)
                                                   {
                                                   }
                                                   §§goto(addr577);
                                                }
                                                §§goto(addr653);
                                             }
                                             addr288:
                                             §§pop();
                                             if(!_loc15_)
                                             {
                                                §§push(param1);
                                                if(_loc15_)
                                                {
                                                }
                                             }
                                             §§push(_rawPrevTime >= 0);
                                             if(_loc16_ || Boolean(param1))
                                             {
                                             }
                                             §§goto(addr779);
                                          }
                                          addr545:
                                          this.cachedTime = 0;
                                          if(_loc16_ || param3)
                                          {
                                             forceChildrenToBeginning(0,param2);
                                             if(_loc16_ || param3)
                                             {
                                                §§goto(addr566);
                                             }
                                             §§goto(addr787);
                                          }
                                       }
                                       addr402:
                                       if(§§pop())
                                       {
                                          if(_loc16_)
                                          {
                                             addr405:
                                             §§push(true);
                                             if(!(_loc15_ && Boolean(param1)))
                                             {
                                                param3 = §§pop();
                                                if(!_loc15_)
                                                {
                                                   addr416:
                                                   §§push(true);
                                                   if(_loc16_)
                                                   {
                                                      _loc9_ = §§pop();
                                                      if(_loc15_)
                                                      {
                                                      }
                                                      §§goto(addr577);
                                                   }
                                                   §§goto(addr653);
                                                }
                                                §§goto(addr645);
                                             }
                                             §§goto(addr656);
                                          }
                                          addr540:
                                          this.cachedTotalTime = 0;
                                          if(!_loc15_)
                                          {
                                             §§goto(addr545);
                                          }
                                          §§goto(addr707);
                                       }
                                       §§push(_rawPrevTime >= 0);
                                       if(_loc16_ || param3)
                                       {
                                          §§push(§§pop());
                                          if(_loc16_ || Boolean(this))
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc15_ && param2))
                                                {
                                                   addr511:
                                                   §§pop();
                                                   if(!(_loc15_ && Boolean(param1)))
                                                   {
                                                      §§push(_rawPrevTime == param1);
                                                      if(!_loc15_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc15_ && Boolean(param1))
                                                         {
                                                         }
                                                         §§goto(addr631);
                                                      }
                                                      §§goto(addr574);
                                                   }
                                                   §§goto(addr540);
                                                }
                                                §§goto(addr696);
                                             }
                                          }
                                          §§goto(addr723);
                                       }
                                       §§goto(addr653);
                                    }
                                    if(§§pop())
                                    {
                                       if(!(_loc15_ && Boolean(param1)))
                                       {
                                          this.cachedTotalTime = this.cachedTime = _loc4_;
                                          if(_loc16_)
                                          {
                                             forceChildrenToEnd(_loc4_,param2);
                                             if(!_loc15_)
                                             {
                                                §§push(this.hasPausedChild());
                                                if(!_loc15_)
                                                {
                                                   §§push(!§§pop());
                                                   if(!_loc15_)
                                                   {
                                                      §§push(§§pop());
                                                      if(!_loc15_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc16_ || Boolean(this))
                                                            {
                                                               §§pop();
                                                               if(_loc16_ || Boolean(this))
                                                               {
                                                                  §§push(!this.cachedReversed);
                                                                  if(_loc16_)
                                                                  {
                                                                  }
                                                                  §§goto(addr574);
                                                               }
                                                            }
                                                            §§goto(addr696);
                                                         }
                                                         §§push(§§pop());
                                                         if(!(_loc15_ && Boolean(this)))
                                                         {
                                                            _loc9_ = §§pop();
                                                            if(!(_loc15_ && Boolean(this)))
                                                            {
                                                               §§push(true);
                                                               if(!_loc15_)
                                                               {
                                                                  _loc10_ = §§pop();
                                                                  if(!_loc15_)
                                                                  {
                                                                     §§push(this.cachedDuration == 0);
                                                                     if(!_loc15_)
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!_loc15_)
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(!_loc15_)
                                                                              {
                                                                                 §§pop();
                                                                                 if(!_loc15_)
                                                                                 {
                                                                                    §§push(_loc9_);
                                                                                    if(_loc16_ || Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr779);
                                                                                 }
                                                                                 §§goto(addr776);
                                                                              }
                                                                              §§goto(addr511);
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           addr386:
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc16_)
                                                                              {
                                                                              }
                                                                              §§goto(addr631);
                                                                           }
                                                                        }
                                                                        §§goto(addr402);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr383:
                                                                        §§push(§§pop());
                                                                        if(_loc16_)
                                                                        {
                                                                           §§goto(addr386);
                                                                        }
                                                                     }
                                                                     §§goto(addr753);
                                                                  }
                                                                  §§goto(addr416);
                                                               }
                                                               addr282:
                                                               §§push(§§pop());
                                                               if(_loc16_)
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(_loc16_)
                                                                     {
                                                                        §§goto(addr288);
                                                                     }
                                                                     addr442:
                                                                     §§push(§§pop());
                                                                     if(_loc15_)
                                                                     {
                                                                     }
                                                                     §§goto(addr723);
                                                                  }
                                                                  §§goto(addr324);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr363:
                                                               §§push(param1);
                                                               if(!_loc15_)
                                                               {
                                                                  §§push(0);
                                                                  if(_loc16_)
                                                                  {
                                                                     if(§§pop() < §§pop())
                                                                     {
                                                                        if(!_loc15_)
                                                                        {
                                                                           this.active = false;
                                                                           if(!_loc15_)
                                                                           {
                                                                              §§push(this.cachedDuration == 0);
                                                                              if(_loc16_)
                                                                              {
                                                                                 §§goto(addr383);
                                                                              }
                                                                              §§goto(addr656);
                                                                           }
                                                                           §§goto(addr734);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(param1);
                                                                        if(!(_loc15_ && Boolean(this)))
                                                                        {
                                                                           §§push(0);
                                                                           if(_loc16_ || Boolean(param1))
                                                                           {
                                                                              addr439:
                                                                              §§push(§§pop() == §§pop());
                                                                              if(_loc16_)
                                                                              {
                                                                                 §§goto(addr442);
                                                                              }
                                                                              §§goto(addr653);
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr825);
                                                               }
                                                            }
                                                            §§goto(addr685);
                                                         }
                                                         §§pop();
                                                         if(!_loc15_)
                                                         {
                                                            §§goto(addr288);
                                                         }
                                                         §§goto(addr405);
                                                      }
                                                      addr303:
                                                      if(!§§pop())
                                                      {
                                                         if(_loc16_ || Boolean(this))
                                                         {
                                                            §§goto(addr311);
                                                         }
                                                         §§goto(addr511);
                                                      }
                                                      §§goto(addr324);
                                                   }
                                                   §§goto(addr734);
                                                }
                                                §§push(§§pop());
                                                if(_loc16_ || Boolean(param1))
                                                {
                                                   §§goto(addr282);
                                                }
                                                §§goto(addr731);
                                             }
                                             §§goto(addr734);
                                          }
                                          §§goto(addr620);
                                       }
                                       §§goto(addr672);
                                    }
                                    §§goto(addr324);
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc16_ || Boolean(param1))
                                    {
                                       addr453:
                                       §§pop();
                                       if(!(_loc15_ && Boolean(param1)))
                                       {
                                          §§push(!this.initted);
                                          if(_loc15_)
                                          {
                                          }
                                          §§goto(addr740);
                                       }
                                       §§goto(addr620);
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc16_ || param3)
                                    {
                                       §§push(true);
                                       if(!_loc15_)
                                       {
                                          param3 = §§pop();
                                          if(_loc15_ && Boolean(param1))
                                          {
                                          }
                                          §§goto(addr577);
                                       }
                                       §§goto(addr720);
                                    }
                                    §§goto(addr659);
                                 }
                                 §§goto(addr402);
                              }
                              if(§§pop())
                              {
                                 if(!(_loc15_ && param2))
                                 {
                                    §§goto(addr540);
                                 }
                                 addr659:
                                 return;
                              }
                              §§goto(addr593);
                           }
                           §§push(true);
                           if(!_loc15_)
                           {
                              param3 = §§pop();
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 §§goto(addr324);
                              }
                              else
                              {
                                 §§goto(addr288);
                              }
                           }
                           else
                           {
                              §§goto(addr442);
                           }
                           §§goto(addr723);
                        }
                        else
                        {
                           §§push(param1);
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              §§push(0);
                              if(_loc16_ || Boolean(this))
                              {
                                 if(§§pop() <= §§pop())
                                 {
                                    if(!(_loc15_ && param2))
                                    {
                                       §§goto(addr363);
                                    }
                                    §§goto(addr819);
                                 }
                                 else
                                 {
                                    this.cachedTotalTime = this.cachedTime = param1;
                                    if(!(_loc15_ && Boolean(param1)))
                                    {
                                       §§goto(addr577);
                                    }
                                 }
                                 §§goto(addr795);
                              }
                              §§goto(addr439);
                           }
                        }
                        §§goto(addr685);
                        §§push(0);
                     }
                     §§push(0);
                     if(_loc16_)
                     {
                        §§push(§§pop() == §§pop());
                        if(!_loc15_)
                        {
                           §§push(§§pop());
                           if(!_loc15_)
                           {
                              §§goto(addr303);
                           }
                           §§goto(addr723);
                        }
                        §§goto(addr453);
                     }
                     else
                     {
                        §§goto(addr439);
                     }
                  }
                  if(!this.initted)
                  {
                     if(!(_loc15_ && param2))
                     {
                        §§goto(addr672);
                     }
                     §§goto(addr731);
                  }
                  §§goto(addr682);
               }
               §§push(this.totalDuration);
               if(_loc16_)
               {
                  §§push(§§pop());
                  if(_loc16_)
                  {
                     §§goto(addr104);
                  }
               }
               §§goto(addr105);
            }
            else
            {
               §§push(!this.active);
               if(!_loc15_)
               {
                  if(§§pop())
                  {
                     if(_loc16_ || param3)
                     {
                        §§pop();
                        if(!(_loc15_ && param2))
                        {
                           addr72:
                           §§push(!this.cachedPaused);
                        }
                        §§goto(addr83);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(_loc16_ || param2)
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr88);
         }
         this.setEnabled(true,false);
         if(!_loc16_)
         {
            §§goto(addr72);
         }
         §§goto(addr105);
      }
      
      override public function remove(param1:TweenCore, param2:Boolean = false) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || param2)
         {
            addr36:
            §§push(param1.cachedOrphan);
            if(_loc5_)
            {
               if(§§pop())
               {
                  if(_loc5_ || _loc3_)
                  {
                     return;
                  }
               }
               var _loc3_:TweenCore = this.gc ? _endCaps[0] : _firstChild;
               addr50:
               if(!_loc6_)
               {
                  addr74:
                  if(!this.gc)
                  {
                     §§push(_lastChild);
                  }
                  var _loc4_:TweenCore = §§pop();
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     §§push(param1.nextNode);
                     if(_loc5_)
                     {
                        if(§§pop())
                        {
                           addr231:
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              §§push(param1.nextNode);
                              if(!_loc6_)
                              {
                                 §§pop().prevNode = param1.prevNode;
                                 if(_loc6_)
                                 {
                                 }
                                 addr177:
                                 §§push(_endCaps);
                                 if(!(_loc6_ && Boolean(param1)))
                                 {
                                    §§push(0);
                                    if(!_loc6_)
                                    {
                                       §§pop()[§§pop()] = _loc3_;
                                       addr226:
                                       if(_loc5_)
                                       {
                                          addr192:
                                          §§push(_endCaps);
                                       }
                                       param1.cachedOrphan = true;
                                       if(_loc5_)
                                       {
                                       }
                                       §§goto(addr234);
                                    }
                                    §§goto(addr194);
                                 }
                                 addr194:
                                 §§pop()[§§pop()] = _loc4_;
                                 if(_loc5_)
                                 {
                                 }
                                 addr234:
                                 return;
                                 §§push(1);
                              }
                           }
                           setDirtyCache(true);
                           §§goto(addr234);
                        }
                        else if(_loc4_ == param1)
                        {
                           if(!_loc6_)
                           {
                              §§push(param1.prevNode);
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 _loc4_ = §§pop();
                              }
                              addr142:
                              §§pop().nextNode = param1.nextNode;
                              if(_loc5_ || Boolean(this))
                              {
                                 addr167:
                                 if(this.gc)
                                 {
                                    if(_loc5_ || Boolean(this))
                                    {
                                       §§goto(addr177);
                                    }
                                    §§goto(addr192);
                                 }
                                 else
                                 {
                                    _firstChild = _loc3_;
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       addr216:
                                       _lastChild = _loc4_;
                                       if(_loc5_ || Boolean(param1))
                                       {
                                       }
                                       §§goto(addr234);
                                    }
                                 }
                                 §§goto(addr226);
                              }
                              §§goto(addr231);
                           }
                           addr163:
                           §§push(param1.nextNode);
                        }
                        §§push(param1.prevNode);
                        if(!_loc6_)
                        {
                           if(§§pop())
                           {
                              if(_loc5_ || Boolean(this))
                              {
                                 §§push(param1.prevNode);
                              }
                              §§goto(addr177);
                           }
                           else if(_loc3_ == param1)
                           {
                              if(_loc5_ || Boolean(param1))
                              {
                                 §§goto(addr163);
                              }
                              §§goto(addr216);
                           }
                           §§goto(addr167);
                        }
                        §§goto(addr142);
                     }
                     _loc3_ = §§pop();
                     §§goto(addr167);
                  }
                  §§goto(addr226);
               }
               §§goto(addr74);
               §§push(_endCaps[1]);
            }
            if(!§§pop())
            {
               if(_loc5_ || Boolean(param1))
               {
                  param1.setEnabled(false,true);
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr53);
            }
            §§goto(addr50);
         }
         §§goto(addr36);
         §§push(param2);
      }
      
      public function get currentProgress() : Number
      {
         return this.cachedTime / this.duration;
      }
      
      override public function get totalDuration() : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:* = NaN;
         var _loc2_:* = NaN;
         var _loc3_:TweenCore = null;
         var _loc4_:* = NaN;
         var _loc5_:TweenCore = null;
         if(!_loc8_)
         {
            if(this.cacheIsDirty)
            {
               if(_loc8_ && Boolean(_loc2_))
               {
               }
               addr52:
               _loc3_ = _endCaps[0];
               addr45:
               if(_loc7_)
               {
                  §§push(-Infinity);
                  if(_loc7_)
                  {
                     §§push(§§pop());
                  }
                  _loc4_ = §§pop();
               }
               for(; _loc3_; _loc3_ = _loc5_)
               {
                  _loc5_ = _loc3_.nextNode;
                  if(!_loc8_)
                  {
                     §§push(_loc3_.cachedStartTime);
                     if(!(_loc8_ && Boolean(this)))
                     {
                        §§push(_loc4_);
                        if(_loc7_)
                        {
                           if(§§pop() < §§pop())
                           {
                              if(_loc7_ || Boolean(this))
                              {
                                 §§push(this);
                                 §§push(_loc3_);
                                 §§push(_loc3_.cachedStartTime);
                                 if(_loc7_)
                                 {
                                    §§push(§§pop() - _loc3_.delay);
                                 }
                                 §§pop().insert(§§pop(),§§pop());
                                 if(_loc7_)
                                 {
                                    §§push(_loc3_.prevNode.cachedStartTime);
                                    if(_loc8_ && Boolean(this))
                                    {
                                    }
                                    addr259:
                                    _loc1_ = §§pop();
                                    continue;
                                 }
                                 addr139:
                                 §§push(_loc3_.cachedStartTime);
                                 if(_loc7_ || Boolean(_loc3_))
                                 {
                                 }
                                 §§goto(addr259);
                                 §§push(§§pop());
                              }
                           }
                           else
                           {
                              §§push(_loc3_.cachedStartTime);
                              if(_loc7_)
                              {
                                 §§push(§§pop());
                                 if(!_loc8_)
                                 {
                                    _loc4_ = §§pop();
                                    if(!(_loc8_ && Boolean(_loc3_)))
                                    {
                                       §§goto(addr139);
                                    }
                                    addr159:
                                    §§push(_loc1_);
                                    if(_loc7_)
                                    {
                                       §§push(_loc3_.cachedStartTime);
                                       if(!_loc8_)
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(_loc8_ && Boolean(this))
                                          {
                                          }
                                          addr177:
                                          _loc1_ = §§pop();
                                          if(!(_loc8_ && Boolean(this)))
                                          {
                                             addr185:
                                             §§push(this);
                                             §§push(_loc3_.cachedStartTime);
                                             if(!(_loc8_ && Boolean(this)))
                                             {
                                                §§push(-§§pop());
                                             }
                                             §§pop().shiftChildren(§§pop(),false,-9999999999);
                                             if(!(_loc7_ || Boolean(_loc1_)))
                                             {
                                                continue;
                                             }
                                             addr206:
                                             §§push(_loc3_.cachedStartTime);
                                             if(_loc7_)
                                             {
                                                §§push(_loc3_.totalDuration);
                                                if(!_loc8_)
                                                {
                                                   §§push(§§pop() / _loc3_.cachedTimeScale);
                                                   if(_loc8_ && Boolean(_loc3_))
                                                   {
                                                   }
                                                }
                                             }
                                             addr235:
                                             _loc2_ = §§pop();
                                             if(_loc8_ && Boolean(this))
                                             {
                                                continue;
                                             }
                                          }
                                          §§push(_loc2_);
                                          if(_loc7_)
                                          {
                                             addr246:
                                             §§push(_loc1_);
                                          }
                                          §§goto(addr259);
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(!_loc8_)
                                       {
                                          addr227:
                                          §§push(§§pop());
                                          if(_loc8_ && Boolean(this))
                                          {
                                          }
                                          §§goto(addr246);
                                       }
                                       §§goto(addr235);
                                    }
                                    §§goto(addr139);
                                 }
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                    §§goto(addr177);
                                 }
                                 §§goto(addr227);
                              }
                           }
                           addr155:
                           if(§§pop() < 0)
                           {
                              if(_loc7_)
                              {
                                 §§goto(addr159);
                              }
                              §§goto(addr185);
                           }
                           §§goto(addr206);
                        }
                        if(§§pop() <= §§pop())
                        {
                           continue;
                        }
                        if(!_loc7_)
                        {
                           continue;
                        }
                        §§push(_loc2_);
                        if(_loc7_ || Boolean(this))
                        {
                           §§goto(addr139);
                        }
                        §§goto(addr259);
                     }
                     §§push(§§pop());
                     if(_loc7_ || Boolean(_loc1_))
                     {
                        _loc4_ = §§pop();
                        if(_loc8_)
                        {
                        }
                        §§goto(addr185);
                     }
                     §§goto(addr155);
                  }
                  §§goto(addr139);
               }
               if(!(_loc8_ && Boolean(_loc1_)))
               {
                  this.cachedDuration = this.cachedTotalDuration = _loc1_;
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     this.cacheIsDirty = false;
                  }
               }
            }
            return this.cachedTotalDuration;
         }
         _loc1_ = 0;
         if(!_loc8_)
         {
            if(!this.gc)
            {
               §§push(_firstChild);
            }
            §§goto(addr52);
         }
         §§goto(addr45);
      }
      
      public function gotoAndPlay(param1:*, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && param2))
         {
            setTotalTime(parseTimeOrLabel(param1),param2);
            if(_loc3_)
            {
            }
            §§goto(addr31);
         }
         play();
         addr31:
      }
      
      public function appendMultiple(param1:Array, param2:Number = 0, param3:String = "normal", param4:Number = 0) : Array
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         §§push(§§findproperty(insertMultiple));
         §§push(param1);
         §§push(this.duration);
         if(!(_loc6_ && Boolean(this)))
         {
            §§push(§§pop() + param2);
         }
         return §§pop().insertMultiple(§§pop(),§§pop(),param3,param4);
      }
      
      public function set currentProgress(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(§§findproperty(setTotalTime));
            §§push(this.duration);
            if(_loc2_)
            {
               §§push(§§pop() * param1);
            }
            §§pop().setTotalTime(§§pop(),false);
         }
      }
      
      public function clear(param1:Array = null) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            §§push(param1);
            if(_loc3_)
            {
               if(§§pop() == null)
               {
               }
               addr42:
               var _loc2_:* = int(param1.length);
               §§goto(addr41);
            }
            §§goto(addr32);
         }
         §§push(getChildren(false,true,true));
         if(_loc3_ || _loc3_)
         {
            addr32:
            param1 = §§pop();
            addr41:
            while(true)
            {
               §§push(_loc2_);
               if(!(_loc4_ && _loc3_))
               {
                  §§push(§§pop() - 1);
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                        }
                        addr88:
                        if(§§pop() <= §§pop())
                        {
                           break;
                        }
                        TweenCore(param1[_loc2_]).setEnabled(false,false);
                        if(!_loc3_)
                        {
                           break;
                        }
                        continue;
                     }
                     _loc2_ = §§pop();
                  }
               }
               §§goto(addr88);
            }
            return;
         }
         §§goto(addr42);
      }
      
      public function prepend(param1:TweenCore, param2:Boolean = false) : TweenCore
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(§§findproperty(shiftChildren));
            §§push(param1.totalDuration);
            if(_loc3_ || _loc3_)
            {
               §§push(param1.cachedTimeScale);
               if(_loc3_ || param2)
               {
                  §§push(§§pop() / §§pop());
                  if(_loc4_)
                  {
                  }
                  addr54:
                  §§pop().shiftChildren(§§pop(),param2,0);
               }
               addr53:
               §§goto(addr54);
               §§push(§§pop() + §§pop());
            }
            §§goto(addr53);
            §§push(param1.delay);
         }
         return insert(param1,0);
      }
      
      public function removeLabel(param1:String) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Number = Number(_labels[param1]);
         if(!_loc3_)
         {
            delete _labels[param1];
         }
         return _loc2_;
      }
      
      protected function parseTimeOrLabel(param1:*) : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(typeof param1 == "string")
            {
               if(!_loc2_)
               {
                  if(!(param1 in _labels))
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               return getLabelTime(String(param1));
            }
            return Number(param1);
         }
         throw new Error("TimelineLite error: the " + param1 + " label was not found.");
      }
      
      public function addLabel(param1:String, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param2)))
         {
            _labels[param1] = param2;
         }
      }
      
      public function hasPausedChild() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr31);
         }
         addr31:
         if(!this.gc)
         {
            §§push(_firstChild);
         }
         var _loc1_:TweenCore = §§pop();
         while(true)
         {
            if(_loc1_)
            {
               §§push(_loc1_.cachedPaused);
               if(_loc3_)
               {
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        if(!§§pop())
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                           addr77:
                           §§pop();
                           if(_loc3_)
                           {
                              addr80:
                              §§push((_loc1_ as TimelineLite).hasPausedChild());
                              if(!(_loc2_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop());
                                 if(_loc3_ || _loc2_)
                                 {
                                 }
                                 §§goto(addr127);
                              }
                              break;
                           }
                        }
                        §§goto(addr106);
                     }
                     §§goto(addr74);
                  }
                  §§pop();
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(_loc1_ is TimelineLite);
                     if(!_loc2_)
                     {
                        addr74:
                        if(§§pop())
                        {
                           if(!_loc2_)
                           {
                              §§goto(addr77);
                           }
                           break;
                        }
                        addr106:
                        if(!§§pop())
                        {
                           continue;
                        }
                        if(!_loc2_)
                        {
                           §§push(true);
                           if(_loc3_ || _loc3_)
                           {
                              break;
                           }
                        }
                        addr127:
                        return §§pop();
                        §§push(§§pop());
                     }
                     §§goto(addr77);
                  }
                  §§goto(addr80);
               }
               break;
            }
            §§goto(addr127);
            _loc1_ = _loc1_.nextNode;
         }
         _endCaps[0];
         return §§pop();
      }
      
      public function getTweensOf(param1:Object, param2:Boolean = true) : Array
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc5_:* = 0;
         var _loc3_:Array = getChildren(param2,true,false);
         var _loc4_:Array = [];
         var _loc6_:int = int(_loc3_.length);
         var _loc7_:int = 0;
         if(_loc9_ || Boolean(param1))
         {
            _loc5_ = 0;
         }
         loop0:
         while(true)
         {
            §§push(_loc5_);
            loop1:
            while(true)
            {
               §§push(_loc6_);
               while(§§pop() < §§pop())
               {
                  if(TweenLite(_loc3_[_loc5_]).target == param1)
                  {
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        var _loc8_:*;
                        _loc4_[_loc8_ = _loc7_++] = _loc3_[_loc5_];
                        if(_loc10_)
                        {
                        }
                        break;
                     }
                  }
                  §§push(_loc5_);
                  if(!_loc10_)
                  {
                     §§push(1);
                     if(_loc9_)
                     {
                        §§push(int(§§pop() + §§pop()));
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           _loc5_ = §§pop();
                           if(!(_loc9_ || param2))
                           {
                              break;
                           }
                           continue loop0;
                        }
                        continue loop1;
                     }
                     continue;
                  }
                  continue loop1;
               }
               return _loc4_;
            }
         }
      }
      
      public function gotoAndStop(param1:*, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || param2)
         {
            setTotalTime(parseTimeOrLabel(param1),param2);
            if(_loc4_)
            {
            }
            §§goto(addr31);
         }
         this.paused = true;
         addr31:
      }
      
      public function append(param1:TweenCore, param2:Number = 0) : TweenCore
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§findproperty(insert));
         §§push(param1);
         §§push(this.duration);
         if(!(_loc3_ && _loc3_))
         {
            §§push(§§pop() + param2);
         }
         return §§pop().insert(§§pop(),§§pop());
      }
      
      override public function get duration() : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = NaN;
         if(_loc3_ || _loc2_)
         {
            if(this.cacheIsDirty)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr46);
         }
         §§push(this.totalDuration);
         if(!_loc2_)
         {
            §§push(§§pop());
         }
         _loc1_ = §§pop();
         addr46:
         return this.cachedDuration;
      }
      
      public function get useFrames() : Boolean
      {
         var _loc1_:SimpleTimeline = this.timeline;
         while(_loc1_.timeline)
         {
            _loc1_ = _loc1_.timeline;
         }
         return Boolean(_loc1_ == TweenLite.rootFramesTimeline);
      }
      
      public function shiftChildren(param1:Number, param2:Boolean = false, param3:Number = 0) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc5_:String = null;
         if(_loc8_)
         {
            addr28:
            if(!this.gc)
            {
               §§push(_firstChild);
            }
            var _loc4_:TweenCore = §§pop();
            while(true)
            {
               if(!_loc4_)
               {
                  if(_loc8_ || param2)
                  {
                     break;
                  }
               }
               else
               {
                  if(_loc4_.cachedStartTime < param3)
                  {
                     continue;
                  }
                  if(_loc9_ && Boolean(param3))
                  {
                     break;
                  }
                  §§push(_loc4_);
                  §§push(_loc4_.cachedStartTime);
                  if(_loc8_)
                  {
                     §§push(§§pop() + param1);
                  }
                  §§pop().cachedStartTime = §§pop();
                  if(!_loc9_)
                  {
                     continue;
                  }
               }
               addr136:
               return;
               _loc4_ = _loc4_.nextNode;
            }
            if(param2)
            {
               if(!_loc9_)
               {
                  var _loc6_:int = 0;
                  if(_loc8_)
                  {
                     var _loc7_:* = _labels;
                     if(!_loc9_)
                     {
                        for(_loc5_ in _loc7_)
                        {
                           if(!(_loc9_ && param2))
                           {
                              if(_labels[_loc5_] < param3)
                              {
                                 continue;
                              }
                              if(_loc9_ && Boolean(param1))
                              {
                                 continue;
                              }
                           }
                        }
                        addr127:
                     }
                     while(true)
                     {
                        _labels[_loc5_] += param1;
                        §§goto(addr127);
                     }
                  }
                  if(_loc8_)
                  {
                  }
                  §§goto(addr136);
               }
            }
            this.setDirtyCache(true);
            §§goto(addr136);
         }
         §§goto(addr28);
         §§push(_endCaps[0]);
      }
      
      public function goto(param1:*, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            setTotalTime(parseTimeOrLabel(param1),param2);
         }
      }
      
      public function killTweensOf(param1:Object, param2:Boolean = true, param3:Object = null) : Boolean
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc6_:TweenLite = null;
         var _loc4_:Array = getTweensOf(param1,param2);
         var _loc5_:* = int(_loc4_.length);
         while(true)
         {
            §§push(_loc5_);
            if(!_loc7_)
            {
               §§push(§§pop() - 1);
               if(_loc7_)
               {
               }
               addr130:
               if(§§pop() <= -1)
               {
                  break;
               }
               _loc6_ = _loc4_[_loc5_];
               if(_loc8_)
               {
                  if(param3 != null)
                  {
                     if(!_loc8_)
                     {
                        continue;
                     }
                     _loc6_.killVars(param3);
                     if(_loc7_)
                     {
                     }
                     addr100:
                     if(!_loc6_.initted)
                     {
                        continue;
                     }
                     if(!_loc8_)
                     {
                        continue;
                     }
                  }
                  §§push(param3 == null);
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(!(_loc7_ && param2))
                     {
                        if(!§§pop())
                        {
                           if(_loc7_)
                           {
                           }
                           addr92:
                           §§pop();
                           if(_loc7_ && Boolean(param1))
                           {
                              continue;
                           }
                        }
                        §§goto(addr100);
                     }
                     addr89:
                     if(§§pop())
                     {
                        if(_loc8_)
                        {
                           §§goto(addr92);
                        }
                     }
                     §§goto(addr100);
                  }
                  §§pop();
                  if(!(_loc8_ || Boolean(param1)))
                  {
                     continue;
                  }
                  §§push(_loc6_.cachedPT1 == null);
                  if(!_loc7_)
                  {
                     §§goto(addr89);
                     §§push(§§pop());
                  }
                  §§goto(addr100);
               }
               _loc6_.setEnabled(false,false);
               continue;
            }
            §§push(§§pop());
            if(!_loc7_)
            {
               §§push(§§pop());
               if(_loc8_)
               {
                  _loc5_ = §§pop();
                  §§goto(addr130);
               }
            }
            §§goto(addr130);
         }
         return Boolean(_loc4_.length > 0);
      }
      
      override public function set duration(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(this.duration);
            if(_loc2_)
            {
               §§push(0);
               if(!_loc3_)
               {
                  §§push(§§pop() == §§pop());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(!§§pop());
                     if(!_loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        addr65:
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                              addr68:
                              §§push(this);
                              §§push(this.duration);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§push(§§pop() / param1);
                              }
                              §§pop().timeScale = §§pop();
                           }
                        }
                     }
                     addr64:
                     §§goto(addr65);
                     §§push(!§§pop());
                  }
                  §§pop();
                  if(!_loc3_)
                  {
                     §§push(param1);
                  }
                  §§goto(addr68);
               }
               addr61:
               §§push(§§pop() == §§pop());
               if(_loc2_)
               {
                  §§goto(addr64);
               }
               §§goto(addr65);
            }
            §§goto(addr61);
            §§push(0);
         }
      }
      
      public function insertMultiple(param1:Array, param2:* = 0, param3:String = "normal", param4:Number = 0) : Array
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc5_:* = 0;
         var _loc6_:TweenCore = null;
         if(_loc9_ || param2)
         {
            §§push(Number(param2));
            if(!(_loc10_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc10_ && param2)
                  {
                  }
               }
               addr56:
               var _loc7_:* = §§pop();
               var _loc8_:int = int(param1.length);
               §§goto(addr55);
            }
            §§pop();
         }
         §§push(0);
         if(!(_loc10_ && param2))
         {
            addr55:
            if(!(_loc10_ && Boolean(param1)))
            {
               if(typeof param2 == "string")
               {
                  if(!(_loc10_ && Boolean(param3)))
                  {
                     if(!(param2 in _labels))
                     {
                        if(!(_loc10_ && Boolean(param1)))
                        {
                           addLabel(param2,this.duration);
                           if(_loc10_)
                           {
                           }
                        }
                     }
                     _loc7_ = Number(_labels[param2]);
                     if(_loc10_)
                     {
                     }
                  }
               }
               _loc5_ = 0;
            }
            while(true)
            {
               if(_loc5_ >= _loc8_)
               {
                  §§push(param1);
                  break;
               }
               §§push(param1);
               if(_loc10_)
               {
                  break;
               }
               _loc6_ = §§pop()[_loc5_] as TweenCore;
               if(!(_loc9_ || Boolean(this)))
               {
                  continue;
               }
               insert(_loc6_,_loc7_);
               if(!_loc9_)
               {
                  continue;
               }
               §§push(param3);
               if(_loc9_)
               {
                  §§push("sequence");
                  if(!_loc10_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc10_)
                        {
                           continue;
                        }
                        §§push(_loc6_.cachedStartTime);
                        if(_loc9_ || param2)
                        {
                           §§push(_loc6_.totalDuration);
                           if(_loc9_)
                           {
                              §§push(§§pop() / _loc6_.cachedTimeScale);
                              if(_loc10_ && Boolean(this))
                              {
                              }
                              addr204:
                              §§push(§§pop() + §§pop());
                              if(_loc9_ || Boolean(param3))
                              {
                                 addr212:
                                 §§push(§§pop());
                                 if(!(_loc10_ && Boolean(this)))
                                 {
                                    addr227:
                                    _loc7_ = §§pop();
                                    if(!(_loc10_ && Boolean(param1)))
                                    {
                                       addr241:
                                       §§push(_loc5_);
                                       if(!_loc10_)
                                       {
                                          §§push(§§pop() + 1);
                                       }
                                       _loc5_ = §§pop();
                                    }
                                    continue;
                                 }
                              }
                              §§goto(addr241);
                              §§push(§§pop());
                           }
                           §§push(§§pop() + §§pop());
                           if(_loc9_)
                           {
                           }
                           §§goto(addr212);
                        }
                        §§push(§§pop());
                        if(!_loc10_)
                        {
                           _loc7_ = §§pop();
                           if(_loc10_)
                           {
                              continue;
                           }
                        }
                        §§goto(addr227);
                     }
                     else
                     {
                        §§push(param3);
                     }
                     addr200:
                     §§push(_loc7_);
                     if(!_loc10_)
                     {
                        §§goto(addr204);
                        §§push(param4);
                     }
                     §§goto(addr204);
                  }
                  addr181:
                  if(§§pop() == §§pop())
                  {
                     if(_loc10_ && Boolean(this))
                     {
                        continue;
                     }
                     §§push(_loc6_);
                     §§push(_loc6_.cachedStartTime);
                     if(!_loc10_)
                     {
                        §§push(§§pop() - _loc6_.delay);
                     }
                     §§pop().cachedStartTime = §§pop();
                     if(_loc10_)
                     {
                     }
                     §§goto(addr241);
                  }
                  §§goto(addr200);
               }
               §§goto(addr181);
               §§push("start");
            }
            return §§pop();
         }
         §§goto(addr56);
      }
      
      public function getLabelTime(param1:String) : Number
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§goto(addr31);
         }
         §§push(Number(_labels[param1]));
         if(_loc3_)
         {
         }
         addr31:
         if(!(param1 in _labels))
         {
            §§push(-1);
         }
         return §§pop();
      }
      
      override public function get rawTime() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.cachedTotalTime == 0);
            if(_loc1_ || _loc2_)
            {
               §§push(!§§pop());
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr55);
            }
            §§goto(addr71);
         }
         §§push(this.cachedTotalTime == this.cachedTotalDuration);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr70);
         }
         addr71:
         if(§§pop())
         {
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr55);
            }
            addr70:
            §§push(!§§pop());
         }
         if(§§pop())
         {
            if(_loc1_ || _loc2_)
            {
               return this.cachedTotalTime;
            }
         }
         addr55:
         §§pop();
         if(_loc2_)
         {
         }
         §§push(this.timeline.rawTime - this.cachedStartTime);
         if(_loc1_ || _loc1_)
         {
            §§push(§§pop() * this.cachedTimeScale);
         }
         return §§pop();
      }
      
      override public function set totalDuration(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this.totalDuration);
            if(_loc3_)
            {
               §§push(0);
               if(!(_loc2_ && _loc3_))
               {
                  addr76:
                  §§push(§§pop() == §§pop());
                  if(_loc3_)
                  {
                     §§push(!§§pop());
                     if(!(_loc2_ && _loc3_))
                     {
                        if(§§pop())
                        {
                           addr75:
                           if(_loc3_ || Boolean(param1))
                           {
                              §§pop();
                              if(_loc3_)
                              {
                                 §§push(param1);
                              }
                           }
                           §§push(!§§pop());
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§push(this);
                        §§push(this.totalDuration);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§pop() / param1);
                        }
                        §§pop().timeScale = §§pop();
                     }
                  }
               }
               addr65:
               §§push(§§pop() == §§pop());
               if(_loc3_)
               {
                  §§goto(addr75);
               }
               §§goto(addr76);
            }
            §§goto(addr65);
            §§push(0);
         }
      }
      
      public function getChildren(param1:Boolean = true, param2:Boolean = true, param3:Boolean = true, param4:Number = -9999999999) : Array
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         if(_loc10_ || Boolean(this))
         {
            §§goto(addr36);
         }
         addr36:
         if(!this.gc)
         {
            §§push(_firstChild);
         }
         var _loc7_:TweenCore = §§pop();
         for(; _loc7_; _loc7_ = _loc7_.nextNode)
         {
            if(_loc7_.cachedStartTime < param4)
            {
               if(_loc10_ || param1)
               {
                  continue;
               }
               addr131:
               §§push(param1);
            }
            else
            {
               §§push(_loc7_ is TweenLite);
               if(_loc10_)
               {
                  if(§§pop())
                  {
                     if(_loc10_ || param1)
                     {
                        §§push(param2);
                        if(!(_loc9_ && Boolean(this)))
                        {
                           if(§§pop())
                           {
                              if(_loc10_)
                              {
                                 var _loc8_:*;
                                 _loc5_[_loc8_ = _loc6_++] = _loc7_;
                                 if(_loc10_ || Boolean(this))
                                 {
                                    if(_loc10_ || param2)
                                    {
                                    }
                                 }
                              }
                              addr147:
                              _loc5_ = _loc5_.concat(TimelineLite(_loc7_).getChildren(true,param2,param3));
                              _loc6_ = int(_loc5_.length);
                           }
                           continue;
                        }
                     }
                     else
                     {
                        addr114:
                        _loc5_[_loc8_ = _loc6_++] = _loc7_;
                     }
                     if(_loc10_ || param3)
                     {
                        §§goto(addr131);
                     }
                     break;
                  }
                  §§push(param3);
                  if(_loc10_)
                  {
                     if(§§pop())
                     {
                        if(!_loc9_)
                        {
                           §§goto(addr114);
                        }
                     }
                     §§goto(addr131);
                  }
               }
            }
            if(!§§pop())
            {
               continue;
            }
            if(!(_loc10_ || param1))
            {
               break;
            }
            §§goto(addr147);
         }
         _endCaps[0];
         return _loc5_;
      }
      
      protected function forceChildrenToEnd(param1:Number, param2:Boolean = false) : Number
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:TweenCore = null;
         var _loc5_:* = NaN;
         var _loc3_:TweenCore = _firstChild;
         var _loc6_:Boolean = this.cachedPaused;
         for(; _loc3_; _loc3_ = _loc4_)
         {
            _loc4_ = _loc3_.nextNode;
            if(!(_loc7_ && Boolean(this)))
            {
               §§push(this.cachedPaused);
               if(!_loc7_)
               {
                  §§push(§§pop());
                  if(!_loc7_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc7_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc8_)
                           {
                           }
                           addr398:
                           continue;
                        }
                        addr122:
                        §§push(§§pop());
                        if(!_loc7_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc7_ && param2))
                              {
                                 §§pop();
                                 if(!_loc7_)
                                 {
                                    §§push(_loc3_.gc);
                                    if(_loc8_ || Boolean(this))
                                    {
                                       §§push(!§§pop());
                                       if(_loc8_)
                                       {
                                       }
                                       addr401:
                                       if(§§pop())
                                       {
                                          if(!_loc7_)
                                          {
                                             addr404:
                                             §§push(_loc3_.totalDuration);
                                             if(!(_loc8_ || Boolean(param1)))
                                             {
                                                §§goto(addr489);
                                             }
                                             §§push(§§pop());
                                             if(_loc8_)
                                             {
                                                addr416:
                                             }
                                             §§goto(addr437);
                                          }
                                          continue;
                                       }
                                       §§push(_loc3_.cachedTotalDuration);
                                       if(_loc8_ || Boolean(this))
                                       {
                                          §§push(§§pop());
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr489);
                                       }
                                       §§push(§§pop());
                                       if(_loc8_)
                                       {
                                          addr437:
                                          _loc5_ = §§pop();
                                          if(_loc8_)
                                          {
                                             addr440:
                                             §§push(_loc3_);
                                             §§push(_loc5_);
                                             if(_loc8_ || Boolean(this))
                                             {
                                                §§push(param1);
                                                if(!(_loc7_ && Boolean(_loc3_)))
                                                {
                                                   addr478:
                                                   §§push(_loc3_.cachedStartTime);
                                                   if(!(_loc7_ && Boolean(param1)))
                                                   {
                                                      §§push(§§pop() - §§pop());
                                                      if(_loc8_)
                                                      {
                                                      }
                                                      addr479:
                                                      §§push(§§pop() - §§pop());
                                                   }
                                                   §§goto(addr479);
                                                   §§push(§§pop() * §§pop());
                                                }
                                                §§goto(addr478);
                                                §§push(_loc3_.cachedTimeScale);
                                             }
                                             §§pop().renderTime(§§pop(),param2,false);
                                          }
                                          continue;
                                       }
                                       addr489:
                                       return §§pop();
                                    }
                                    addr322:
                                    if(§§pop())
                                    {
                                       if(!(_loc8_ || Boolean(param1)))
                                       {
                                          continue;
                                       }
                                       addr330:
                                       §§push(_loc3_);
                                       if(_loc8_ || Boolean(this))
                                       {
                                          addr356:
                                          if(!_loc3_.cachedReversed)
                                          {
                                             §§push(_loc3_.cachedTotalDuration);
                                             if(!(_loc7_ && Boolean(this)))
                                             {
                                                §§push(§§pop());
                                             }
                                          }
                                          §§pop().renderTime(§§pop(),param2,false);
                                          if(!(_loc7_ && Boolean(this)))
                                          {
                                             addr366:
                                             continue;
                                          }
                                          addr374:
                                          §§push(_loc3_);
                                          §§push(param1);
                                          if(_loc8_)
                                          {
                                             §§push(_loc3_.cachedStartTime);
                                             if(_loc8_ || Boolean(_loc3_))
                                             {
                                                §§push(§§pop() - §§pop());
                                                if(_loc8_)
                                                {
                                                   §§push(_loc3_.cachedTimeScale);
                                                }
                                             }
                                             §§push(§§pop() * §§pop());
                                          }
                                          §§pop().renderTime(§§pop(),param2,false);
                                          if(!_loc7_)
                                          {
                                             §§goto(addr398);
                                          }
                                          else
                                          {
                                             §§goto(addr404);
                                          }
                                       }
                                       §§push(0);
                                       if(_loc8_)
                                       {
                                       }
                                       §§goto(addr356);
                                    }
                                    else
                                    {
                                       §§push(_loc3_.cachedReversed);
                                       if(_loc8_)
                                       {
                                          addr371:
                                          if(!§§pop())
                                          {
                                             if(!_loc7_)
                                             {
                                                §§goto(addr374);
                                             }
                                             §§goto(addr404);
                                          }
                                          else
                                          {
                                             §§push(_loc3_.cacheIsDirty);
                                          }
                                       }
                                       §§goto(addr401);
                                    }
                                 }
                                 addr208:
                                 §§push(_loc3_.cachedDuration);
                                 if(_loc8_ || Boolean(_loc3_))
                                 {
                                    §§push(0);
                                    if(_loc8_)
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(!_loc7_)
                                       {
                                          addr223:
                                          if(!§§pop())
                                          {
                                             continue;
                                          }
                                          if(_loc8_ || Boolean(_loc3_))
                                          {
                                             §§push(param1);
                                             if(_loc8_ || Boolean(_loc3_))
                                             {
                                                addr246:
                                                §§push(§§pop() == this.cachedDuration);
                                                if(!_loc7_)
                                                {
                                                   §§push(§§pop());
                                                   if(_loc8_ || param2)
                                                   {
                                                   }
                                                }
                                             }
                                             addr274:
                                             §§push(0);
                                          }
                                          §§goto(addr404);
                                       }
                                       §§goto(addr371);
                                    }
                                    §§push(§§pop() == §§pop());
                                    if(_loc7_ && Boolean(_loc3_))
                                    {
                                    }
                                 }
                                 §§goto(addr401);
                              }
                              addr283:
                              §§push(!§§pop());
                              if(_loc8_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop());
                              }
                              §§goto(addr401);
                           }
                           addr148:
                           §§push(§§pop());
                           if(!(_loc7_ && Boolean(_loc3_)))
                           {
                              addr156:
                              if(§§pop())
                              {
                                 if(_loc8_ || Boolean(this))
                                 {
                                    addr164:
                                    §§pop();
                                    if(_loc8_)
                                    {
                                       §§push(_loc3_.cachedTotalTime);
                                       if(!(_loc7_ && param2))
                                       {
                                          §§push(§§pop() == _loc3_.cachedTotalDuration);
                                          if(_loc8_ || Boolean(param1))
                                          {
                                             §§push(!§§pop());
                                             if(_loc8_)
                                             {
                                             }
                                             §§goto(addr283);
                                          }
                                       }
                                       §§goto(addr246);
                                    }
                                    §§goto(addr330);
                                 }
                                 §§push(§§pop());
                                 if(_loc7_ && Boolean(_loc3_))
                                 {
                                 }
                              }
                              §§goto(addr223);
                           }
                           if(!§§pop())
                           {
                              if(_loc8_)
                              {
                                 addr200:
                                 §§pop();
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    §§goto(addr208);
                                 }
                                 §§goto(addr366);
                              }
                           }
                           §§goto(addr223);
                        }
                        if(!§§pop())
                        {
                           if(!(_loc7_ && Boolean(this)))
                           {
                              §§pop();
                              if(!_loc7_)
                              {
                                 §§push(_loc3_.cachedStartTime);
                                 if(_loc8_ || param2)
                                 {
                                    addr312:
                                    §§push(§§pop() == this.cachedDuration);
                                    if(_loc7_ && Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr416);
                              }
                              §§goto(addr374);
                           }
                           §§goto(addr371);
                        }
                        §§goto(addr322);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc8_)
                     {
                        §§pop();
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(_loc3_.cachedDuration);
                           if(_loc8_)
                           {
                              §§goto(addr274);
                           }
                           §§goto(addr312);
                        }
                        §§goto(addr330);
                     }
                     §§goto(addr371);
                  }
                  §§goto(addr322);
               }
               addr69:
               if(§§pop())
               {
                  if(_loc8_ || param2)
                  {
                     break;
                  }
                  §§goto(addr374);
               }
               else
               {
                  §§push(_loc3_.active);
                  if(_loc8_ || Boolean(_loc3_))
                  {
                     §§push(§§pop());
                     if(!_loc7_)
                     {
                        §§push(§§pop());
                        if(!(_loc7_ && Boolean(this)))
                        {
                           if(!§§pop())
                           {
                              if(!(_loc7_ && param2))
                              {
                                 §§pop();
                                 if(!_loc7_)
                                 {
                                    §§push(_loc3_.cachedPaused);
                                    if(!(_loc7_ && param2))
                                    {
                                       §§push(!§§pop());
                                       if(_loc8_)
                                       {
                                       }
                                       §§goto(addr164);
                                    }
                                 }
                                 §§goto(addr440);
                              }
                              §§goto(addr122);
                           }
                           §§goto(addr223);
                        }
                        §§goto(addr156);
                     }
                     §§goto(addr200);
                  }
                  §§goto(addr148);
               }
            }
            §§push(_loc6_);
            if(!_loc7_)
            {
               §§push(!§§pop());
               if(_loc8_ || Boolean(_loc3_))
               {
                  §§goto(addr69);
               }
               §§goto(addr401);
            }
            §§goto(addr122);
         }
         §§goto(addr404);
         §§push(param1);
      }
      
      protected function forceChildrenToBeginning(param1:Number, param2:Boolean = false) : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:TweenCore = null;
         var _loc5_:* = NaN;
         var _loc3_:TweenCore = _lastChild;
         var _loc6_:Boolean = this.cachedPaused;
         for(; _loc3_; _loc3_ = _loc4_)
         {
            _loc4_ = _loc3_.prevNode;
            if(_loc7_)
            {
               §§push(this.cachedPaused);
               if(!(_loc8_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc7_)
                  {
                     if(§§pop())
                     {
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           §§pop();
                           if(_loc7_)
                           {
                              §§push(_loc6_);
                              if(_loc7_ || Boolean(param1))
                              {
                                 §§push(!§§pop());
                                 if(_loc7_ || param2)
                                 {
                                 }
                                 addr191:
                                 §§push(!§§pop());
                                 if(!(_loc8_ && param2))
                                 {
                                    §§push(§§pop());
                                    if(_loc7_)
                                    {
                                       if(!§§pop())
                                       {
                                          if(_loc7_ || Boolean(_loc3_))
                                          {
                                             §§pop();
                                             if(_loc7_ || param2)
                                             {
                                                addr218:
                                                §§push(_loc3_.cachedDuration);
                                                if(!(_loc8_ && param2))
                                                {
                                                   §§push(0);
                                                   if(!_loc8_)
                                                   {
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc8_ && Boolean(param1))
                                                      {
                                                      }
                                                   }
                                                   addr341:
                                                   §§push(§§pop() == §§pop());
                                                   if(_loc7_ || Boolean(param1))
                                                   {
                                                   }
                                                }
                                                addr469:
                                                _loc5_ = §§pop();
                                                if(!_loc7_)
                                                {
                                                   continue;
                                                }
                                             }
                                             addr383:
                                             continue;
                                          }
                                       }
                                       addr238:
                                       if(§§pop())
                                       {
                                          if(_loc7_ || Boolean(this))
                                          {
                                             §§push(param1);
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                                §§push(0);
                                                if(!(_loc8_ && Boolean(_loc3_)))
                                                {
                                                   §§push(§§pop() == §§pop());
                                                   if(_loc7_ || Boolean(this))
                                                   {
                                                      addr277:
                                                      §§push(§§pop());
                                                      if(_loc8_)
                                                      {
                                                      }
                                                   }
                                                   addr316:
                                                   §§push(!§§pop());
                                                   if(!(_loc8_ && param2))
                                                   {
                                                      §§push(§§pop());
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(!_loc7_)
                                                      {
                                                         continue;
                                                      }
                                                      addr431:
                                                      §§push(_loc3_.totalDuration);
                                                      if(_loc7_ || Boolean(this))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc7_ || Boolean(param1))
                                                         {
                                                            addr466:
                                                            §§push(§§pop());
                                                            if(!_loc7_)
                                                            {
                                                               §§goto(addr521);
                                                            }
                                                            addr448:
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc3_.cachedTotalDuration);
                                                      if(_loc8_ && param2)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr469);
                                                }
                                                addr308:
                                                §§push(§§pop() == §§pop());
                                                if(_loc7_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr316);
                                                }
                                             }
                                             §§push(§§pop());
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                                §§goto(addr466);
                                             }
                                             §§goto(addr469);
                                          }
                                          addr425:
                                       }
                                       continue;
                                    }
                                    addr280:
                                    if(§§pop())
                                    {
                                       if(_loc7_)
                                       {
                                          §§pop();
                                          if(_loc7_ || Boolean(this))
                                          {
                                             §§push(_loc3_.cachedDuration);
                                             if(!(_loc8_ && Boolean(param1)))
                                             {
                                                §§push(0);
                                                if(!(_loc8_ && param2))
                                                {
                                                   §§goto(addr308);
                                                }
                                                §§goto(addr341);
                                             }
                                             §§goto(addr521);
                                          }
                                          addr396:
                                          §§push(_loc3_);
                                          §§push(param1);
                                          if(_loc7_)
                                          {
                                             §§push(_loc3_.cachedStartTime);
                                             if(!(_loc8_ && Boolean(this)))
                                             {
                                                §§push(§§pop() - §§pop());
                                                if(_loc7_)
                                                {
                                                }
                                                addr415:
                                                §§pop().renderTime(§§pop(),param2,false);
                                                if(_loc7_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr425);
                                                }
                                                else
                                                {
                                                   §§goto(addr431);
                                                }
                                             }
                                             addr414:
                                             §§goto(addr415);
                                             §§push(§§pop() * §§pop());
                                          }
                                          §§goto(addr414);
                                          §§push(_loc3_.cachedTimeScale);
                                       }
                                    }
                                 }
                                 if(!§§pop())
                                 {
                                    if(_loc7_ || Boolean(this))
                                    {
                                       §§goto(addr396);
                                    }
                                    §§goto(addr425);
                                 }
                                 else
                                 {
                                    §§goto(addr316);
                                    §§push(_loc3_.cacheIsDirty);
                                 }
                                 §§goto(addr469);
                              }
                           }
                           addr357:
                           §§push(_loc3_);
                           if(!_loc8_)
                           {
                              addr378:
                              if(!_loc3_.cachedReversed)
                              {
                                 §§push(0);
                              }
                              §§pop().renderTime(§§pop(),param2,false);
                              if(!_loc8_)
                              {
                                 §§goto(addr383);
                              }
                              else
                              {
                                 §§goto(addr431);
                              }
                           }
                           §§push(_loc3_.cachedTotalDuration);
                           if(!_loc8_)
                           {
                              §§push(§§pop());
                              if(_loc8_ && Boolean(param1))
                              {
                              }
                           }
                           §§goto(addr378);
                        }
                        addr100:
                        §§push(§§pop());
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           if(!§§pop())
                           {
                              if(!(_loc8_ && Boolean(param1)))
                              {
                                 §§pop();
                                 if(_loc7_)
                                 {
                                    §§push(_loc3_.cachedPaused);
                                    if(!(_loc8_ && Boolean(this)))
                                    {
                                       §§push(!§§pop());
                                       if(_loc7_)
                                       {
                                          §§push(§§pop());
                                          if(!_loc8_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc7_)
                                                {
                                                   addr137:
                                                   §§pop();
                                                   if(_loc8_)
                                                   {
                                                      continue;
                                                   }
                                                   §§push(_loc3_.gc);
                                                   if(_loc7_ || Boolean(this))
                                                   {
                                                      §§push(!§§pop());
                                                      if(_loc8_)
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr316);
                                             }
                                             §§push(§§pop());
                                             if(_loc7_ || Boolean(this))
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc7_ || Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr191);
                                                }
                                             }
                                          }
                                       }
                                       §§goto(addr277);
                                    }
                                    §§pop();
                                    if(!_loc8_)
                                    {
                                       §§push(_loc3_.cachedTotalTime);
                                       if(_loc7_)
                                       {
                                          §§push(0);
                                          if(!(_loc8_ && param2))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc7_ || param2)
                                             {
                                             }
                                             §§goto(addr191);
                                          }
                                          §§goto(addr341);
                                       }
                                       addr340:
                                       §§goto(addr341);
                                       §§push(0);
                                    }
                                    §§goto(addr218);
                                 }
                              }
                           }
                           §§goto(addr238);
                        }
                        §§goto(addr280);
                     }
                     if(§§pop())
                     {
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           break;
                        }
                     }
                     else
                     {
                        §§push(_loc3_.active);
                        if(!(_loc8_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop());
                           if(!(_loc8_ && Boolean(this)))
                           {
                              §§goto(addr100);
                           }
                           §§goto(addr316);
                        }
                        §§goto(addr137);
                     }
                     §§goto(addr425);
                  }
                  if(!§§pop())
                  {
                     if(_loc7_ || Boolean(param1))
                     {
                        §§pop();
                        if(!_loc8_)
                        {
                           §§push(_loc3_.cachedStartTime);
                           if(!_loc8_)
                           {
                              §§goto(addr340);
                           }
                           §§goto(addr448);
                        }
                        §§goto(addr357);
                     }
                     §§goto(addr316);
                  }
               }
               if(§§pop())
               {
                  if(!(_loc7_ || Boolean(_loc3_)))
                  {
                     continue;
                  }
                  §§goto(addr357);
               }
               else
               {
                  §§push(_loc3_.cachedReversed);
                  if(!_loc8_)
                  {
                     §§goto(addr191);
                  }
                  §§goto(addr316);
               }
            }
            §§push(_loc3_);
            §§push(_loc5_);
            if(_loc7_ || param2)
            {
               §§push(param1);
               if(_loc7_ || Boolean(this))
               {
                  §§push(_loc3_.cachedStartTime);
                  if(_loc7_ || Boolean(this))
                  {
                     §§push(§§pop() - §§pop());
                     if(!_loc8_)
                     {
                        §§push(_loc3_.cachedTimeScale);
                     }
                  }
                  §§push(§§pop() * §§pop());
               }
               §§push(§§pop() - §§pop());
            }
            §§pop().renderTime(§§pop(),param2,false);
         }
         addr521:
         param1;
         return §§pop();
      }
      
      override public function insert(param1:TweenCore, param2:* = 0) : TweenCore
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc6_:TweenCore = null;
         var _loc7_:* = NaN;
         var _loc8_:SimpleTimeline = null;
         if(!(_loc10_ && Boolean(this)))
         {
            if(typeof param2 == "string")
            {
               if(_loc10_)
               {
               }
               addr41:
               addLabel(param2,this.duration);
               param2 = Number(_labels[param2]);
            }
            var _loc3_:SimpleTimeline = param1.timeline;
            if(_loc11_)
            {
               §§push(param1.cachedOrphan);
               if(!_loc10_)
               {
                  §§push(!§§pop());
                  if(!(_loc10_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc11_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc10_ && Boolean(this)))
                           {
                              §§pop();
                              addr203:
                              if(_loc11_ || param2)
                              {
                                 §§push(Boolean(_loc3_));
                                 if(_loc10_ && Boolean(this))
                                 {
                                 }
                                 addr140:
                                 §§push(§§pop());
                              }
                              if(param1.gc)
                              {
                                 if(!(_loc10_ && param2))
                                 {
                                    param1.setEnabled(true,true);
                                    if(_loc11_)
                                    {
                                    }
                                 }
                                 var _loc4_:TweenCore = this.gc ? _endCaps[0] : _firstChild;
                                 addr227:
                                 if(!(_loc10_ && Boolean(param1)))
                                 {
                                    addr256:
                                    if(!this.gc)
                                    {
                                       §§push(_lastChild);
                                    }
                                    var _loc5_:TweenCore = §§pop();
                                    if(_loc5_ == null)
                                    {
                                       _loc4_ = _loc5_ = param1;
                                       if(!_loc10_)
                                       {
                                          param1.nextNode = param1.prevNode = null;
                                       }
                                    }
                                    else
                                    {
                                       _loc6_ = _loc5_;
                                       if(_loc11_)
                                       {
                                          §§push(param1.cachedStartTime);
                                          if(_loc11_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop());
                                          }
                                          _loc7_ = §§pop();
                                       }
                                       while(true)
                                       {
                                          §§push(_loc6_ == null);
                                          if(!(_loc10_ && Boolean(param1)))
                                          {
                                             §§push(!§§pop());
                                             if(!(_loc10_ && Boolean(this)))
                                             {
                                                if(§§pop())
                                                {
                                                   if(_loc11_)
                                                   {
                                                   }
                                                }
                                                addr345:
                                                if(§§pop())
                                                {
                                                   continue;
                                                }
                                                if(_loc11_)
                                                {
                                                   if(_loc6_ == null)
                                                   {
                                                      if(!_loc11_)
                                                      {
                                                         addr416:
                                                         _loc5_ = param1;
                                                         param1.prevNode = _loc6_;
                                                         if(_loc11_ || param2)
                                                         {
                                                            addr429:
                                                            param1.nextNode = _loc6_.nextNode;
                                                            if(!_loc10_)
                                                            {
                                                               _loc6_.nextNode = param1;
                                                            }
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(_loc6_.nextNode);
                                                      if(_loc11_ || param2)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            addr410:
                                                            if(!(_loc10_ && Boolean(_loc3_)))
                                                            {
                                                               §§push(_loc6_.nextNode);
                                                            }
                                                         }
                                                         else if(_loc6_ == _loc5_)
                                                         {
                                                            if(_loc11_)
                                                            {
                                                               §§goto(addr416);
                                                            }
                                                            §§goto(addr429);
                                                         }
                                                         §§goto(addr416);
                                                      }
                                                      §§pop().prevNode = param1;
                                                      if(!(_loc10_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr410);
                                                      }
                                                   }
                                                }
                                                _loc4_.prevNode = param1;
                                                if(_loc11_)
                                                {
                                                   break;
                                                }
                                                _loc4_ = param1;
                                             }
                                          }
                                          §§pop();
                                          if(_loc11_ || param2)
                                          {
                                             §§goto(addr345);
                                             §§push(_loc7_ < _loc6_.cachedStartTime);
                                          }
                                          break;
                                          _loc6_ = _loc6_.prevNode;
                                       }
                                       param1.nextNode = _loc4_;
                                       if(!(_loc10_ && Boolean(_loc3_)))
                                       {
                                          param1.prevNode = null;
                                          if(!(_loc10_ && param2))
                                          {
                                             §§goto(addr378);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr410);
                                       }
                                    }
                                    param1.cachedOrphan = false;
                                    if(_loc11_ || param2)
                                    {
                                       if(this.gc)
                                       {
                                          if(_loc11_)
                                          {
                                             §§push(_endCaps);
                                             if(!_loc10_)
                                             {
                                                §§push(0);
                                                if(!(_loc10_ && param2))
                                                {
                                                   §§pop()[§§pop()] = _loc4_;
                                                   if(_loc11_)
                                                   {
                                                      §§push(_endCaps);
                                                   }
                                                   else
                                                   {
                                                      addr485:
                                                      _lastChild = _loc5_;
                                                      if(_loc11_)
                                                      {
                                                         addr490:
                                                         §§push(this.gc);
                                                         if(_loc11_)
                                                         {
                                                            §§push(§§pop());
                                                            if(!_loc10_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc11_)
                                                                  {
                                                                     §§pop();
                                                                     if(_loc11_)
                                                                     {
                                                                        §§push(!this.cachedPaused);
                                                                        if(_loc10_)
                                                                        {
                                                                        }
                                                                     }
                                                                     addr561:
                                                                     §§push(this.timeline == TweenLite.rootTimeline);
                                                                     if(_loc11_ || param2)
                                                                     {
                                                                        addr574:
                                                                        if(!§§pop())
                                                                        {
                                                                           if(_loc11_)
                                                                           {
                                                                           }
                                                                        }
                                                                     }
                                                                     §§pop();
                                                                     if(_loc11_ || Boolean(param1))
                                                                     {
                                                                     }
                                                                  }
                                                                  addr590:
                                                                  if(§§pop())
                                                                  {
                                                                     if(!_loc10_)
                                                                     {
                                                                        this.setTotalTime(this.cachedTotalTime,true);
                                                                        if(_loc10_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr600:
                                                                  this.setEnabled(true,false);
                                                               }
                                                               §§push(§§pop());
                                                               if(_loc11_)
                                                               {
                                                               }
                                                               §§goto(addr574);
                                                            }
                                                            if(§§pop())
                                                            {
                                                               if(_loc10_ && Boolean(_loc3_))
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr553);
                                                         }
                                                         §§pop();
                                                         if(!(_loc10_ && Boolean(this)))
                                                         {
                                                            §§push(this.cachedStartTime + (param1.cachedStartTime + param1.cachedTotalDuration / param1.cachedTimeScale) / this.cachedTimeScale > this.timeline.cachedTime);
                                                            if(!(_loc10_ && Boolean(this)))
                                                            {
                                                               §§goto(addr553);
                                                            }
                                                            §§goto(addr574);
                                                         }
                                                         §§goto(addr561);
                                                      }
                                                   }
                                                   _loc8_ = this.timeline;
                                                   if(!_loc10_)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(_loc8_.gc);
                                                         if(_loc11_ || Boolean(_loc3_))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc11_ || Boolean(this))
                                                               {
                                                               }
                                                            }
                                                            while(true)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc8_.cachedStartTime + _loc8_.totalDuration / _loc8_.cachedTimeScale <= _loc8_.timeline.cachedTime)
                                                                  {
                                                                     break;
                                                                  }
                                                                  if(_loc11_)
                                                                  {
                                                                     _loc8_.setEnabled(true,false);
                                                                     if(_loc11_)
                                                                     {
                                                                        break;
                                                                     }
                                                                     continue;
                                                                  }
                                                               }
                                                               §§goto(addr553);
                                                            }
                                                            continue;
                                                            addr673:
                                                         }
                                                         §§pop();
                                                         if(_loc11_ || Boolean(param1))
                                                         {
                                                         }
                                                         addr553:
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc10_ && Boolean(this)))
                                                            {
                                                               §§goto(addr561);
                                                            }
                                                            §§goto(addr600);
                                                         }
                                                         return param1;
                                                         _loc8_ = _loc8_.timeline;
                                                      }
                                                   }
                                                   while(true)
                                                   {
                                                      §§goto(addr673);
                                                   }
                                                }
                                                addr470:
                                                §§pop()[§§pop()] = _loc5_;
                                                if(_loc11_ || Boolean(_loc3_))
                                                {
                                                   §§goto(addr490);
                                                }
                                                §§goto(addr600);
                                             }
                                             §§goto(addr470);
                                             §§push(1);
                                          }
                                       }
                                       else
                                       {
                                          _firstChild = _loc4_;
                                          if(!_loc10_)
                                          {
                                             §§goto(addr485);
                                          }
                                       }
                                    }
                                    §§goto(addr590);
                                    §§push(this.timeline == TweenLite.rootFramesTimeline);
                                 }
                                 §§goto(addr256);
                                 §§push(_endCaps[1]);
                              }
                              setDirtyCache(true);
                              if(!(_loc10_ && Boolean(_loc3_)))
                              {
                                 §§goto(addr227);
                              }
                              §§goto(addr230);
                           }
                           addr144:
                           §§pop();
                           if(!_loc10_)
                           {
                              §§push(_loc3_ == this);
                              if(_loc10_ && Boolean(this))
                              {
                              }
                           }
                           §§goto(addr203);
                        }
                        if(§§pop())
                        {
                           if(_loc11_)
                           {
                              _loc3_.remove(param1,true);
                              if(_loc11_ || Boolean(param1))
                              {
                              }
                              §§goto(addr203);
                           }
                        }
                        param1.timeline = this;
                        if(!_loc10_)
                        {
                           param1.cachedStartTime = Number(param2) + param1.delay;
                           if(_loc11_)
                           {
                              §§push(param1.cachedPaused);
                              if(_loc10_ && param2)
                              {
                              }
                              addr160:
                              if(§§pop())
                              {
                                 if(_loc11_ || param2)
                                 {
                                 }
                                 §§goto(addr230);
                              }
                              §§goto(addr203);
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc11_)
                        {
                           §§goto(addr144);
                        }
                     }
                     §§goto(addr160);
                  }
                  §§push(§§pop());
                  if(!_loc10_)
                  {
                     §§goto(addr140);
                  }
                  §§goto(addr203);
               }
               §§push(!§§pop());
               if(_loc11_)
               {
                  §§goto(addr160);
               }
               §§goto(addr203);
            }
            §§push(param1);
            §§push(param1.cachedStartTime);
            if(_loc11_)
            {
               §§push(this.rawTime);
               if(!_loc10_)
               {
                  addr191:
                  §§push(param1.cachedStartTime);
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     §§push(§§pop() - §§pop());
                     if(_loc10_)
                     {
                     }
                     addr192:
                     §§push(§§pop() + §§pop());
                  }
                  §§goto(addr192);
                  §§push(§§pop() / §§pop());
               }
               §§goto(addr191);
               §§push(param1.cachedTimeScale);
            }
            §§pop().cachedPauseTime = §§pop();
            if(_loc10_ && Boolean(this))
            {
            }
            §§goto(addr203);
         }
         if(!(param2 in _labels))
         {
            if(_loc11_)
            {
               §§goto(addr41);
            }
         }
         §§goto(addr41);
      }
      
      override public function invalidate() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§goto(addr33);
         }
         addr33:
         if(!this.gc)
         {
            §§push(_firstChild);
         }
         var _loc1_:TweenCore = §§pop();
         while(_loc1_)
         {
            _loc1_.invalidate();
            if(_loc2_)
            {
               break;
            }
            _loc1_ = _loc1_.nextNode;
         }
         _endCaps[0];
      }
      
      public function get timeScale() : Number
      {
         return this.cachedTimeScale;
      }
      
      public function prependMultiple(param1:Array, param2:String = "normal", param3:Number = 0, param4:Boolean = false) : Array
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc5_:TimelineLite = new TimelineLite({
            "tweens":param1,
            "align":param2,
            "stagger":param3
         });
         if(!(_loc7_ && Boolean(param2)))
         {
            shiftChildren(_loc5_.duration,param4,0);
            if(!(_loc7_ && Boolean(param2)))
            {
               insertMultiple(param1,0,param2,param3);
               if(_loc6_ || Boolean(this))
               {
               }
               §§goto(addr73);
            }
         }
         _loc5_.kill();
         addr73:
         return param1;
      }
      
      override public function setEnabled(param1:Boolean, param2:Boolean = false) : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:TweenCore = null;
         if(_loc6_ || Boolean(this))
         {
            §§push(param1);
            if(_loc6_)
            {
               §§goto(addr124);
            }
            if(!§§pop())
            {
               _loc3_ = _firstChild;
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  _endCaps = [_firstChild,_lastChild];
                  if(_loc6_)
                  {
                  }
               }
               _firstChild = _lastChild = null;
            }
            §§goto(addr105);
         }
         _firstChild = _loc3_ = _endCaps[0];
         if(!_loc5_)
         {
            _lastChild = _endCaps[1];
            if(_loc5_)
            {
            }
            §§goto(addr71);
         }
         _endCaps = [null,null];
         addr71:
         addr105:
         while(_loc3_)
         {
            _loc3_.setEnabled(param1,true);
            if(_loc5_ && param1)
            {
               break;
            }
            _loc3_ = _loc3_.nextNode;
         }
         addr124:
         if(§§pop() == this.gc)
         {
            if(_loc6_ || param2)
            {
               §§push(param1);
            }
         }
         return super.setEnabled(param1,param2);
      }
   }
}

