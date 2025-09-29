package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   import flash.ui.Mouse;
   import flashx.textLayout.conversion.TextConverter;
   import flashx.textLayout.elements.FlowElement;
   import flashx.textLayout.elements.FlowGroupElement;
   import flashx.textLayout.elements.LinkElement;
   import flashx.textLayout.events.FlowElementMouseEvent;
   import flashx.textLayout.formats.TextLayoutFormat;
   import net.bigpoint.cityrama.model.field.FieldCursorProxy;
   import net.bigpoint.cityrama.view.common.events.LinkedTextEvent;
   import spark.components.RichEditableText;
   import spark.utils.TextFlowUtil;
   
   public class LinkedText extends RichEditableText
   {
      public static const LINK_START_PLAYFIELDITEM:String = "{linkStart_playfieldItem}";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         LINK_START_PLAYFIELDITEM = "{linkStart_playfieldItem}";
         if(_loc2_)
         {
         }
         §§goto(addr29);
      }
      
      public static const LINK_END_PLAYFIELDITEM:String = "{linkEnd_playfieldItem}";
      
      addr29:
      
      private var _links:Vector.<LinkElement>;
      
      private var _linkParameter:Array;
      
      private var _linkNormalFormat:TextLayoutFormat;
      
      private var _linkHoverFormat:TextLayoutFormat;
      
      private var _stylePropertyChanged:Boolean;
      
      public function LinkedText()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(!_loc1_)
            {
               mouseChildren = false;
               if(_loc2_)
               {
                  editable = false;
                  if(!(_loc1_ && _loc1_))
                  {
                     selectable = false;
                     if(_loc2_)
                     {
                     }
                  }
                  addr74:
                  this.setFocus();
                  if(_loc2_)
                  {
                  }
               }
               useHandCursor = false;
               if(!_loc1_)
               {
                  buttonMode = false;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr74);
            }
            §§goto(addr84);
         }
         addEventListener(Event.REMOVED_FROM_STAGE,this.removedFromStageHandler);
         addr84:
      }
      
      private static function replaceLinks(param1:String) : String
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:RegExp = null;
         var _loc3_:String = null;
         if(_loc4_)
         {
            §§push(param1);
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               §§push(LINK_START_PLAYFIELDITEM);
               if(_loc4_)
               {
                  if(§§pop().indexOf(§§pop()) != -1)
                  {
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        _loc2_ = /{linkStart_playfieldItem}/g;
                        if(_loc4_)
                        {
                           _loc3_ = "<a href=\'LINK_TYPE_PLAYFIELDITEM\' style=\'cursor: default\' target=\'null\'>";
                           if(!_loc5_)
                           {
                              §§push(param1);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 §§push(§§pop().replace(_loc2_,_loc3_));
                              }
                              param1 = §§pop();
                           }
                        }
                     }
                  }
                  §§push(param1);
                  if(_loc5_)
                  {
                  }
                  §§goto(addr114);
               }
               addr78:
               if(§§pop().indexOf(§§pop()) != -1)
               {
               }
               addr114:
               return §§pop();
               §§push(param1);
            }
            §§goto(addr78);
            §§push(LINK_END_PLAYFIELDITEM);
         }
         _loc2_ = /{linkEnd_playfieldItem}/g;
         if(!_loc5_)
         {
            _loc3_ = "</a>";
            if(_loc4_ || Boolean(param1))
            {
               §§push(param1);
               if(!_loc5_)
               {
                  §§push(§§pop().replace(_loc2_,_loc3_));
               }
               param1 = §§pop();
            }
         }
         §§goto(addr78);
      }
      
      private static function findLinkElement(param1:FlowGroupElement, param2:Vector.<LinkElement>) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc5_:FlowElement = null;
         var _loc6_:FlowGroupElement = null;
         var _loc3_:Array = [];
         var _loc4_:* = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            if(!(_loc8_ && Boolean(_loc3_)))
            {
               if(§§pop() >= param1.numChildren)
               {
                  if(_loc7_)
                  {
                     §§push(0);
                     if(!_loc8_)
                     {
                        _loc4_ = §§pop();
                        if(_loc7_)
                        {
                        }
                        §§goto(addr117);
                     }
                     break;
                  }
                  while(true)
                  {
                     §§push(_loc4_);
                     break loop0;
                  }
               }
               else
               {
                  _loc5_ = param1.getChildAt(_loc4_);
                  §§push(_loc5_ is LinkElement);
                  if(_loc7_ || Boolean(_loc3_))
                  {
                     if(§§pop())
                     {
                        if(!_loc8_)
                        {
                           param2.push(_loc5_ as LinkElement);
                           if(_loc8_)
                           {
                              addr65:
                              _loc3_.push(_loc5_);
                              if(!_loc7_)
                              {
                                 continue;
                              }
                           }
                        }
                     }
                     else
                     {
                        §§push(_loc5_ is FlowGroupElement);
                     }
                     addr70:
                     _loc4_++;
                     continue;
                  }
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        continue;
                     }
                     §§goto(addr65);
                  }
                  §§goto(addr70);
               }
            }
            break;
         }
         while(§§pop() < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc4_];
            if(!_loc8_)
            {
               findLinkElement(_loc6_,param2);
               if(!_loc8_)
               {
                  _loc4_++;
               }
            }
         }
         addr117:
      }
      
      private static function setNormalCursor() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || LinkedText)
         {
            Mouse.cursor = FieldCursorProxy.CURSOR_NORMAL;
            if(_loc2_ || _loc1_)
            {
               Mouse.hide();
               if(_loc2_ || LinkedText)
               {
               }
            }
            Mouse.show();
         }
      }
      
      override public function set text(param1:String) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc4_:LinkElement = null;
         if(_loc8_)
         {
            §§push(param1);
            if(_loc8_ || _loc3_)
            {
               addr52:
               §§push(!§§pop());
               if(_loc8_)
               {
                  if(!§§pop())
                  {
                     if(_loc8_ || _loc2_)
                     {
                        §§pop();
                        if(_loc7_)
                        {
                        }
                        addr67:
                        §§push(replaceLinks(param1));
                        if(!(_loc7_ && _loc2_))
                        {
                           §§push(§§pop());
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(!_loc7_)
                  {
                     this.removeLinkListener();
                     if(_loc8_ || _loc3_)
                     {
                        return;
                     }
                  }
               }
               §§goto(addr67);
            }
            §§goto(addr78);
         }
         §§push(param1);
         if(!(_loc7_ && Boolean(param1)))
         {
            §§goto(addr52);
            §§push(§§pop() == "");
         }
         addr78:
         param1 = §§pop();
         if(_loc8_ || _loc3_)
         {
            textFlow = TextFlowUtil.importFromString(param1,TextConverter.TEXT_FIELD_HTML_FORMAT);
            if(_loc8_)
            {
               this._links = new Vector.<LinkElement>();
               if(!(_loc7_ && Boolean(this)))
               {
                  findLinkElement(textFlow,this._links);
               }
            }
         }
         var _loc2_:uint = uint(this.getStyle("linkNormalColor"));
         var _loc3_:uint = uint(this.getStyle("linkHoverColor"));
         if(_loc8_ || Boolean(_loc2_))
         {
            §§push(_loc2_);
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  if(_loc8_)
                  {
                     this._linkNormalFormat = new TextLayoutFormat();
                     if(!_loc7_)
                     {
                        this._linkNormalFormat.color = _loc2_;
                        if(_loc7_)
                        {
                        }
                        addr164:
                        this._linkHoverFormat = new TextLayoutFormat();
                        if(_loc8_)
                        {
                           addr170:
                           this._linkHoverFormat.color = _loc3_;
                        }
                     }
                  }
               }
               §§push(_loc3_);
            }
            if(§§pop())
            {
               if(!_loc7_)
               {
                  §§goto(addr164);
               }
               §§goto(addr170);
            }
         }
         for each(_loc4_ in this._links)
         {
            _loc4_.addEventListener(FlowElementMouseEvent.CLICK,this.handleClickEvent,false,0,true);
            if(_loc8_)
            {
               _loc4_.addEventListener(FlowElementMouseEvent.ROLL_OVER,this.handleMouseOver,false,0,true);
               if(_loc8_ || Boolean(_loc2_))
               {
                  _loc4_.addEventListener(FlowElementMouseEvent.ROLL_OUT,this.handleMouseOut,false,0,true);
                  if(_loc8_ || Boolean(_loc3_))
                  {
                  }
                  _loc4_.linkNormalFormat = this._linkNormalFormat;
                  addr240:
                  if(!_loc7_)
                  {
                     addr253:
                     if(!this._linkHoverFormat)
                     {
                        continue;
                     }
                     if(_loc7_ && Boolean(_loc3_))
                     {
                        continue;
                     }
                  }
                  _loc4_.linkHoverFormat = this._linkHoverFormat;
               }
               continue;
            }
            if(this._linkNormalFormat)
            {
               if(_loc8_ || Boolean(_loc3_))
               {
               }
               §§goto(addr240);
            }
            §§goto(addr253);
         }
      }
      
      private function handleMouseOut(param1:FlowElementMouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            param1.preventDefault();
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         param1.stopImmediatePropagation();
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr40);
         }
         addr40:
         setNormalCursor();
         if(!_loc3_)
         {
            param1.flowElement.linkHoverFormat = this._linkNormalFormat;
         }
      }
      
      private function handleMouseOver(param1:FlowElementMouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.preventDefault();
            if(!_loc3_)
            {
               param1.stopImmediatePropagation();
               if(_loc3_ && Boolean(this))
               {
               }
               addr44:
               param1.flowElement.linkHoverFormat = this._linkHoverFormat;
            }
            §§goto(addr49);
         }
         setNormalCursor();
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr44);
         }
         addr49:
      }
      
      private function handleClickEvent(param1:FlowElementMouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.preventDefault();
            if(!(_loc3_ && _loc2_))
            {
               param1.stopImmediatePropagation();
               if(!_loc3_)
               {
                  setNormalCursor();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr93);
               }
            }
         }
         §§push(param1.flowElement is LinkElement);
         if(!_loc3_)
         {
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§push(this._linkParameter);
                  if(!_loc3_)
                  {
                     §§push(§§pop() == null);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        if(!§§pop())
                        {
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                     }
                     addr85:
                     if(§§pop())
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr111);
                  }
                  §§goto(addr105);
               }
            }
            §§goto(addr93);
         }
         §§pop();
         if(!_loc3_)
         {
            §§push(this._linkParameter);
            if(!_loc3_)
            {
               §§goto(addr85);
               §§push(§§pop().length == 0);
            }
            §§goto(addr105);
         }
         addr93:
         this._linkParameter = [];
         if(_loc2_ || Boolean(param1))
         {
            addr105:
            this._linkParameter.length = this._links.length;
            if(!_loc3_)
            {
               dispatchEvent(new LinkedTextEvent(LinkedTextEvent.LINK_CLICKED,true,true,LinkElement(param1.flowElement).href,[this._linkParameter[this._links.indexOf(LinkElement(param1.flowElement))]]));
               addr111:
            }
         }
      }
      
      private function removedFromStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.removeLinkListener();
         }
      }
      
      private function removeLinkListener() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:LinkElement = null;
         if(_loc5_)
         {
            if(!this._links)
            {
            }
            §§goto(addr92);
         }
         var _loc3_:* = this._links;
         for each(_loc1_ in _loc3_)
         {
            if(_loc5_ || _loc3_)
            {
               _loc1_.removeEventListener(FlowElementMouseEvent.CLICK,this.handleClickEvent);
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  _loc1_.removeEventListener(FlowElementMouseEvent.ROLL_OVER,this.handleMouseOver);
                  if(_loc4_ && Boolean(this))
                  {
                     continue;
                  }
               }
            }
            _loc1_.removeEventListener(FlowElementMouseEvent.ROLL_OUT,this.handleMouseOut);
         }
         addr92:
      }
      
      override public function styleChanged(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.styleChanged(param1);
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr71);
         }
         §§push(param1);
         if(_loc2_)
         {
            §§push("linkNormalColor");
            if(!_loc3_)
            {
               §§push(§§pop() == §§pop());
               if(!(_loc3_ && _loc3_))
               {
                  if(!§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr63);
               }
               §§pop();
               if(_loc2_)
               {
                  §§push(param1);
               }
               §§goto(addr66);
            }
            addr62:
            addr63:
            if(§§pop())
            {
               if(!_loc3_)
               {
                  addr66:
                  this._stylePropertyChanged = true;
                  if(!_loc3_)
                  {
                     §§goto(addr71);
                  }
               }
            }
            addr71:
            invalidateDisplayList();
            return;
            §§push(§§pop() == §§pop());
         }
         §§goto(addr62);
         §§push("linkHoverColor");
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:LinkElement = null;
         if(!(_loc9_ && Boolean(this)))
         {
            if(this._stylePropertyChanged == true)
            {
               if(_loc8_ || Boolean(this))
               {
                  this._stylePropertyChanged = false;
                  if(_loc8_)
                  {
                     §§push(uint(this.getStyle("linkNormalColor")));
                     if(_loc8_ || Boolean(this))
                     {
                        _loc3_ = §§pop();
                        if(_loc8_)
                        {
                           §§push(uint(this.getStyle("linkHoverColor")));
                           if(!_loc9_)
                           {
                              _loc4_ = §§pop();
                              if(_loc8_ || Boolean(param2))
                              {
                              }
                              §§goto(addr110);
                           }
                        }
                     }
                     addr98:
                     if(§§pop())
                     {
                        if(_loc9_ && Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr110);
                  }
                  addr106:
                  this._linkHoverFormat.color = _loc4_;
                  §§goto(addr110);
               }
               §§push(_loc3_);
               if(!_loc9_)
               {
                  if(§§pop())
                  {
                     if(_loc8_ || Boolean(param2))
                     {
                     }
                     §§goto(addr110);
                  }
                  addr97:
                  §§push(_loc4_);
               }
               §§goto(addr98);
            }
            super.updateDisplayList(param1,param2);
            addr110:
            for each(_loc5_ in this._links)
            {
               if(!_loc9_)
               {
                  if(this._linkNormalFormat)
                  {
                     if(!_loc9_)
                     {
                        _loc5_.linkNormalFormat = this._linkNormalFormat;
                        if(_loc9_)
                        {
                        }
                     }
                     addr153:
                     _loc5_.linkHoverFormat = this._linkHoverFormat;
                     continue;
                  }
               }
               if(!this._linkHoverFormat)
               {
                  continue;
               }
               if(_loc9_ && Boolean(_loc3_))
               {
                  continue;
               }
               §§goto(addr153);
            }
            if(_loc8_)
            {
            }
            return;
         }
         this._linkNormalFormat.color = _loc3_;
         if(!_loc9_)
         {
            §§goto(addr97);
         }
         §§goto(addr106);
      }
      
      public function set linkParameter(param1:Array) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._linkParameter = param1;
         }
      }
      
      public function set linksEnabled(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.mouseEnabled = param1;
         }
      }
   }
}

