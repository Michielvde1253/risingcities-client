package net.bigpoint.cityrama.view.featuredEvent.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedRunningEventVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.SlimProgressBarTimer;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class FeaturedEventMultipleItemRenderer extends ItemRenderer
   {
      private var _1425079635dividerLine:BriskImageDynaLib;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _1222780865progressBarTimer:SlimProgressBarTimer;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:FeaturedRunningEventVo;
      
      private var _isDirty:Boolean;
      
      public function FeaturedEventMultipleItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               addr52:
               this.percentWidth = 100;
               if(_loc1_)
               {
                  this.percentHeight = 100;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr67:
                     this.mxmlContent = [this._FeaturedEventMultipleItemRenderer_VGroup1_c()];
                  }
               }
            }
            return;
         }
         this.autoDrawBackground = false;
         if(_loc1_)
         {
            §§goto(addr52);
         }
         §§goto(addr67);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr61);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               §§push(Boolean(this._data));
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(this._isDirty);
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§push(§§pop());
                  }
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     this._isDirty = false;
                     if(_loc2_)
                     {
                        this.infoLabel.text = this._data.infoText;
                        if(_loc2_ || _loc2_)
                        {
                        }
                        addr104:
                        this.dividerLine.visible = this.dividerLine.includeInLayout = this._data.showDivider;
                     }
                  }
               }
            }
            §§goto(addr117);
         }
         this.progressBarTimer.data = this._data.timerVo;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr104);
         }
         addr117:
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.data = param1;
            if(!_loc2_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(_loc3_)
                  {
                     this._data = param1 as FeaturedRunningEventVo;
                     if(_loc2_ && Boolean(param1))
                     {
                     }
                  }
                  this._isDirty = true;
               }
            }
         }
      }
      
      private function _FeaturedEventMultipleItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.mxmlContent = [this._FeaturedEventMultipleItemRenderer_VGroup2_c(),this._FeaturedEventMultipleItemRenderer_HGroup1_c(),this._FeaturedEventMultipleItemRenderer_BriskImageDynaLib2_i()];
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleItemRenderer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 80;
                  if(_loc2_)
                  {
                  }
                  addr75:
                  _loc1_.document = this;
               }
               addr70:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr75);
                  }
               }
            }
            _loc1_.mxmlContent = [this._FeaturedEventMultipleItemRenderer_LocaLabel1_i()];
            if(!_loc3_)
            {
               §§goto(addr70);
            }
         }
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "residentialCycleText";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "infoLabel";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  addr78:
                  BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
               }
            }
            this.infoLabel = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _FeaturedEventMultipleItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               §§goto(addr52);
            }
            _loc1_.gap = 4;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr52:
               _loc1_.percentWidth = 80;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._FeaturedEventMultipleItemRenderer_BriskImageDynaLib1_c(),this._FeaturedEventMultipleItemRenderer_SlimProgressBarTimer1_i()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr83);
            }
            addr83:
            _loc1_.document = this;
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr52);
            }
         }
         §§goto(addr52);
      }
      
      private function _FeaturedEventMultipleItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "layer_clock_mini_icon";
               if(_loc2_)
               {
                  _loc1_.width = 18;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr81);
               }
            }
            §§goto(addr68);
         }
         _loc1_.height = 17;
         if(_loc2_ || _loc2_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  addr78:
                  _loc1_.document = this;
               }
            }
            addr81:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _FeaturedEventMultipleItemRenderer_SlimProgressBarTimer1_i() : SlimProgressBarTimer
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarTimer = new SlimProgressBarTimer();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr42);
         }
         _loc1_.revertProgress = true;
         if(_loc3_)
         {
            addr42:
            _loc1_.id = "progressBarTimer";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr64:
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr79:
                     BindingManager.executeBindings(this,"progressBarTimer",this.progressBarTimer);
                  }
               }
               this.progressBarTimer = _loc1_;
               if(_loc3_)
               {
                  §§goto(addr79);
               }
            }
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _FeaturedEventMultipleItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "infolayer_divider_new";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_infield_gui_infolayer";
               if(_loc3_)
               {
               }
               addr83:
               BindingManager.executeBindings(this,"dividerLine",this.dividerLine);
            }
            §§goto(addr89);
         }
         _loc1_.includeInLayout = false;
         if(_loc2_)
         {
            _loc1_.visible = false;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "dividerLine";
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr83);
         }
         addr73:
         this.dividerLine = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr83);
         }
         addr89:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dividerLine() : BriskImageDynaLib
      {
         return this._1425079635dividerLine;
      }
      
      public function set dividerLine(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1425079635dividerLine;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1425079635dividerLine = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dividerLine",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1213523686infoLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1213523686infoLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBarTimer() : SlimProgressBarTimer
      {
         return this._1222780865progressBarTimer;
      }
      
      public function set progressBarTimer(param1:SlimProgressBarTimer) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1222780865progressBarTimer;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr78);
         }
         this._1222780865progressBarTimer = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBarTimer",_loc2_,param1));
         addr78:
      }
   }
}

