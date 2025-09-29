package net.bigpoint.cityrama.view.cityWheel.ui.components
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Elastic;
   import com.greensock.easing.Linear;
   import net.bigpoint.cityrama.model.cityWheel.events.CityWheelItemEvent;
   import net.bigpoint.cityrama.view.common.components.WheelComponent;
   
   public class CityWheelAnimationHelper
   {
      private var _settings:CityWheelAnimationSettingsVo;
      
      private var _wheel:WheelComponent;
      
      private var _numberOfElements:int;
      
      private var _idleTween:TweenMax;
      
      private var _spinTween:TweenMax;
      
      private var _isWheelSpinning:Boolean;
      
      private var _isWheelStopping:Boolean;
      
      private var _lastTime:Number;
      
      private var _a:Number;
      
      private var _v:Number;
      
      private var _stopIndex:Number;
      
      private var _onSpinComplete:Function;
      
      public function CityWheelAnimationHelper(param1:WheelComponent, param2:CityWheelAnimationSettingsVo)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super();
            if(!(_loc3_ && Boolean(this)))
            {
               this._wheel = param1;
               if(_loc4_)
               {
               }
            }
            this._settings = param2;
         }
      }
      
      public function playJackpotAnimation(param1:Function) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(TweenMax);
            §§push(this._wheel);
            §§push(0.5);
            §§push("scrollPosition");
            §§push(this._stopIndex);
            if(!_loc3_)
            {
               §§push(§§pop() + 1);
            }
            §§pop().to(§§pop(),§§pop(),null);
         }
      }
      
      public function init() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._numberOfElements = this._wheel.dataGroup.dataProvider.length;
            if(_loc2_)
            {
            }
            addr55:
            this._wheel.addEventListener(CityWheelItemEvent.ITEM_OUT,this._wheel_ITEM_OUTHandler);
            §§goto(addr51);
         }
         §§push(this._wheel);
         if(!_loc2_)
         {
            §§push(CityWheelItemEvent.ITEM_OVER);
            if(!_loc2_)
            {
               §§pop().addEventListener(§§pop(),this._wheel_ITEM_OVERHandler);
               if(_loc1_)
               {
                  addr51:
                  §§goto(addr53);
               }
               §§goto(addr65);
            }
            §§goto(addr55);
         }
         addr53:
         if(!(_loc2_ && Boolean(this)))
         {
            addr65:
            this.spinWheelIdle();
         }
      }
      
      public function dispose() : void
      {
      }
      
      public function spinWheelIdle() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._idleTween);
            if(_loc1_ || _loc2_)
            {
               if(§§pop())
               {
                  addr44:
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(this._idleTween);
                  }
                  this._idleTween = null;
                  if(_loc1_)
                  {
                  }
               }
               this._idleTween = TweenMax.fromTo(this._wheel,this._settings.idleAnimationDuration,{"scrollPosition":0},{
                  "scrollPosition":this._numberOfElements,
                  "ease":Linear.easeInOut,
                  "repeat":-1
               });
            }
            §§pop().kill();
            if(_loc1_)
            {
               §§goto(addr44);
            }
         }
      }
      
      private function _wheel_ITEM_OVERHandler(param1:CityWheelItemEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this._idleTween);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr43);
            }
            §§goto(addr42);
         }
         addr42:
         §§pop().pause();
         addr43:
         this._idleTween;
      }
      
      private function _wheel_ITEM_OUTHandler(param1:CityWheelItemEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            §§push(this._idleTween);
            if(!(_loc3_ && _loc3_))
            {
               if(§§pop())
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr47);
            }
            §§goto(addr46);
         }
         addr46:
         §§pop().resume();
         addr47:
         this._idleTween;
      }
      
      public function spinWheel(param1:Function) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this._idleTween);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr70);
               }
               addr60:
               this._onSpinComplete = param1;
               if(_loc3_ || Boolean(param1))
               {
                  §§goto(addr70);
               }
               §§goto(addr87);
            }
            addr35:
            §§pop().kill();
            if(_loc3_ || _loc2_)
            {
               this._idleTween = null;
               if(_loc3_ || Boolean(this))
               {
               }
               addr70:
               this._isWheelSpinning = true;
               if(!(_loc2_ && _loc2_))
               {
                  addr87:
                  this._spinTween = TweenMax.fromTo(this._wheel,this._settings.spinAnimationCycleDuration,{"scrollPosition":0},{
                     "scrollPosition":this._numberOfElements,
                     "ease":Linear.easeInOut,
                     "repeat":-1
                  });
               }
               return;
            }
            §§goto(addr60);
         }
         §§goto(addr35);
         §§push(this._idleTween);
      }
      
      public function stopWheelOnIndex(param1:Number, param2:Boolean = false) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(_loc6_ || Boolean(param1))
         {
            §§push(this._isWheelStopping);
            if(!_loc7_)
            {
               if(§§pop())
               {
                  if(_loc6_ || Boolean(this))
                  {
                     return;
                  }
               }
               else
               {
                  this._isWheelStopping = true;
                  if(_loc6_)
                  {
                     §§push(param2);
                  }
               }
               addr127:
               §§push(param1);
               if(_loc6_ || param2)
               {
                  if(Math.random() > 0.5)
                  {
                     if(_loc6_ || param2)
                     {
                        addr118:
                        §§push(-0.5);
                        if(!_loc7_)
                        {
                           §§push(§§pop());
                        }
                        §§push(§§pop() + §§pop());
                        if(!_loc7_)
                        {
                           addr122:
                           param1 = §§pop();
                           §§push(0.25);
                           if(_loc6_)
                           {
                           }
                        }
                     }
                     §§push(§§pop());
                  }
                  else
                  {
                     §§push(0.15);
                  }
                  §§goto(addr118);
                  §§push(§§pop());
               }
               var _loc3_:* = §§pop();
               if(_loc6_)
               {
                  this._v = this._numberOfElements / this._settings.spinAnimationCycleDuration;
                  if(_loc6_)
                  {
                  }
                  addr159:
                  §§push(param1);
                  if(!_loc7_)
                  {
                     addr221:
                     §§push(this._a);
                     if(_loc6_)
                     {
                        §§push(§§pop() / 2);
                        if(!_loc7_)
                        {
                           §§push(this._settings.spinDecelerationDuration);
                           if(_loc6_)
                           {
                              addr206:
                              §§push(this._settings);
                              if(!_loc7_)
                              {
                                 §§push(§§pop().spinDecelerationDuration);
                                 if(_loc6_)
                                 {
                                    §§push(§§pop() * §§pop());
                                    if(_loc6_ || param2)
                                    {
                                       §§push(§§pop() * §§pop());
                                       if(_loc6_)
                                       {
                                          §§push(this._v);
                                          if(_loc7_)
                                          {
                                          }
                                          addr208:
                                          §§push(§§pop() + §§pop());
                                          if(_loc6_)
                                          {
                                          }
                                       }
                                    }
                                 }
                                 addr207:
                                 §§goto(addr208);
                                 §§push(§§pop() * §§pop());
                              }
                              §§goto(addr207);
                              §§push(§§pop().spinDecelerationDuration);
                           }
                           §§goto(addr206);
                           §§push(this._settings);
                        }
                        §§push(§§pop() - §§pop());
                        if(_loc6_ || param2)
                        {
                           §§push(§§pop());
                        }
                     }
                     var _loc4_:* = §§pop();
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(this._numberOfElements);
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           §§push(§§pop() % §§pop());
                           if(_loc6_ || param2)
                           {
                              §§push(§§pop());
                              if(_loc6_ || Boolean(this))
                              {
                                 §§push(§§pop());
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    _loc4_ = §§pop();
                                    if(_loc6_)
                                    {
                                       §§push(0);
                                       if(_loc6_)
                                       {
                                          if(§§pop() < §§pop())
                                          {
                                             if(!_loc7_)
                                             {
                                                §§push(_loc4_);
                                                if(_loc6_ || _loc3_)
                                                {
                                                   §§push(this._numberOfElements);
                                                   if(_loc6_)
                                                   {
                                                   }
                                                }
                                                addr380:
                                                var _loc5_:Number = §§pop();
                                                if(_loc6_ || Boolean(param1))
                                                {
                                                   this._spinTween = TweenMax.to(this._wheel,_loc5_,{
                                                      "scrollPosition":_loc4_,
                                                      "onComplete":this.startDecelerationAnimation,
                                                      "ease":Linear.easeInOut
                                                   });
                                                }
                                                return;
                                                addr379:
                                             }
                                          }
                                          addr297:
                                          §§push(_loc4_);
                                          if(!(_loc7_ && Boolean(param1)))
                                          {
                                             §§push(this._wheel);
                                             if(!(_loc7_ && Boolean(param1)))
                                             {
                                                §§push(§§pop().scrollPosition);
                                                if(_loc6_)
                                                {
                                                   if(§§pop() < §§pop())
                                                   {
                                                      if(_loc6_)
                                                      {
                                                         §§push(_loc4_);
                                                         if(_loc6_ || _loc3_)
                                                         {
                                                            §§push(this._numberOfElements);
                                                         }
                                                         §§goto(addr380);
                                                      }
                                                   }
                                                   addr342:
                                                   §§push(_loc4_);
                                                   if(_loc6_ || Boolean(param1))
                                                   {
                                                   }
                                                   §§goto(addr380);
                                                }
                                                addr360:
                                                §§push(§§pop() - §§pop());
                                                if(_loc6_ || param2)
                                                {
                                                   addr368:
                                                   §§push(this._settings.spinAnimationCycleDuration);
                                                   if(_loc6_)
                                                   {
                                                      §§push(§§pop() / this._numberOfElements);
                                                   }
                                                }
                                                §§goto(addr380);
                                             }
                                             addr352:
                                             §§push(§§pop().scrollPosition);
                                             if(!(_loc7_ && Boolean(param1)))
                                             {
                                                §§goto(addr360);
                                             }
                                          }
                                       }
                                       §§push(§§pop() + §§pop());
                                       if(_loc7_)
                                       {
                                       }
                                       §§goto(addr368);
                                    }
                                 }
                                 §§push(§§pop() * §§pop());
                                 if(!_loc7_)
                                 {
                                    §§goto(addr379);
                                 }
                                 §§goto(addr380);
                              }
                              addr338:
                              §§push(§§pop());
                              if(!_loc7_)
                              {
                                 addr341:
                                 _loc4_ = §§pop();
                                 §§goto(addr342);
                              }
                              §§goto(addr368);
                           }
                           §§goto(addr352);
                           §§push(this._wheel);
                        }
                        §§push(§§pop() + §§pop());
                        if(_loc6_ || _loc3_)
                        {
                           §§goto(addr338);
                        }
                        §§goto(addr380);
                     }
                     §§push(§§pop());
                     if(!_loc7_)
                     {
                        _loc4_ = §§pop();
                        if(_loc6_ || Boolean(param1))
                        {
                           §§goto(addr297);
                        }
                        §§goto(addr342);
                     }
                     §§goto(addr341);
                  }
                  §§goto(addr221);
                  §§push(§§pop());
               }
               §§push(this);
               §§push(_loc3_);
               if(!(_loc7_ && Boolean(param1)))
               {
                  §§push(this._v);
                  if(_loc6_)
                  {
                     §§push(§§pop() / this._settings.spinDecelerationDuration);
                  }
                  §§push(§§pop() - §§pop());
               }
               §§pop()._a = §§pop();
               §§goto(addr159);
            }
            if(§§pop())
            {
               if(_loc6_ || _loc3_)
               {
                  §§push(param1);
                  if(!_loc7_)
                  {
                     §§push(§§pop() - 1);
                     if(_loc6_ || param2)
                     {
                        §§push(§§pop() % this._numberOfElements);
                        if(_loc7_ && param2)
                        {
                        }
                        §§goto(addr127);
                     }
                     §§goto(addr122);
                  }
                  §§push(§§pop());
                  if(!(_loc7_ && Boolean(this)))
                  {
                     param1 = §§pop();
                     if(_loc6_)
                     {
                     }
                     §§goto(addr122);
                  }
               }
               §§goto(addr127);
            }
         }
         this._stopIndex = param1;
         if(!_loc7_)
         {
            §§goto(addr127);
         }
         §§goto(addr122);
      }
      
      private function startDecelerationAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._spinTween);
            if(_loc1_ || _loc2_)
            {
               if(§§pop())
               {
                  §§goto(addr61);
               }
            }
            §§pop().kill();
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr61);
         }
         this._lastTime = 0;
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr61);
         }
         addr61:
         if(!_loc2_)
         {
            §§push(this._spinTween);
         }
         this._spinTween = TweenMax.to(this._wheel,this._settings.spinDecelerationDuration,{
            "onUpdate":this.decelerationAnimationUpdate,
            "onComplete":this.decelerationLastStep
         });
      }
      
      private function decelerationAnimationUpdate() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._spinTween.currentTime - this._lastTime);
         if(!_loc2_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(!(_loc2_ && _loc3_))
         {
            this._lastTime = this._spinTween.currentTime;
            if(_loc3_)
            {
               §§push(this._wheel);
               §§push(this._wheel.scrollPosition);
               if(_loc3_ || _loc3_)
               {
                  §§push(this._a);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(§§pop() / 2);
                     if(_loc3_ || _loc2_)
                     {
                        §§push(_loc1_);
                        if(!(_loc2_ && _loc2_))
                        {
                           addr109:
                           §§push(_loc1_);
                           if(_loc3_)
                           {
                              §§push(§§pop() * §§pop());
                              if(_loc2_ && _loc3_)
                              {
                              }
                              addr110:
                              §§push(§§pop() + §§pop());
                           }
                           §§goto(addr110);
                           §§push(§§pop() * §§pop());
                        }
                        §§push(§§pop() * §§pop());
                        if(_loc2_)
                        {
                        }
                     }
                     §§push(this._v);
                     if(_loc3_)
                     {
                        §§goto(addr109);
                        §§push(_loc1_);
                     }
                     §§goto(addr110);
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().scrollPosition = §§pop();
               if(_loc3_)
               {
               }
               §§goto(addr128);
            }
         }
         §§push(this);
         §§push(this._v);
         if(_loc3_)
         {
            §§push(this._a);
            if(_loc3_)
            {
               §§push(§§pop() * _loc1_);
            }
            §§push(§§pop() + §§pop());
         }
         §§pop()._v = §§pop();
         addr128:
      }
      
      private function decelerationLastStep() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this._wheel.scrollPosition);
         if(_loc2_ || _loc1_)
         {
            §§push(§§pop() % this._numberOfElements);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr34);
         }
         addr34:
         var _loc1_:* = §§pop();
         if(_loc2_)
         {
            if(Math.abs(_loc1_ - this._stopIndex) > 1)
            {
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr102);
            }
            §§goto(addr82);
         }
         §§push(this);
         §§push(this._stopIndex);
         if(!(_loc3_ && _loc2_))
         {
            §§push(§§pop() + this._numberOfElements);
         }
         §§pop()._stopIndex = §§pop();
         if(!_loc3_)
         {
            addr82:
            this._spinTween = TweenMax.fromTo(this._wheel,3.5,{"scrollPosition":_loc1_},{
               "scrollPosition":this._stopIndex,
               "onComplete":this.decelerationAnimationComplete,
               "ease":Elastic.easeOut
            });
            §§goto(addr102);
         }
         addr102:
         §§pop();
      }
      
      private function decelerationAnimationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this._isWheelSpinning = false;
            if(_loc1_)
            {
               this._isWheelStopping = false;
               if(_loc1_ || Boolean(this))
               {
                  this._spinTween.kill();
                  if(_loc1_)
                  {
                  }
                  addr64:
                  if(this._onSpinComplete != null)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr72);
            }
            this._spinTween = null;
            if(_loc1_ || Boolean(this))
            {
               §§goto(addr64);
            }
            §§goto(addr72);
         }
         this._onSpinComplete();
         addr72:
      }
      
      public function get isWheelStopping() : Boolean
      {
         return this._isWheelStopping;
      }
      
      public function get isWheelSpinning() : Boolean
      {
         return this._isWheelSpinning;
      }
   }
}

