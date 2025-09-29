package net.bigpoint.cityrama.view.bonusDay.components
{
   import mx.binding.BindingManager;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MediumLayerWindow;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class BonusDayActivatedLayer extends MediumLayerWindow
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         _skinParts = {
            "moveArea":false,
            "sparkles":false,
            "closeButton":false,
            "controlBarGroup":false,
            "contentGroup":false,
            "titleDisplay":false,
            "characterImage":false
         };
      }
      
      private var _949820541flavourLabel:LocaLabel;
      
      private var _1638751296iconGfx:BriskImageDynaLib;
      
      private var _770681112progressTimer:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:TimerBarComponentVo;
      
      private var _dataDirty:Boolean;
      
      public function BonusDayActivatedLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.showSparkles = true;
                  if(!_loc2_)
                  {
                     this.styleName = "upsellOffer";
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr80);
               }
               §§goto(addr67);
            }
         }
         this.characterImageBmpName = "characterOffer";
         if(!_loc2_)
         {
            this.characterImageLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               addr67:
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._BonusDayActivatedLayer_Array1_c);
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr80);
         }
         addr80:
         this.addEventListener("creationComplete",this.___BonusDayActivatedLayer_MediumLayerWindow1_creationComplete);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr33);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               addr33:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            title = LocaUtils.getString("rcl.booklayer.bonusDayActivated","rcl.booklayer.bonusDayActivated.title.capital");
            if(_loc3_)
            {
            }
            §§goto(addr31);
         }
         this.flavourLabel.text = LocaUtils.getString("rcl.booklayer.bonusDayActivated","rcl.booklayer.bonusDayActivated.flavour");
         addr31:
      }
      
      public function set data(param1:TimerBarComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!_loc2_)
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr53);
         }
         this._dataDirty = true;
         if(!(_loc2_ && _loc3_))
         {
            invalidateProperties();
         }
         addr53:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc1_)
            {
            }
            §§goto(addr36);
         }
         if(this._dataDirty)
         {
            if(_loc1_)
            {
               this._dataDirty = false;
               if(_loc2_)
               {
               }
            }
            §§goto(addr36);
         }
         addr36:
         this.progressTimer.data = this._data;
      }
      
      private function _BonusDayActivatedLayer_Array1_c() : Array
      {
         return [this._BonusDayActivatedLayer_VGroup1_c()];
      }
      
      private function _BonusDayActivatedLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr86);
               }
            }
         }
         _loc1_.mxmlContent = [this._BonusDayActivatedLayer_Group1_c(),this._BonusDayActivatedLayer_VGroup3_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _BonusDayActivatedLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._BonusDayActivatedLayer_BriskImageDynaLib1_c(),this._BonusDayActivatedLayer_VGroup2_c(),this._BonusDayActivatedLayer_BriskImageDynaLib3_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr50);
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _BonusDayActivatedLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "layerGlow";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr50);
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _BonusDayActivatedLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.gap = 10;
                        if(_loc2_)
                        {
                        }
                        addr92:
                        _loc1_.document = this;
                     }
                  }
               }
               addr87:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr92);
                  }
               }
            }
            _loc1_.mxmlContent = [this._BonusDayActivatedLayer_BriskImageDynaLib2_c(),this._BonusDayActivatedLayer_TimerBarComponent1_i()];
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr87);
            }
            §§goto(addr92);
         }
         return _loc1_;
      }
      
      private function _BonusDayActivatedLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "bonusDay_big";
               if(_loc3_)
               {
               }
               §§goto(addr62);
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr59:
               _loc1_.document = this;
               §§goto(addr62);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _BonusDayActivatedLayer_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.showBoostButton = false;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.revertFlow = true;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 207;
            if(_loc3_)
            {
               _loc1_.id = "progressTimer";
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr74:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr79:
                     this.progressTimer = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                        addr89:
                        BindingManager.executeBindings(this,"progressTimer",this.progressTimer);
                     }
                  }
                  return _loc1_;
               }
               §§goto(addr89);
            }
         }
         §§goto(addr79);
      }
      
      private function _BonusDayActivatedLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.top = 0;
               if(_loc2_)
               {
               }
               addr51:
               _loc1_.id = "iconGfx";
               if(_loc3_)
               {
               }
               addr78:
               this.iconGfx = _loc1_;
               if(_loc2_)
               {
                  BindingManager.executeBindings(this,"iconGfx",this.iconGfx);
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               addr89:
               return _loc1_;
            }
            §§goto(addr78);
         }
         _loc1_.right = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
         }
         §§goto(addr51);
      }
      
      private function _BonusDayActivatedLayer_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr46);
            }
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            addr46:
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._BonusDayActivatedLayer_LocaLabel1_i()];
               addr51:
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _BonusDayActivatedLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 4;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.maxWidth = 400;
               if(_loc2_)
               {
                  _loc1_.styleName = "flavourOfferLayer";
                  if(_loc2_)
                  {
                     _loc1_.setStyle("textAlign","center");
                     if(_loc2_)
                     {
                     }
                     addr84:
                     BindingManager.executeBindings(this,"flavourLabel",this.flavourLabel);
                  }
                  _loc1_.id = "flavourLabel";
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr74:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr74);
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr90);
         }
         this.flavourLabel = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr84);
         }
         addr90:
         return _loc1_;
      }
      
      public function ___BonusDayActivatedLayer_MediumLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourLabel() : LocaLabel
      {
         return this._949820541flavourLabel;
      }
      
      public function set flavourLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._949820541flavourLabel;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._949820541flavourLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconGfx() : BriskImageDynaLib
      {
         return this._1638751296iconGfx;
      }
      
      public function set iconGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1638751296iconGfx;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1638751296iconGfx = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconGfx",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressTimer() : TimerBarComponent
      {
         return this._770681112progressTimer;
      }
      
      public function set progressTimer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._770681112progressTimer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr51);
         }
         this._770681112progressTimer = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressTimer",_loc2_,param1));
         addr51:
      }
   }
}

