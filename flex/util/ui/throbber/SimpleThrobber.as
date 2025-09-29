package flex.util.ui.throbber
{
   import flash.display.CapsStyle;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   public class SimpleThrobber extends Sprite
   {
      public var colors:Array;
      
      public var lineAlpha:Number = 1;
      
      public var lineThickness:int = 3;
      
      public var delay:int = 100;
      
      public var autoStart:Boolean = false;
      
      public var hideWhenStopped:Boolean = false;
      
      private var lastDraw:int = 0;
      
      private var w:Number;
      
      private var h:Number;
      
      private var _running:Boolean;
      
      private var _currentStep:int = 0;
      
      private var _maxSteps:int = 12;
      
      public function SimpleThrobber(param1:int = 32, param2:int = 32, param3:int = 3)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            this.colors = [5209744,4880775,4486527,3432035,2704977];
            if(_loc5_ || Boolean(param1))
            {
               super();
               if(_loc5_ || Boolean(param2))
               {
                  this.w = param1;
                  if(!_loc4_)
                  {
                     this.h = param2;
                     if(_loc4_)
                     {
                     }
                  }
                  addr82:
                  addEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStage);
               }
               addr69:
               addEventListener(Event.ADDED_TO_STAGE,this.addedToStage);
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr82);
               }
            }
            §§goto(addr88);
         }
         this.lineThickness = param3;
         if(!_loc4_)
         {
            §§goto(addr69);
         }
         addr88:
      }
      
      public function deleteThrobber() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            removeEventListener(Event.ADDED_TO_STAGE,this.addedToStage);
            if(!_loc1_)
            {
               removeEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStage);
               if(_loc1_)
               {
               }
            }
            §§goto(addr68);
         }
         removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
         if(!(_loc1_ && _loc1_))
         {
            delete global[this];
         }
         addr68:
      }
      
      private function addedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.autoStart);
            if(_loc2_ || _loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     this.start();
                     if(!_loc2_)
                     {
                        addr49:
                        this.redraw();
                     }
                  }
               }
               else
               {
                  §§push(this.hideWhenStopped);
               }
               §§goto(addr51);
            }
            if(!§§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr49);
               }
            }
            §§goto(addr51);
         }
         addr51:
      }
      
      private function removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.stop();
         }
      }
      
      public function get running() : Boolean
      {
         return this._running;
      }
      
      public function get currentStep() : int
      {
         return this._currentStep;
      }
      
      public function nextStep() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this);
            §§push(this._currentStep + 1);
            if(_loc1_ || _loc1_)
            {
               §§push(§§pop() % this.maxSteps);
            }
            §§pop()._currentStep = §§pop();
            if(_loc1_)
            {
               this.redraw();
            }
         }
      }
      
      public function get maxSteps() : int
      {
         return this._maxSteps;
      }
      
      public function start() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(!this._running)
            {
               if(_loc1_ || _loc1_)
               {
                  this._running = true;
                  if(!_loc2_)
                  {
                     this.redraw();
                     if(!_loc2_)
                     {
                        addEventListener(Event.ENTER_FRAME,this.enterFrameHandler,false,0,true);
                     }
                  }
               }
            }
         }
      }
      
      public function stop() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._running);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     this._running = false;
                     if(_loc2_)
                     {
                     }
                     addr74:
                     this._currentStep = 0;
                  }
                  removeEventListener(Event.ENTER_FRAME,this.enterFrameHandler);
                  addr70:
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this.hideWhenStopped);
                  }
                  graphics.clear();
                  if(_loc2_)
                  {
                     §§goto(addr74);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr70);
               }
            }
         }
      }
      
      public function reset() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._currentStep = 0;
            if(!(_loc1_ && _loc2_))
            {
               §§push(this.running);
               if(!_loc1_)
               {
                  if(!§§pop())
                  {
                     if(_loc1_ && _loc1_)
                     {
                     }
                     addr71:
                  }
               }
               addr59:
               if(§§pop())
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     graphics.clear();
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr71);
               }
               else
               {
                  this.redraw();
               }
            }
            §§goto(addr59);
            §§push(this.hideWhenStopped);
         }
      }
      
      private function enterFrameHandler(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = 0;
         if(!_loc3_)
         {
            if(this.running)
            {
               if(_loc4_)
               {
                  §§push(getTimer() - this.lastDraw);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     _loc2_ = §§pop();
                     if(_loc3_)
                     {
                     }
                     addr64:
                     this.nextStep();
                  }
                  addr54:
                  if(§§pop() > this.delay)
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr64);
                     }
                  }
               }
               §§goto(addr54);
               §§push(_loc2_);
            }
         }
      }
      
      protected function redraw() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.lastDraw = getTimer();
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr28);
         }
         this.drawLines();
         addr28:
      }
      
      protected function drawLines() : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc5_:* = NaN;
         var _loc6_:* = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:* = NaN;
         var _loc11_:* = NaN;
         var _loc12_:* = 0;
         var _loc13_:* = NaN;
         var _loc14_:* = NaN;
         var _loc1_:Graphics = graphics;
         if(_loc16_)
         {
            _loc1_.clear();
         }
         var _loc2_:int = Math.round(this.w / 2);
         var _loc3_:int = Math.round(this.w / 2);
         var _loc4_:int = Math.min(_loc2_,_loc3_);
         §§push(_loc4_);
         if(_loc16_)
         {
            §§push(0);
            if(_loc16_ || Boolean(this))
            {
               §§push(§§pop() > §§pop());
               if(!_loc15_)
               {
                  §§push(§§pop());
                  if(!_loc15_)
                  {
                     if(§§pop())
                     {
                        if(_loc16_ || Boolean(_loc1_))
                        {
                           §§pop();
                           if(!_loc15_)
                           {
                              addr160:
                              §§push(this.lineThickness);
                              if(_loc16_ || Boolean(this))
                              {
                                 §§push(0);
                              }
                              §§push(§§pop() * Math.PI);
                              if(!_loc15_)
                              {
                                 §§push(§§pop());
                                 if(!(_loc15_ && Boolean(this)))
                                 {
                                    _loc6_ = §§pop();
                                    §§push(_loc6_);
                                    if(_loc15_)
                                    {
                                    }
                                 }
                                 addr183:
                                 _loc7_ = §§pop();
                                 addr182:
                                 if(_loc16_)
                                 {
                                    addr186:
                                    §§push(0);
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
                                          §§push(this.getColor(_loc8_));
                                          if(_loc16_)
                                          {
                                             §§push(§§pop());
                                          }
                                          _loc9_ = §§pop();
                                          if(!(_loc15_ && Boolean(_loc2_)))
                                          {
                                             _loc1_.lineStyle(this.lineThickness,_loc9_,this.lineAlpha,true,null,CapsStyle.ROUND);
                                             if(!_loc15_)
                                             {
                                                §§push(_loc2_);
                                                if(!(_loc15_ && Boolean(_loc2_)))
                                                {
                                                   §§push(_loc4_);
                                                   if(!(_loc15_ && Boolean(_loc1_)))
                                                   {
                                                      §§push(§§pop() * Math.sin(_loc5_));
                                                      if(!_loc15_)
                                                      {
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc16_ || Boolean(this))
                                                         {
                                                            addr411:
                                                            §§push(§§pop());
                                                            if(!(_loc15_ && Boolean(_loc3_)))
                                                            {
                                                               _loc10_ = §§pop();
                                                               if(_loc16_)
                                                               {
                                                                  §§push(_loc3_);
                                                                  if(!_loc15_)
                                                                  {
                                                                     §§push(_loc4_);
                                                                     if(!(_loc15_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(§§pop() * Math.cos(_loc5_));
                                                                        if(_loc16_ || Boolean(_loc1_))
                                                                        {
                                                                           §§push(§§pop() - §§pop());
                                                                           if(!(_loc15_ && Boolean(_loc1_)))
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(!(_loc15_ && Boolean(_loc2_)))
                                                                              {
                                                                                 _loc11_ = §§pop();
                                                                                 if(_loc15_ && Boolean(_loc2_))
                                                                                 {
                                                                                 }
                                                                              }
                                                                              addr442:
                                                                              _loc5_ = §§pop();
                                                                              if(!_loc16_)
                                                                              {
                                                                                 break;
                                                                              }
                                                                              addr445:
                                                                              _loc8_++;
                                                                              if(!(_loc16_ || Boolean(_loc1_)))
                                                                              {
                                                                                 break;
                                                                              }
                                                                              continue loop0;
                                                                           }
                                                                           continue loop1;
                                                                        }
                                                                     }
                                                                     addr351:
                                                                     §§push(§§pop() * Math.sin(_loc5_));
                                                                     if(_loc15_ && Boolean(this))
                                                                     {
                                                                     }
                                                                     §§push(§§pop() - §§pop());
                                                                     if(_loc16_)
                                                                     {
                                                                        addr385:
                                                                        §§push(§§pop());
                                                                        if(_loc16_)
                                                                        {
                                                                           _loc14_ = §§pop();
                                                                           if(_loc16_ || Boolean(_loc1_))
                                                                           {
                                                                              _loc1_.moveTo(_loc10_,_loc11_);
                                                                              if(!_loc15_)
                                                                              {
                                                                                 addr402:
                                                                                 _loc1_.lineTo(_loc13_,_loc14_);
                                                                                 if(_loc15_)
                                                                                 {
                                                                                    continue loop0;
                                                                                 }
                                                                                 §§push(_loc5_);
                                                                                 if(_loc15_)
                                                                                 {
                                                                                 }
                                                                                 addr434:
                                                                                 §§push(§§pop());
                                                                                 if(!(_loc16_ || Boolean(_loc2_)))
                                                                                 {
                                                                                    continue loop1;
                                                                                 }
                                                                                 §§goto(addr442);
                                                                              }
                                                                              break;
                                                                           }
                                                                           continue loop0;
                                                                        }
                                                                     }
                                                                  }
                                                                  addr337:
                                                                  _loc12_ = §§pop();
                                                                  if(_loc15_)
                                                                  {
                                                                  }
                                                                  §§goto(addr402);
                                                               }
                                                               addr376:
                                                               §§push(_loc3_);
                                                            }
                                                            §§push(_loc7_);
                                                            if(!(_loc16_ || Boolean(this)))
                                                            {
                                                               continue;
                                                            }
                                                            §§push(§§pop() + §§pop());
                                                            if(!(_loc16_ || Boolean(_loc3_)))
                                                            {
                                                               continue loop1;
                                                            }
                                                            §§goto(addr434);
                                                         }
                                                         addr334:
                                                         §§push(§§pop());
                                                         if(!_loc15_)
                                                         {
                                                            §§goto(addr337);
                                                         }
                                                         addr348:
                                                         §§push(_loc12_);
                                                         if(_loc16_)
                                                         {
                                                         }
                                                         §§goto(addr351);
                                                         §§push(§§pop() * Math.cos(_loc5_));
                                                      }
                                                      §§push(§§pop() + §§pop());
                                                      if(!_loc16_)
                                                      {
                                                         continue loop1;
                                                      }
                                                      §§push(§§pop());
                                                      if(!_loc15_)
                                                      {
                                                         addr368:
                                                         _loc13_ = §§pop();
                                                         if(!(_loc15_ && Boolean(_loc1_)))
                                                         {
                                                            §§goto(addr376);
                                                         }
                                                         §§goto(addr445);
                                                      }
                                                      §§goto(addr385);
                                                   }
                                                   addr322:
                                                   §§push(§§pop() * §§pop());
                                                   if(!(_loc15_ && Boolean(this)))
                                                   {
                                                      §§push(§§pop() / 5);
                                                      if(!_loc15_)
                                                      {
                                                         §§goto(addr334);
                                                      }
                                                      §§goto(addr368);
                                                   }
                                                   §§goto(addr411);
                                                }
                                                addr377:
                                                §§goto(addr334);
                                                §§push(_loc12_);
                                             }
                                             §§push(3);
                                             if(!_loc15_)
                                             {
                                                §§push(_loc4_);
                                                if(!(_loc15_ && Boolean(this)))
                                                {
                                                   §§goto(addr322);
                                                }
                                                §§goto(addr334);
                                             }
                                             §§goto(addr348);
                                          }
                                          §§push(_loc2_);
                                          if(_loc16_ || Boolean(_loc1_))
                                          {
                                             §§goto(addr334);
                                          }
                                          §§goto(addr377);
                                       }
                                       §§goto(addr456);
                                    }
                                 }
                              }
                              addr179:
                              §§push(§§pop() / this.maxSteps);
                              if(!_loc15_)
                              {
                                 §§goto(addr182);
                              }
                              §§goto(addr183);
                           }
                           addr122:
                           §§push(this.lineAlpha);
                           if(!_loc15_)
                           {
                              §§push(0);
                              if(!(_loc15_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop() > §§pop());
                              }
                           }
                           §§goto(addr179);
                        }
                        §§goto(addr135);
                     }
                     addr110:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc15_)
                     {
                     }
                  }
                  §§goto(addr135);
               }
               §§pop();
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  §§goto(addr122);
               }
               §§goto(addr157);
            }
            §§push(§§pop() > §§pop());
            if(!(_loc15_ && Boolean(_loc3_)))
            {
               §§goto(addr110);
            }
            addr135:
            if(§§pop())
            {
               if(!(_loc15_ && Boolean(_loc3_)))
               {
                  §§push(0);
                  if(_loc16_)
                  {
                     §§push(§§pop());
                     if(!(_loc15_ && Boolean(_loc1_)))
                     {
                        _loc5_ = §§pop();
                        if(_loc16_)
                        {
                           addr157:
                           §§push(2);
                           if(!_loc15_)
                           {
                              §§goto(addr160);
                           }
                        }
                        §§goto(addr186);
                     }
                     §§goto(addr183);
                  }
               }
               §§goto(addr183);
            }
            addr456:
            return;
         }
         _loc8_ = §§pop();
         §§goto(addr183);
      }
      
      private function getColor(param1:int) : uint
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc2_:* = uint(this.colors[0]);
         if(_loc6_)
         {
            §§push(this.currentStep);
            if(!_loc5_)
            {
               addr108:
               §§push(0);
               if(_loc6_ || Boolean(this))
               {
                  if(§§pop() >= §§pop())
                  {
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(this.currentStep);
                        if(!_loc5_)
                        {
                           §§push(param1);
                           if(_loc6_)
                           {
                              §§push(§§pop() - §§pop());
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(!(_loc5_ && Boolean(this)))
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc5_ && Boolean(_loc2_))
                                    {
                                    }
                                 }
                              }
                              addr109:
                              §§push(§§pop());
                              if(_loc6_ || Boolean(param1))
                              {
                                 addr117:
                                 _loc3_ = §§pop();
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                 }
                              }
                           }
                           addr95:
                           if(§§pop() < §§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§push(_loc3_);
                                 if(_loc6_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr117);
                              }
                           }
                        }
                        addr140:
                        _loc4_ = §§pop();
                        if(!_loc5_)
                        {
                           §§push(uint(this.colors[_loc4_]));
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              _loc2_ = §§pop();
                           }
                           §§goto(addr157);
                        }
                     }
                     §§push(_loc3_);
                     if(!_loc5_)
                     {
                        §§push(0);
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           §§goto(addr95);
                        }
                     }
                  }
                  addr157:
                  return §§pop();
                  §§push(_loc2_);
               }
               §§goto(addr109);
               §§push(§§pop() + §§pop());
            }
            §§goto(addr108);
            §§push(this.maxSteps);
         }
         §§goto(addr140);
         §§push(int(Math.min(this.colors.length - 1,_loc3_)));
      }
   }
}

