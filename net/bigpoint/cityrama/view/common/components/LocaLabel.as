package net.bigpoint.cityrama.view.common.components
{
   import com.greensock.TweenMax;
   import flashx.textLayout.conversion.TextConverter;
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.util.LocaUtils;
   import spark.components.RichText;
   import spark.filters.GlowFilter;
   
   public class LocaLabel extends RichText
   {
      private var _tempText:String;
      
      private var _typeWriterEffect:Boolean;
      
      private var _textWriterPointer:int;
      
      private var _useOutline:Boolean;
      
      private var _outlineColor:uint = 0;
      
      private var _outlineFilter:GlowFilter;
      
      private var _outlineAlpha:Number = 0.6;
      
      public function LocaLabel()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function set text(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 != this._tempText)
            {
               if(!_loc2_)
               {
                  this._tempText = param1;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr65:
                  this.textFlow = TextConverter.importToFlow("",TextConverter.TEXT_FIELD_HTML_FORMAT);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(this._typeWriterEffect)
                     {
                        if(_loc3_)
                        {
                           this._textWriterPointer = 0;
                           if(_loc2_ && Boolean(param1))
                           {
                           }
                        }
                        addr101:
                        TweenMax.delayedCall(0.5,this.updateTextfield);
                        if(_loc2_ && Boolean(param1))
                        {
                        }
                     }
                     else
                     {
                        this.textFlow = TextConverter.importToFlow(this._tempText,TextConverter.TEXT_FIELD_HTML_FORMAT);
                     }
                  }
               }
               addr45:
               this._tempText = LocaUtils.removePossibleLinks(this._tempText);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr65);
               }
               §§goto(addr101);
            }
            return;
         }
         this._tempText = LocaUtils.checkGlobalWildCard(this._tempText);
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr45);
         }
         §§goto(addr65);
      }
      
      private function updateTextfield() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(!_loc5_)
         {
            var _loc3_:* = this;
            §§push(_loc3_._textWriterPointer);
            if(!_loc5_)
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(_loc6_ || _loc2_)
            {
               _loc3_._textWriterPointer = _loc4_;
            }
         }
         var _loc1_:* = "";
         var _loc2_:int = 0;
         while(true)
         {
            if(_loc2_ >= this._textWriterPointer)
            {
               if(_loc6_ || Boolean(this))
               {
               }
               addr124:
               TweenMax.delayedCall(0.035,this.updateTextfield);
               break;
            }
            §§push(this._tempText);
            if(_loc6_ || Boolean(this))
            {
               if(§§pop().charAt(_loc2_) == null)
               {
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     return;
                  }
               }
               else
               {
                  §§push(_loc1_);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop() + this._tempText.charAt(_loc2_));
                  }
               }
            }
            _loc1_ = §§pop();
            if(_loc6_ || Boolean(_loc1_))
            {
               _loc2_++;
               if(_loc6_)
               {
                  continue;
               }
            }
            break;
            this.textFlow = TextConverter.importToFlow(_loc1_,TextConverter.TEXT_FIELD_HTML_FORMAT);
            if(!_loc5_)
            {
               §§goto(addr124);
            }
            break;
         }
      }
      
      public function set typeWriterEffect(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._typeWriterEffect = param1;
         }
      }
      
      public function get useOutline() : Boolean
      {
         return this._useOutline;
      }
      
      private function get outlineFilter() : GlowFilter
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._outlineFilter == null)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr38);
         }
         this._outlineFilter = FilterUtils.createOutlineFilter(this.outlineColor,3,false,this.outlineAlpha);
         addr38:
         return this._outlineFilter;
      }
      
      private function updateFilter() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this.useOutline)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this.outlineFilter.color = this._outlineColor;
                  if(!_loc2_)
                  {
                     this.outlineFilter.alpha = this._outlineAlpha;
                     if(_loc1_ || Boolean(this))
                     {
                     }
                  }
               }
               addr70:
            }
            else
            {
               filters = [];
            }
            §§goto(addr74);
         }
         filters = [this.outlineFilter];
         if(!_loc2_)
         {
            §§goto(addr70);
         }
         addr74:
      }
      
      public function set useOutline(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._useOutline != param1)
            {
               if(_loc2_)
               {
               }
               addr38:
               this.updateFilter();
            }
            §§goto(addr40);
         }
         this._useOutline = param1;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr38);
         }
         addr40:
      }
      
      public function get outlineColor() : uint
      {
         return this._outlineColor;
      }
      
      public function set outlineColor(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(this._outlineColor != param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr46);
         }
         this._outlineColor = param1;
         if(!_loc2_)
         {
            this.updateFilter();
         }
         addr46:
      }
      
      public function set outlineAlpha(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._outlineAlpha != param1)
            {
               if(_loc3_)
               {
                  this._outlineAlpha = param1;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr41);
         }
         this.updateFilter();
         addr41:
      }
      
      public function get outlineAlpha() : Number
      {
         return this._outlineAlpha;
      }
   }
}

