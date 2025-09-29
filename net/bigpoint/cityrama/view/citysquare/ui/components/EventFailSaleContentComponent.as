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
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class EventFailSaleContentComponent extends HGroup
   {
      private var _1480909402acceptButton:MultistateButton;
      
      private var _1990131276cancelButton:MultistateButton;
      
      private var _292147534costGroup:HGroup;
      
      private var _288049369costLabel:LocaLabel;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _1481293013priceLabel:LocaLabel;
      
      private var _934326481reward:RewardItemComponent;
      
      private var _2111053664xplanationLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:RewardItemComponentVo;
      
      private var _price:Number = 0;
      
      private var _affordable:Boolean;
      
      private var _isDirty:Boolean;
      
      public function EventFailSaleContentComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
               }
               addr112:
               this.mxmlContent = [this._EventFailSaleContentComponent_HGroup2_c(),this._EventFailSaleContentComponent_VGroup1_c()];
               if(!_loc2_)
               {
                  addr121:
                  this.addEventListener("creationComplete",this.___EventFailSaleContentComponent_HGroup1_creationComplete);
               }
            }
            this.verticalAlign = "middle";
            if(!(_loc2_ && _loc1_))
            {
               this.horizontalAlign = "center";
               if(_loc1_ || Boolean(this))
               {
                  this.percentWidth = 100;
                  if(_loc1_ || _loc1_)
                  {
                  }
                  this.maxWidth = 480;
                  addr95:
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr112);
                  }
               }
               this.percentHeight = 100;
               if(_loc1_ || _loc1_)
               {
                  this.gap = 0;
                  if(!_loc2_)
                  {
                     §§goto(addr95);
                  }
                  §§goto(addr112);
               }
            }
            §§goto(addr121);
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr53);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || Boolean(this))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr53:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._data));
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop();
                        if(_loc1_ || _loc2_)
                        {
                           §§push(this._isDirty);
                           if(_loc1_)
                           {
                           }
                        }
                        §§goto(addr137);
                     }
                  }
                  §§goto(addr46);
               }
               addr46:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     this._isDirty = false;
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(this.acceptButton);
                        if(_loc1_)
                        {
                           §§push(this._affordable);
                           if(_loc1_)
                           {
                              §§pop().showSparkle = §§pop();
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              addr132:
                              this.reward.data = this._data;
                           }
                           addr96:
                           §§pop().showPlus = !§§pop();
                           addr95:
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                        §§pop().priceToConfirm = this._price;
                        addr106:
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr106);
                     §§push(this.acceptButton);
                  }
               }
               addr137:
               return;
               §§push(§§pop());
            }
            this.priceLabel.text = LocaUtils.getThousendSeperatedNumber(this._price);
            if(!_loc2_)
            {
               §§goto(addr132);
            }
            §§goto(addr137);
         }
         §§push(this.acceptButton);
         if(!_loc2_)
         {
            §§push(this._affordable);
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr95);
            }
            §§goto(addr96);
         }
         §§goto(addr106);
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.headerLabel.text = LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.header.sale");
            if(_loc2_ || _loc3_)
            {
               §§push(this.acceptButton);
               if(_loc2_)
               {
                  §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.btn.sale"));
                  if(_loc2_)
                  {
                     §§pop().label = §§pop();
                     addr107:
                     if(_loc2_)
                     {
                        §§push(this.acceptButton);
                     }
                     this.costLabel.text = LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.costs");
                     if(_loc2_ || _loc3_)
                     {
                        addr121:
                        this.xplanationLabel.text = LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.text.sale");
                     }
                  }
                  addr53:
                  §§pop().toolTip = §§pop();
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(this.cancelButton);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.btn.cancelSale"));
                        if(_loc2_ || Boolean(this))
                        {
                           §§pop().label = §§pop();
                           if(_loc2_)
                           {
                           }
                           §§goto(addr121);
                        }
                        addr97:
                        §§pop().toolTip = §§pop();
                        if(!_loc3_)
                        {
                           §§goto(addr107);
                        }
                     }
                     addr93:
                     §§goto(addr97);
                     §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.btn.tooltip.cancelSale"));
                  }
                  §§goto(addr93);
                  §§push(this.cancelButton);
               }
               §§goto(addr53);
               §§push(LocaUtils.getString("rcl.citysquare.popup.fail","rcl.citysquare.popup.fail.btn.tooltip.sale"));
            }
         }
      }
      
      private function onButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1.target == this.acceptButton)
            {
               if(!_loc2_)
               {
                  if(this.acceptButton.showPlus)
                  {
                     if(_loc3_ || _loc3_)
                     {
                        dispatchEvent(new Event(CitySquareEventFailPopup.OPEN_TREASURY,true,true));
                        if(_loc2_)
                        {
                        }
                        addr69:
                     }
                  }
                  else
                  {
                     dispatchEvent(new Event(CitySquareEventFailPopup.BUY_REWARD,true,true));
                     if(!_loc2_)
                     {
                        §§goto(addr69);
                     }
                  }
               }
            }
            else
            {
               dispatchEvent(new Event(CitySquareEventFailPopup.CANCEL_BUY_REWARD,true,true));
            }
            return;
         }
         §§goto(addr69);
      }
      
      public function setData(param1:RewardItemComponentVo, param2:Number, param3:Boolean) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            this._data = param1;
            if(!_loc5_)
            {
               this._price = param2;
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr49);
         }
         this._affordable = param3;
         if(_loc4_)
         {
            this._isDirty = true;
            if(_loc4_)
            {
               invalidateProperties();
            }
         }
         addr49:
      }
      
      private function _EventFailSaleContentComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.paddingTop = 42;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._EventFailSaleContentComponent_Group1_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr90);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr90);
            }
         }
         addr90:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._EventFailSaleContentComponent_RewardItemComponent1_i(),this._EventFailSaleContentComponent_BriskImageDynaLib1_c()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr48);
            }
         }
         _loc1_.document = this;
         addr48:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_RewardItemComponent1_i() : RewardItemComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RewardItemComponent = new RewardItemComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.showBottomPaper = false;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "reward";
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr69:
         this.reward = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            BindingManager.executeBindings(this,"reward",this.reward);
         }
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
               if(_loc2_)
               {
               }
               §§goto(addr64);
            }
            §§goto(addr54);
         }
         _loc1_.left = -10;
         if(_loc3_)
         {
            addr54:
            _loc1_.top = -5;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr64);
                  }
               }
            }
            §§goto(addr64);
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
                  _loc1_.paddingTop = -5;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr91);
               }
               §§goto(addr88);
            }
            _loc1_.mxmlContent = [this._EventFailSaleContentComponent_Group2_c(),this._EventFailSaleContentComponent_HGroup5_c(),this._EventFailSaleContentComponent_BriskImageDynaLib6_c(),this._EventFailSaleContentComponent_HGroup6_i(),this._EventFailSaleContentComponent_HGroup7_c()];
            §§goto(addr56);
         }
         _loc1_.gap = 6;
         if(!_loc3_)
         {
            addr56:
            if(_loc2_)
            {
               §§goto(addr78);
            }
            addr88:
            _loc1_.document = this;
            addr91:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _EventFailSaleContentComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._EventFailSaleContentComponent_HGroup3_c(),this._EventFailSaleContentComponent_HGroup4_c(),this._EventFailSaleContentComponent_BriskImageDynaLib5_c()];
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr87);
         }
         _loc1_.document = this;
         addr87:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  addr56:
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr66:
                     _loc1_.height = 40;
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.minWidth = 240;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
               }
               §§goto(addr112);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               §§goto(addr56);
            }
            §§goto(addr66);
         }
         _loc1_.mxmlContent = [this._EventFailSaleContentComponent_BriskImageDynaLib2_c(),this._EventFailSaleContentComponent_BriskImageDynaLib3_c(),this._EventFailSaleContentComponent_BriskImageDynaLib4_c()];
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr56);
               }
            }
         }
         addr112:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc3_)
               {
               }
               addr59:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr67);
            }
            §§goto(addr64);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr59);
         }
         addr64:
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  addr79:
                  _loc1_.document = this;
               }
            }
            §§goto(addr82);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr79);
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_)
               {
               }
               addr68:
               _loc1_.document = this;
            }
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr68);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 80;
            if(!_loc2_)
            {
               _loc1_.height = 40;
               if(_loc2_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr96);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr96:
               _loc1_.document = this;
               §§goto(addr79);
            }
         }
         addr79:
         _loc1_.mxmlContent = [this._EventFailSaleContentComponent_LocaLabel1_i()];
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "StatusBarStyle";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "headerLabel";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr69:
                  this.headerLabel = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     addr79:
                     BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr69);
         }
         §§goto(addr79);
      }
      
      private function _EventFailSaleContentComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "sparkle_single_big";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.left = -10;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.top = -15;
               if(_loc2_)
               {
               }
               addr73:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_HGroup5_c() : HGroup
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
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr89);
            }
            _loc1_.height = 60;
            if(!_loc2_)
            {
               _loc1_.maxHeight = 60;
               if(_loc2_)
               {
               }
               addr74:
               _loc1_.mxmlContent = [this._EventFailSaleContentComponent_LocaLabel2_i()];
               if(_loc3_)
               {
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
            }
            _loc1_.document = this;
            addr89:
            return _loc1_;
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr74);
         }
         §§goto(addr81);
      }
      
      private function _EventFailSaleContentComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "avatarText";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.maxWidth = 220;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.maxDisplayedLines = 5;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr98:
                     this.xplanationLabel = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr109);
               }
               addr76:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
               §§goto(addr98);
            }
            BindingManager.executeBindings(this,"xplanationLabel",this.xplanationLabel);
            §§goto(addr109);
         }
         _loc1_.id = "xplanationLabel";
         if(_loc2_)
         {
            §§goto(addr76);
         }
         addr109:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "head_line_long";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.mxmlContent = [this._EventFailSaleContentComponent_LocaLabel3_i(),this._EventFailSaleContentComponent_BriskImageDynaLib7_c(),this._EventFailSaleContentComponent_LocaLabel4_i()];
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr73:
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr100:
                        BindingManager.executeBindings(this,"costGroup",this.costGroup);
                     }
                  }
               }
               _loc1_.id = "costGroup";
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr73);
               }
            }
            §§goto(addr106);
         }
         this.costGroup = _loc1_;
         if(_loc3_)
         {
            §§goto(addr100);
         }
         addr106:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "avatarText";
            if(_loc2_)
            {
               _loc1_.id = "costLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr68);
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         this.costLabel = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"costLabel",this.costLabel);
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "rc_icon_small";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "avatarText";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.id = "priceLabel";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr73);
         }
         addr63:
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            addr73:
            this.priceLabel = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"priceLabel",this.priceLabel);
            }
         }
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.gap = 20;
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
            _loc1_.paddingLeft = 5;
            if(!_loc2_)
            {
               _loc1_.paddingRight = 5;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.mxmlContent = [this._EventFailSaleContentComponent_MultistateButton1_i(),this._EventFailSaleContentComponent_MultistateButton2_i()];
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr88);
               }
            }
         }
         addr88:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EventFailSaleContentComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.styleName = "abort";
               if(!_loc3_)
               {
                  _loc1_.addEventListener("click",this.__cancelButton_click);
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               _loc1_.id = "cancelButton";
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr85);
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr75:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr80:
                  this.cancelButton = _loc1_;
                  if(!_loc3_)
                  {
                     §§goto(addr85);
                  }
               }
               §§goto(addr85);
            }
            addr85:
            BindingManager.executeBindings(this,"cancelButton",this.cancelButton);
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      public function __cancelButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.onButtonClick(param1);
         }
      }
      
      private function _EventFailSaleContentComponent_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.styleName = "confirm";
               if(!_loc2_)
               {
                  _loc1_.useConfirmation = true;
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__acceptButton_click);
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr81);
               }
               addr59:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr81);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.id = "acceptButton";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr59);
         }
         addr81:
         this.acceptButton = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"acceptButton",this.acceptButton);
         }
         return _loc1_;
      }
      
      public function __acceptButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onButtonClick(param1);
         }
      }
      
      public function ___EventFailSaleContentComponent_HGroup1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get acceptButton() : MultistateButton
      {
         return this._1480909402acceptButton;
      }
      
      public function set acceptButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1480909402acceptButton;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1480909402acceptButton = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"acceptButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cancelButton() : MultistateButton
      {
         return this._1990131276cancelButton;
      }
      
      public function set cancelButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1990131276cancelButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1990131276cancelButton = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cancelButton",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get costGroup() : HGroup
      {
         return this._292147534costGroup;
      }
      
      public function set costGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._292147534costGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._292147534costGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costGroup",_loc2_,param1));
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get costLabel() : LocaLabel
      {
         return this._288049369costLabel;
      }
      
      public function set costLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._288049369costLabel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._288049369costLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costLabel",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr65);
            }
         }
         addr73:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1166031975headerLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get priceLabel() : LocaLabel
      {
         return this._1481293013priceLabel;
      }
      
      public function set priceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1481293013priceLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._1481293013priceLabel = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr53);
         }
         addr72:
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
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._934326481reward = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reward",_loc2_,param1));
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2111053664xplanationLabel = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"xplanationLabel",_loc2_,param1));
         addr72:
      }
   }
}

