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
   
   public class RewardItemBigSkin extends SparkSkin implements IStateClient2
   {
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
      
      public function RewardItemBigSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
                  this.mxmlContent = [this._RewardItemBigSkin_Group1_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr64);
               }
            }
         }
         this.currentState = "normal";
         if(_loc1_ || _loc1_)
         {
            §§goto(addr64);
         }
         addr64:
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function _RewardItemBigSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 251;
            if(_loc2_ || _loc3_)
            {
               _loc1_.width = 200;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._RewardItemBigSkin_Group2_c(),this._RewardItemBigSkin_BriskImageDynaLib3_i(),this._RewardItemBigSkin_BriskMCDynaLib1_i(),this._RewardItemBigSkin_BriskImageDynaLib4_i(),this._RewardItemBigSkin_BriskImageDynaLib5_i(),this._RewardItemBigSkin_Group3_c()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc2_))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 0;
            if(!_loc2_)
            {
               _loc1_.height = 85;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.mxmlContent = [this._RewardItemBigSkin_BriskImageDynaLib1_i(),this._RewardItemBigSkin_HGroup1_c()];
                     if(!(_loc2_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr81);
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.dynaBmpSourceName = "rewardcomponentPriceBg_big";
                     if(_loc3_)
                     {
                     }
                     addr94:
                     BindingManager.executeBindings(this,"pricingBg",this.pricingBg);
                  }
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr84:
                  this.pricingBg = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr94);
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
                  §§goto(addr84);
               }
               §§goto(addr94);
            }
            return _loc1_;
         }
         _loc1_.id = "pricingBg";
         if(_loc2_)
         {
         }
         §§goto(addr67);
      }
      
      private function _RewardItemBigSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 40;
               if(!_loc2_)
               {
                  _loc1_.bottom = 13;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr96);
                  }
                  §§goto(addr74);
               }
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc2_))
               {
                  addr74:
                  _loc1_.mxmlContent = [this._RewardItemBigSkin_LocaLabel1_i(),this._RewardItemBigSkin_BriskImageDynaLib2_i()];
                  if(_loc2_)
                  {
                  }
                  _loc1_.document = this;
               }
               §§goto(addr96);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr74);
            }
         }
         addr96:
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               _loc1_.id = "labelDisplay";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr59:
                  this.labelDisplay = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            }
            §§goto(addr70);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr59);
         }
         addr70:
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ && Boolean(this))
            {
            }
            addr56:
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               addr73:
               this.pricingIcon = _loc1_;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr89);
            }
            §§goto(addr83);
         }
         _loc1_.id = "pricingIcon";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
               addr83:
               BindingManager.executeBindings(this,"pricingIcon",this.pricingIcon);
               addr89:
               return _loc1_;
            }
            §§goto(addr73);
         }
         §§goto(addr56);
      }
      
      private function _RewardItemBigSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.top = 6;
            if(!_loc3_)
            {
               _loc1_.id = "cardBoardGfx";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            this.cardBoardGfx = _loc1_;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"cardBoardGfx",this.cardBoardGfx);
         addr89:
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc3_ || _loc2_)
               {
               }
               addr99:
               this.stickyTape = _loc1_;
               if(_loc3_)
               {
                  addr104:
                  BindingManager.executeBindings(this,"stickyTape",this.stickyTape);
               }
            }
            §§goto(addr110);
         }
         _loc1_.percentWidth = 80;
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(_loc3_)
               {
               }
               §§goto(addr110);
            }
            _loc1_.id = "stickyTape";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr110:
                     return _loc1_;
                  }
               }
               §§goto(addr99);
            }
         }
         §§goto(addr104);
      }
      
      private function _RewardItemBigSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "hip_badge_common_big";
               if(!_loc3_)
               {
                  _loc1_.top = 6;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
                  _loc1_.visible = false;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr83);
               }
            }
            _loc1_.id = "qualityBadge";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr83);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr83);
            }
         }
         BindingManager.executeBindings(this,"qualityBadge",this.qualityBadge);
         addr83:
         this.qualityBadge = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.right = 0;
               if(_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "new_icon";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr99);
               }
               §§goto(addr83);
            }
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.id = "newIcon";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr83:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                           addr88:
                           this.newIcon = _loc1_;
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr99);
                     }
                  }
               }
            }
            §§goto(addr88);
         }
         BindingManager.executeBindings(this,"newIcon",this.newIcon);
         addr99:
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._RewardItemBigSkin_BriskImageDynaLib6_i()];
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _RewardItemBigSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr93);
         }
         _loc1_.verticalCenter = -20;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "item";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr93);
               }
               addr83:
               this.item = _loc1_;
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr93);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr83);
            }
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"item",this.item);
         return _loc1_;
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._2074527203cardBoardGfx = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cardBoardGfx",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get item() : BriskImageDynaLib
      {
         return this._3242771item;
      }
      
      public function set item(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3242771item;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._3242771item = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"item",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc4_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
            }
         }
         addr67:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr44:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newIcon",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._1844873785newIcon = param1;
         if(_loc4_)
         {
            §§goto(addr44);
         }
         addr63:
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
               if(!_loc4_)
               {
                  this._2121281877pricingBg = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingBg",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get pricingIcon() : BriskImageDynaLib
      {
         return this._1557790047pricingIcon;
      }
      
      public function set pricingIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1557790047pricingIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1557790047pricingIcon = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingIcon",_loc2_,param1));
            }
         }
         addr63:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._191188508qualityBadge = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"qualityBadge",_loc2_,param1));
         addr67:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1177829717stickyTape = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stickyTape",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : RewardItemComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:RewardItemComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr73:
      }
   }
}

