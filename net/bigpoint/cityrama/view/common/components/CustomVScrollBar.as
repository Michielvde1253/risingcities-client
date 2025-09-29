package net.bigpoint.cityrama.view.common.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import spark.components.VScrollBar;
   
   public class CustomVScrollBar extends VScrollBar
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         _skinParts = {
            "decrementButton":false,
            "incrementButton":false,
            "track":false,
            "thumb":false
         };
      }
      
      private var _shouldCheckScroll:Boolean = true;
      
      public function CustomVScrollBar()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override protected function button_buttonDownHandler(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = NaN;
         if(!(_loc4_ && _loc3_))
         {
            if(!this._shouldCheckScroll)
            {
               if(_loc3_ || _loc3_)
               {
                  return;
               }
               §§goto(addr133);
            }
            else
            {
               incrementButton.visible = true;
               if(_loc3_)
               {
                  decrementButton.visible = true;
                  if(_loc3_ || _loc3_)
                  {
                     if(param1.target == incrementButton)
                     {
                        if(_loc4_)
                        {
                        }
                     }
                     else if(param1.target == decrementButton)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     §§goto(addr133);
                  }
                  addr122:
                  _loc2_ = Math.max(value - pageSize,minimum);
                  addr115:
                  if(_loc3_)
                  {
                     decrementButton.visible = _loc2_ != minimum;
                     if(_loc3_)
                     {
                        §§goto(addr133);
                     }
                  }
               }
               §§push(Math.min(value + pageSize,maximum));
               if(!(_loc4_ && Boolean(param1)))
               {
                  _loc2_ = §§pop();
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     incrementButton.visible = _loc2_ != maximum;
                     if(!(_loc4_ && _loc3_))
                     {
                        §§goto(addr133);
                     }
                     else
                     {
                        §§goto(addr115);
                     }
                  }
                  §§goto(addr151);
               }
               §§goto(addr122);
            }
         }
         TweenMax.to(this.viewport,0.5,{
            "verticalScrollPosition":_loc2_,
            "onComplete":this.resetCheckScroll
         });
         addr133:
         if(!isNaN(_loc2_))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               addr151:
               this._shouldCheckScroll = false;
               if(_loc4_)
               {
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._shouldCheckScroll)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  decrementButton.visible = this.viewport.verticalScrollPosition != minimum;
                  if(!_loc2_)
                  {
                     incrementButton.visible = this.viewport.verticalScrollPosition != maximum;
                  }
               }
            }
         }
      }
      
      private function resetCheckScroll() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this._shouldCheckScroll = true;
         }
      }
      
      override protected function button_buttonUpHandler(param1:Event) : void
      {
      }
      
      public function scrollpositionChanged() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._shouldCheckScroll = true;
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr28);
         }
         invalidateProperties();
         addr28:
      }
   }
}

