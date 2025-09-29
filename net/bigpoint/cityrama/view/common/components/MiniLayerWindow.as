package net.bigpoint.cityrama.view.common.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.TitleWindow;
   
   public class MiniLayerWindow extends TitleWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _skinParts = {
            "moveArea":false,
            "sparkle":false,
            "closeButton":false,
            "controlBarGroup":false,
            "attentionSign":false,
            "contentGroup":false,
            "titleDisplay":false
         };
      }
      
      public var sparkle:BriskImageDynaLib;
      
      public var attentionSign:BriskImageDynaLib;
      
      private var _showAttentionSign:Boolean = false;
      
      private var _showSparkle:Boolean = false;
      
      public function MiniLayerWindow()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      protected static function getString(param1:String, param2:String, param3:Array = null) : String
      {
         return LocaUtils.getString(param1,param2,param3);
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super.partAdded(param1,param2);
            if(_loc4_ || Boolean(this))
            {
               if(param2 == this.sparkle)
               {
                  addr87:
                  if(_loc4_)
                  {
                     §§push(this.sparkle);
                     if(!_loc3_)
                     {
                        §§goto(addr48);
                     }
                     addr48:
                     §§push(this._showSparkle);
                     if(!_loc3_)
                     {
                        §§pop().visible = §§pop();
                        if(_loc4_)
                        {
                           §§push(this.sparkle);
                        }
                     }
                     §§pop().includeInLayout = §§pop();
                     if(_loc3_)
                     {
                     }
                     addr142:
                     (param2 as BriskImageDynaLib).addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
                     return;
                     §§push(this._showSparkle);
                  }
                  if(param2 == closeButton)
                  {
                     if(_loc4_)
                     {
                        addr92:
                        this.addCloseButtonListeners();
                        if(_loc4_)
                        {
                        }
                        §§goto(addr142);
                     }
                     addr136:
                     if(param2 is BriskImageDynaLib)
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr48);
                        }
                     }
                     §§goto(addr48);
                  }
               }
               if(param2 == this.attentionSign)
               {
                  if(!_loc3_)
                  {
                     §§push(this.attentionSign);
                     if(!_loc3_)
                     {
                        §§push(this._showAttentionSign);
                        if(!_loc3_)
                        {
                           §§pop().visible = §§pop();
                           if(_loc4_)
                           {
                           }
                        }
                        addr79:
                        §§pop().includeInLayout = §§pop();
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr92);
                     }
                     addr77:
                     §§goto(addr79);
                     §§push(this._showAttentionSign);
                  }
                  §§goto(addr48);
               }
               §§goto(addr87);
            }
            §§goto(addr77);
            §§push(this.attentionSign);
         }
         §§push(param2 is BriskMCDynaLib);
         if(_loc4_ || _loc3_)
         {
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  (param2 as BriskMCDynaLib).addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               §§goto(addr48);
            }
         }
         §§goto(addr136);
      }
      
      public function get showAttentionSign() : Boolean
      {
         return this._showAttentionSign;
      }
      
      public function set showAttentionSign(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || param1)
         {
            this._showAttentionSign = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr89);
         }
         §§push(this.attentionSign);
         if(!(_loc3_ && Boolean(this)))
         {
            if(§§pop())
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§push(this.attentionSign);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(param1);
                     if(!_loc3_)
                     {
                        §§pop().visible = §§pop();
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        addr87:
                        invalidateDisplayList();
                     }
                     addr84:
                     §§pop().includeInLayout = §§pop();
                     if(!_loc3_)
                     {
                        §§goto(addr87);
                     }
                  }
               }
               §§push(this.attentionSign);
            }
            addr89:
            return;
         }
         §§goto(addr84);
         §§push(param1);
      }
      
      public function get showSparkle() : Boolean
      {
         return this._showSparkle;
      }
      
      public function set showSparkle(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._showSparkle = param1;
            if(_loc3_ || _loc2_)
            {
               §§push(this.sparkle);
               if(!_loc2_)
               {
                  §§goto(addr75);
               }
               §§goto(addr65);
               §§push(param1);
            }
         }
         invalidateDisplayList();
         addr75:
         if(§§pop())
         {
            if(!_loc2_)
            {
               §§push(this.sparkle);
               if(!_loc2_)
               {
                  §§push(param1);
                  if(!_loc2_)
                  {
                     §§pop().visible = §§pop();
                     if(_loc3_)
                     {
                     }
                  }
                  addr65:
                  §§pop().includeInLayout = §§pop();
                  if(_loc2_ && param1)
                  {
                  }
               }
            }
            §§push(this.sparkle);
         }
      }
      
      private function handleComplete(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            param1.target.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.handleComplete);
            if(!_loc2_)
            {
               invalidateSize();
            }
         }
      }
      
      override public function set title(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(super.title != param1)
            {
               if(_loc2_)
               {
                  super.title = param1;
                  if(!_loc3_)
                  {
                     invalidateProperties();
                  }
               }
            }
         }
      }
      
      private function addCloseButtonListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            closeButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.miniLayer"),String("rcl.tooltips.miniLayer.exit"));
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         closeButton.addEventListener(MouseEvent.CLICK,this.handleCloseClick);
         addr41:
      }
      
      override protected function partRemoved(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super.partRemoved(param1,param2);
            if(!(_loc3_ && Boolean(this)))
            {
               if(param2 == closeButton)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr41);
         }
         this.removeCloseButtonListeners();
         addr41:
      }
      
      private function removeCloseButtonListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            closeButton.removeEventListener(MouseEvent.CLICK,this.handleCloseClick);
         }
      }
      
      override public function get styleName() : Object
      {
         return super.styleName;
      }
      
      override public function set styleName(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(param1 != super.styleName)
            {
               if(!_loc3_)
               {
                  super.styleName = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr40);
         }
         invalidateDisplayList();
         addr40:
      }
      
      private function handleCloseClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(Event.CLOSE,true));
         }
      }
   }
}

