package net.bigpoint.cityrama.view.common.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import spark.components.HScrollBar;
   
   public class CustomHScrollBar extends HScrollBar
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         _skinParts = {
            "decrementButton":false,
            "incrementButton":false,
            "track":false,
            "thumb":false
         };
      }
      
      public var showScroller:Boolean;
      
      public var includeScroller:Boolean = true;
      
      private var _shouldCheckScroll:Boolean = true;
      
      private const DEFAULT_SCROLLSPEED:Number = 0.2;
      
      private var _incrementEnabled:Boolean;
      
      private var _decrementEnabled:Boolean;
      
      public function CustomHScrollBar()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override protected function button_buttonDownHandler(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = NaN;
         if(_loc4_ || Boolean(this))
         {
            §§push(this._shouldCheckScroll);
            if(_loc4_)
            {
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                     return;
                  }
                  addr102:
                  §§push(Math.min(value + pageSize,maximum));
                  if(!_loc3_)
                  {
                     _loc2_ = §§pop();
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(this.showScroller);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr231);
                     }
                     else
                     {
                        addr177:
                        §§push(this.showScroller);
                     }
                  }
                  else
                  {
                     addr169:
                     _loc2_ = §§pop();
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr177);
                     }
                  }
                  decrementButton.enabled = _loc2_ != minimum;
                  if(_loc4_ || _loc3_)
                  {
                     addr209:
                     this._incrementEnabled = incrementButton.enabled;
                     if(_loc4_ || _loc3_)
                     {
                     }
                     §§goto(addr241);
                  }
                  §§goto(addr254);
               }
               else
               {
                  §§push(this.showScroller);
                  if(_loc4_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           incrementButton.enabled = true;
                           if(_loc4_ || _loc3_)
                           {
                              decrementButton.enabled = true;
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 addr96:
                                 if(param1.target == incrementButton)
                                 {
                                    if(!_loc3_)
                                    {
                                       §§goto(addr102);
                                    }
                                 }
                                 else if(param1.target == decrementButton)
                                 {
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       §§goto(addr169);
                                       §§push(Math.max(value - pageSize,minimum));
                                    }
                                 }
                              }
                              §§goto(addr177);
                           }
                           else
                           {
                              addr86:
                              decrementButton.visible = true;
                              if(!(_loc3_ && Boolean(_loc2_)))
                              {
                                 §§goto(addr96);
                              }
                           }
                           §§goto(addr209);
                        }
                        §§goto(addr264);
                     }
                     else
                     {
                        incrementButton.visible = true;
                        if(_loc4_ || _loc3_)
                        {
                           §§goto(addr86);
                        }
                     }
                     §§goto(addr102);
                  }
               }
               if(§§pop())
               {
                  if(_loc4_)
                  {
                     incrementButton.enabled = _loc2_ != maximum;
                     if(!_loc3_)
                     {
                        addr150:
                     }
                  }
                  §§goto(addr209);
               }
               else
               {
                  incrementButton.visible = _loc2_ != maximum;
                  if(_loc4_)
                  {
                     §§goto(addr150);
                  }
               }
               §§goto(addr264);
            }
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr102);
               }
               §§goto(addr241);
            }
            else
            {
               decrementButton.visible = _loc2_ != minimum;
               if(!_loc3_)
               {
                  §§goto(addr209);
               }
            }
            §§goto(addr231);
         }
         this._decrementEnabled = decrementButton.enabled;
         if(_loc4_)
         {
            incrementButton.enabled = false;
            if(!_loc3_)
            {
               §§goto(addr231);
            }
            addr231:
            decrementButton.enabled = false;
            if(!(_loc3_ && _loc3_))
            {
               addr241:
               if(!isNaN(_loc2_))
               {
                  if(_loc4_)
                  {
                     addr254:
                     this._shouldCheckScroll = false;
                     if(_loc4_ || Boolean(_loc2_))
                     {
                     }
                  }
                  addr264:
                  TweenMax.to(this.viewport,this.scrollspeed,{
                     "horizontalScrollPosition":_loc2_,
                     "onComplete":this.resetCheckScroll
                  });
               }
            }
            return;
         }
         §§goto(addr241);
      }
      
      public function scrollTo(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!isNaN(param1))
            {
               if(_loc2_)
               {
                  this._incrementEnabled = incrementButton.enabled;
                  if(_loc2_ || Boolean(param1))
                  {
                     this._decrementEnabled = decrementButton.enabled;
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        incrementButton.enabled = false;
                        if(_loc2_)
                        {
                        }
                     }
                     addr88:
                     TweenMax.to(this.viewport,this.scrollspeed,{
                        "horizontalScrollPosition":param1,
                        "onComplete":this.resetCheckScroll
                     });
                  }
                  decrementButton.enabled = false;
                  if(_loc2_)
                  {
                  }
                  addr78:
                  this._shouldCheckScroll = false;
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr88);
                  }
               }
            }
            §§goto(addr100);
         }
         param1 = Math.max(Math.min(param1,maximum),minimum);
         if(_loc2_)
         {
            §§goto(addr78);
         }
         addr100:
      }
      
      private function get scrollspeed() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            if(this.getStyle("scrollSpeed") != null)
            {
               if(!(_loc1_ && _loc1_))
               {
                  return this.getStyle("scrollSpeed");
               }
            }
         }
         return this.DEFAULT_SCROLLSPEED;
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               this.checkScroll();
            }
         }
      }
      
      private function checkScroll() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            §§push(this.includeScroller);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  addr109:
               }
               else
               {
                  incrementButton.includeInLayout = incrementButton.visible = false;
                  if(_loc2_)
                  {
                     addr121:
                     decrementButton.includeInLayout = decrementButton.visible = false;
                  }
               }
               §§goto(addr130);
            }
            addr31:
            if(§§pop())
            {
               if(!_loc3_)
               {
                  addr36:
                  if(this.showScroller)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        decrementButton.enabled = this.viewport.horizontalScrollPosition != minimum;
                        if(!(_loc3_ && _loc3_))
                        {
                           incrementButton.enabled = this.viewport.horizontalScrollPosition != maximum;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  else
                  {
                     decrementButton.visible = this.viewport.horizontalScrollPosition != minimum;
                     if(_loc3_)
                     {
                     }
                  }
               }
               incrementButton.visible = this.viewport.horizontalScrollPosition != maximum;
               if(_loc3_ && _loc2_)
               {
                  §§goto(addr121);
               }
               addr130:
               return;
            }
            §§goto(addr109);
         }
         §§push(this._shouldCheckScroll);
         if(!_loc3_)
         {
            §§goto(addr31);
         }
         §§goto(addr36);
      }
      
      private function resetCheckScroll() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._shouldCheckScroll = true;
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr52);
         }
         incrementButton.enabled = this._incrementEnabled;
         if(_loc1_ || _loc1_)
         {
            decrementButton.enabled = this._decrementEnabled;
         }
         addr52:
      }
      
      public function scrollpositionChanged() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._shouldCheckScroll = true;
            if(_loc1_)
            {
               invalidateProperties();
            }
         }
      }
      
      override protected function button_buttonUpHandler(param1:Event) : void
      {
      }
   }
}

