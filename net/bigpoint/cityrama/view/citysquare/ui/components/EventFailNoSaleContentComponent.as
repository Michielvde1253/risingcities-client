package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.RewardItemComponent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class EventFailNoSaleContentComponent extends HGroup
   {
      private var _1166031975headerLabel:LocaLabel;
      
      private var _1984686051layerButton:MultistateButton;
      
      private var _934326481reward:RewardItemComponent;
      
      private var _2111053664xplanationLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:RewardItemComponentVo;
      
      private var _isDirty:Boolean;
      
      public function EventFailNoSaleContentComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr75);
            }
            this.horizontalAlign = "center";
            if(_loc1_ || _loc1_)
            {
            }
            addr60:
            this.percentHeight = 100;
            if(_loc1_)
            {
               this.gap = 0;
               if(_loc1_ || _loc2_)
               {
                  §§goto(addr75);
               }
               §§goto(addr92);
            }
            §§goto(addr106);
         }
         this.percentWidth = 100;
         if(_loc1_ || _loc2_)
         {
            §§goto(addr60);
         }
         addr75:
         this.maxWidth = 480;
         if(_loc1_ || Boolean(this))
         {
            addr92:
            this.mxmlContent = [this._EventFailNoSaleContentComponent_HGroup2_c(),this._EventFailNoSaleContentComponent_VGroup1_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               addr106:
               this.addEventListener("creationComplete",this.___EventFailNoSaleContentComponent_HGroup1_creationComplete);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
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
               §§push(Boolean(this._data));
               if(_loc1_)
               {
                  addr65:
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                     }
                     addr57:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        this._isDirty = false;
                        if(!(_loc2_ && _loc2_))
                        {
                           addr83:
                           this.reward.data = this._data;
                        }
                     }
                  }
               }
               §§pop();
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr83);
            }
            return;
         }
         §§push(this._isDirty);
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr57);
         }
         §§goto(addr65);
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.headerLabel.text = LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.header.noSale");
            if(_loc3_ || Boolean(param1))
            {
               §§push(this.layerButton);
               if(_loc3_ || Boolean(param1))
               {
                  §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.btn.noSale"));
                  if(!_loc2_)
                  {
                     §§pop().label = §§pop();
                     if(_loc3_)
                     {
                     }
                     addr71:
                     this.xplanationLabel.text = LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.text.noSale");
                  }
                  addr68:
                  §§pop().toolTip = §§pop();
                  if(!_loc2_)
                  {
                     §§goto(addr71);
                  }
               }
               addr64:
               §§goto(addr68);
               §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.btn.tooltip.noSale"));
            }
            §§goto(addr64);
            §§push(this.layerButton);
         }
      }
      
      private function onButtonClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event(CitySquareEventFailPopup.CANCEL_BUY_REWARD,true,true));
         }
      }
      
      public function set data(param1:RewardItemComponentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(RandomUtilities.isUnEqual(param1,this._data))
            {
               if(!_loc3_)
               {
                  this._data = param1;
                  if(!(_loc3_ && _loc2_))
                  {
                     this._isDirty = true;
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
               }
            }
            §§goto(addr52);
         }
         this.commitProperties();
         addr52:
      }
      
      private function _EventFailNoSaleContentComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                     _loc1_.paddingTop = 42;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr81);
            }
         }
         _loc1_.mxmlContent = [this._EventFailNoSaleContentComponent_Group1_c()];
         if(_loc3_)
         {
            §§goto(addr71);
         }
         addr81:
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._EventFailNoSaleContentComponent_RewardItemComponent1_i(),this._EventFailNoSaleContentComponent_BriskImageDynaLib1_c()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_RewardItemComponent1_i() : RewardItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RewardItemComponent = new RewardItemComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.showBottomPaper = false;
            if(!_loc3_)
            {
               _loc1_.id = "reward";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr74);
            }
            §§goto(addr68);
         }
         this.reward = _loc1_;
         if(!_loc3_)
         {
            addr68:
            BindingManager.executeBindings(this,"reward",this.reward);
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_demolish";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.left = -10;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr78);
                  }
               }
            }
            _loc1_.top = -5;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr73);
            }
         }
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.paddingTop = -5;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.mxmlContent = [this._EventFailNoSaleContentComponent_Group2_c(),this._EventFailNoSaleContentComponent_HGroup5_c(),this._EventFailNoSaleContentComponent_MultistateButton1_i()];
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._EventFailNoSaleContentComponent_HGroup3_c(),this._EventFailNoSaleContentComponent_HGroup4_c()];
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr72:
               _loc1_.height = 40;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr94);
            }
            _loc1_.minWidth = 240;
            if(_loc3_)
            {
               addr94:
               _loc1_.mxmlContent = [this._EventFailNoSaleContentComponent_BriskImageDynaLib2_c(),this._EventFailNoSaleContentComponent_BriskImageDynaLib3_c(),this._EventFailNoSaleContentComponent_BriskImageDynaLib4_c()];
               if(_loc3_)
               {
                  addr105:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr110:
                        _loc1_.document = this;
                     }
                  }
               }
               return _loc1_;
            }
            §§goto(addr105);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr72);
               }
               §§goto(addr110);
            }
            §§goto(addr72);
         }
         §§goto(addr105);
      }
      
      private function _EventFailNoSaleContentComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc2_)
               {
               }
               addr68:
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr78);
         }
         _loc1_.percentWidth = 100;
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr78:
            _loc1_.document = this;
            addr81:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _EventFailNoSaleContentComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc3_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            §§goto(addr67);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr67:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _EventFailNoSaleContentComponent_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 80;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr51);
         }
         _loc1_.height = 40;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               addr51:
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr80);
               }
               _loc1_.mxmlContent = [this._EventFailNoSaleContentComponent_LocaLabel1_i()];
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            addr80:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr51);
      }
      
      private function _EventFailNoSaleContentComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "StatusBarStyle";
            if(!_loc3_)
            {
               _loc1_.id = "headerLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  addr63:
                  this.headerLabel = _loc1_;
                  if(!_loc3_)
                  {
                     addr68:
                     BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
                  }
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr63);
            }
            §§goto(addr68);
         }
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.height = 105;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr76:
                  _loc1_.document = this;
               }
               _loc1_.mxmlContent = [this._EventFailNoSaleContentComponent_LocaLabel2_i()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr76);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EventFailNoSaleContentComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "avatarText";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr71);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.maxWidth = 220;
            if(_loc2_)
            {
            }
            §§goto(addr71);
         }
         _loc1_.maxDisplayedLines = 5;
         if(!_loc3_)
         {
            _loc1_.id = "xplanationLabel";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr71);
               }
               §§goto(addr88);
            }
            addr71:
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr88:
               this.xplanationLabel = _loc1_;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr104);
            }
            BindingManager.executeBindings(this,"xplanationLabel",this.xplanationLabel);
            addr104:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _EventFailNoSaleContentComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 207;
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__layerButton_click);
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "layerButton";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                     }
                     this.layerButton = _loc1_;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr96);
         }
         BindingManager.executeBindings(this,"layerButton",this.layerButton);
         addr96:
         return _loc1_;
      }
      
      public function __layerButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.onButtonClick();
         }
      }
      
      public function ___EventFailNoSaleContentComponent_HGroup1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1166031975headerLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1166031975headerLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get layerButton() : MultistateButton
      {
         return this._1984686051layerButton;
      }
      
      public function set layerButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1984686051layerButton;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1984686051layerButton = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerButton",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get reward() : RewardItemComponent
      {
         return this._934326481reward;
      }
      
      public function set reward(param1:RewardItemComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._934326481reward;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._934326481reward = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reward",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get xplanationLabel() : LocaLabel
      {
         return this._2111053664xplanationLabel;
      }
      
      public function set xplanationLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2111053664xplanationLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._2111053664xplanationLabel = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"xplanationLabel",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

