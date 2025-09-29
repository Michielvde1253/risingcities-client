package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.RewardItemComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   public class RewardItemSmallSkin extends SparkSkin implements IStateClient2
   {
      private var _1628856716buffMultiplier:BriskImageDynaLib;
      
      private var _2074527203cardBoardGfx:BriskImageDynaLib;
      
      private var _3242771item:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _1844873785newIcon:BriskImageDynaLib;
      
      private var _2121281877pricingBg:BriskImageDynaLib;
      
      private var _1557790047pricingIcon:BriskImageDynaLib;
      
      private var _191188508qualityBadge:BriskImageDynaLib;
      
      private var _1177829717stickyTape:BriskMCDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:RewardItemComponent;
      
      public function RewardItemSmallSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr45);
         }
         mx_internal::_document = this;
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr45);
         }
         addr45:
         this.mxmlContent = [this._RewardItemSmallSkin_Group1_c()];
         if(!_loc2_)
         {
            this.currentState = "normal";
            if(_loc1_)
            {
            }
            §§goto(addr81);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr81:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr66);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || _loc2_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr66:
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
      
      private function _RewardItemSmallSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 160;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.width = 115;
               if(_loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._RewardItemSmallSkin_Group2_c(),this._RewardItemSmallSkin_BriskImageDynaLib3_i(),this._RewardItemSmallSkin_BriskMCDynaLib1_i(),this._RewardItemSmallSkin_BriskImageDynaLib4_i(),this._RewardItemSmallSkin_Group4_c(),this._RewardItemSmallSkin_BriskImageDynaLib6_i(),this._RewardItemSmallSkin_BriskImageDynaLib7_i()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr72);
               }
            }
         }
         addr72:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _RewardItemSmallSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.height = 65;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.mxmlContent = [this._RewardItemSmallSkin_Group3_c(),this._RewardItemSmallSkin_HGroup1_c()];
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _RewardItemSmallSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = 3;
            if(!_loc3_)
            {
               _loc1_.bottom = 15;
               if(_loc2_)
               {
               }
            }
            addr65:
            _loc1_.document = this;
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._RewardItemSmallSkin_BriskImageDynaLib1_i()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr68:
            return _loc1_;
         }
         §§goto(addr65);
      }
      
      private function _RewardItemSmallSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.left = 2;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
               §§goto(addr110);
            }
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "rewardcomponentPriceBg_small";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "pricingBg";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr110);
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  addr89:
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr110);
            }
         }
         this.pricingBg = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"pricingBg",this.pricingBg);
         }
         addr110:
         return _loc1_;
      }
      
      private function _RewardItemSmallSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 25;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr111);
            }
            _loc1_.bottom = 17;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc3_)
               {
               }
               addr98:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                  }
               }
               §§goto(addr111);
            }
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._RewardItemSmallSkin_LocaLabel1_i(),this._RewardItemSmallSkin_BriskImageDynaLib2_i()];
            if(_loc3_)
            {
            }
            addr111:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _RewardItemSmallSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 3;
            if(_loc3_)
            {
               _loc1_.id = "labelDisplay";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr64:
                  this.labelDisplay = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr75);
            }
            BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            §§goto(addr75);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr64);
         }
         addr75:
         return _loc1_;
      }
      
      private function _RewardItemSmallSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               _loc1_.id = "pricingIcon";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  this.pricingIcon = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr85);
            }
         }
         BindingManager.executeBindings(this,"pricingIcon",this.pricingIcon);
         addr85:
         return _loc1_;
      }
      
      private function _RewardItemSmallSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.top = 6;
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.id = "cardBoardGfx";
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr69);
            }
            this.cardBoardGfx = _loc1_;
            if(_loc3_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         BindingManager.executeBindings(this,"cardBoardGfx",this.cardBoardGfx);
         return _loc1_;
      }
      
      private function _RewardItemSmallSkin_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ && _loc2_)
            {
            }
            addr67:
            _loc1_.top = 0;
            if(_loc3_ || Boolean(this))
            {
               addr77:
               _loc1_.id = "stickyTape";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr120);
                  }
                  §§goto(addr109);
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr109);
            }
            §§goto(addr114);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 80;
            if(_loc3_ || Boolean(this))
            {
            }
            addr109:
            this.stickyTape = _loc1_;
            if(_loc3_)
            {
               addr114:
               BindingManager.executeBindings(this,"stickyTape",this.stickyTape);
            }
            addr120:
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_)
         {
            §§goto(addr67);
         }
         §§goto(addr77);
      }
      
      private function _RewardItemSmallSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "hip_badge_common_small";
               if(_loc3_)
               {
               }
               addr96:
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr129);
            }
            §§goto(addr113);
         }
         _loc1_.top = 6;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.left = 2;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.includeInLayout = false;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr113);
            }
            _loc1_.visible = false;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "qualityBadge";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr96);
               }
               §§goto(addr123);
            }
            addr113:
            this.qualityBadge = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr123:
               BindingManager.executeBindings(this,"qualityBadge",this.qualityBadge);
            }
            addr129:
            return _loc1_;
         }
         §§goto(addr96);
      }
      
      private function _RewardItemSmallSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._RewardItemSmallSkin_BriskImageDynaLib5_i()];
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _RewardItemSmallSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.verticalCenter = -20;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr42:
            _loc1_.id = "item";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     addr57:
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr90);
               }
               this.item = _loc1_;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
            BindingManager.executeBindings(this,"item",this.item);
            addr90:
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      private function _RewardItemSmallSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = 0;
            if(!_loc2_)
            {
               _loc1_.right = 0;
               if(_loc2_ && _loc3_)
               {
               }
               addr94:
               this.newIcon = _loc1_;
               if(!_loc2_)
               {
                  addr99:
                  BindingManager.executeBindings(this,"newIcon",this.newIcon);
               }
               §§goto(addr105);
            }
            _loc1_.dynaBmpSourceName = "new_icon";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(_loc3_)
               {
               }
               addr105:
               return _loc1_;
            }
            addr89:
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr94);
            }
            §§goto(addr99);
         }
         _loc1_.id = "newIcon";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr89);
               }
            }
         }
         §§goto(addr94);
      }
      
      private function _RewardItemSmallSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = -1;
            if(_loc2_)
            {
               _loc1_.right = 0;
               if(_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "buff_16_small";
                  if(!_loc3_)
                  {
                     _loc1_.dynaLibName = "gui_popups_citywheel";
                     if(_loc3_)
                     {
                     }
                     addr73:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     addr83:
                     BindingManager.executeBindings(this,"buffMultiplier",this.buffMultiplier);
                  }
                  addr78:
                  this.buffMultiplier = _loc1_;
                  if(!_loc3_)
                  {
                     §§goto(addr83);
                  }
               }
            }
            _loc1_.id = "buffMultiplier";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               §§goto(addr78);
            }
            §§goto(addr73);
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get buffMultiplier() : BriskImageDynaLib
      {
         return this._1628856716buffMultiplier;
      }
      
      public function set buffMultiplier(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1628856716buffMultiplier;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1628856716buffMultiplier = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buffMultiplier",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cardBoardGfx() : BriskImageDynaLib
      {
         return this._2074527203cardBoardGfx;
      }
      
      public function set cardBoardGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2074527203cardBoardGfx;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._2074527203cardBoardGfx = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cardBoardGfx",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get item() : BriskImageDynaLib
      {
         return this._3242771item;
      }
      
      public function set item(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3242771item;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._3242771item = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"item",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get newIcon() : BriskImageDynaLib
      {
         return this._1844873785newIcon;
      }
      
      public function set newIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1844873785newIcon;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1844873785newIcon = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newIcon",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get pricingBg() : BriskImageDynaLib
      {
         return this._2121281877pricingBg;
      }
      
      public function set pricingBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2121281877pricingBg;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingBg",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._2121281877pricingBg = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get pricingIcon() : BriskImageDynaLib
      {
         return this._1557790047pricingIcon;
      }
      
      public function set pricingIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1557790047pricingIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1557790047pricingIcon = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingIcon",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get qualityBadge() : BriskImageDynaLib
      {
         return this._191188508qualityBadge;
      }
      
      public function set qualityBadge(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._191188508qualityBadge;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this._191188508qualityBadge = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"qualityBadge",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get stickyTape() : BriskMCDynaLib
      {
         return this._1177829717stickyTape;
      }
      
      public function set stickyTape(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1177829717stickyTape;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1177829717stickyTape = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stickyTape",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : RewardItemComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:RewardItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

