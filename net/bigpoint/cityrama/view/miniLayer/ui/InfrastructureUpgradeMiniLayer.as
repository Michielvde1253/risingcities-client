package net.bigpoint.cityrama.view.miniLayer.ui
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.miniLayer.vo.InfraUpgradeMiniLayerVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.HeaderComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.skins.DynamicPlusButtonSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class InfrastructureUpgradeMiniLayer extends MiniLayerWindow
   {
      public static const START_UPGRADE:String = "START_UPGRADE";
      
      public static const OPEN_RC_REBUY:String = "OPEN_RC_REBUY";
      
      public static const START_INSTA_UPGRADE:String = "START_INSTA_UPGRADE";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && InfrastructureUpgradeMiniLayer))
      {
         START_UPGRADE = "START_UPGRADE";
         if(_loc2_ || _loc2_)
         {
            OPEN_RC_REBUY = "OPEN_RC_REBUY";
            if(!(_loc1_ && _loc1_))
            {
               START_INSTA_UPGRADE = "START_INSTA_UPGRADE";
               if(_loc1_)
               {
               }
            }
         }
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
      
      private var _94849540cost1:RequirementMiniComponent;
      
      private var _94849541cost2:RequirementMiniComponent;
      
      private var _94849542cost3:RequirementMiniComponent;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1221270899header:HeaderComponent;
      
      private var _273241018mainGroup:VGroup;
      
      private var _236614105rcBuyButton:DynamicPlusButton;
      
      private var _746926070rcCostLabel:LocaLabel;
      
      private var _1943111220startButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:InfraUpgradeMiniLayerVo;
      
      private var _isDirty:Boolean;
      
      public function InfrastructureUpgradeMiniLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               §§goto(addr63);
            }
            §§goto(addr51);
         }
         this.width = 540;
         if(!(_loc1_ && Boolean(this)))
         {
            addr51:
            this.height = 313;
            if(!_loc1_)
            {
               §§goto(addr63);
            }
            addr63:
            this.showAttentionSign = true;
            if(!_loc1_)
            {
               addr68:
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._InfrastructureUpgradeMiniLayer_Array1_c);
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr86);
            }
            this.addEventListener("creationComplete",this.___InfrastructureUpgradeMiniLayer_MiniLayerWindow1_creationComplete);
            addr86:
            return;
         }
         §§goto(addr68);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr43);
         }
         this.__moduleFactoryInitialized = true;
         addr43:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            attentionSign.dynaLibName = "gui_popups_miniLayer";
            if(_loc1_)
            {
            }
            §§goto(addr29);
         }
         attentionSign.dynaBmpSourceName = "icon_upgrade";
         addr29:
      }
      
      override protected function commitProperties() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc1_:Vector.<RequirementMiniComponent> = null;
         var _loc2_:RequirementMiniComponent = null;
         var _loc3_:* = 0;
         var _loc4_:ConfigOutputDTO = null;
         if(_loc8_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(_loc8_)
            {
               §§push(Boolean(this._data));
               if(!(_loc9_ && Boolean(_loc2_)))
               {
                  §§goto(addr62);
               }
               §§pop();
               if(_loc9_)
               {
               }
               §§goto(addr75);
            }
            this.flavourText.text = this._data.flavourText;
            if(_loc8_)
            {
               §§goto(addr75);
            }
            §§goto(addr114);
         }
         §§push(this._isDirty);
         if(!_loc9_)
         {
            §§goto(addr61);
         }
         addr62:
         if(§§pop())
         {
            if(_loc9_ && Boolean(_loc3_))
            {
            }
            addr61:
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(!(_loc9_ && Boolean(_loc1_)))
            {
               this._isDirty = false;
               if(_loc9_)
               {
               }
            }
            addr75:
            this.rcCostLabel.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.upgradeBuy",[this._data.instantRCCost]);
            if(!_loc9_)
            {
               title = this._data.title;
               if(_loc8_ || Boolean(_loc1_))
               {
               }
               addr114:
               _loc1_ = new <RequirementMiniComponent>[this.cost1,this.cost2,this.cost3];
               var _loc5_:* = 0;
               var _loc6_:* = _loc1_;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc6_,_loc5_));
                  if(!(_loc9_ && Boolean(_loc2_)))
                  {
                     if(§§pop())
                     {
                        _loc2_ = §§nextvalue(_loc5_,_loc6_);
                        if(_loc8_ || Boolean(this))
                        {
                           _loc2_.visible = _loc2_.includeInLayout = false;
                        }
                        continue;
                     }
                     if(!(_loc9_ && Boolean(_loc3_)))
                     {
                        if(_loc8_)
                        {
                           if(!(_loc9_ && Boolean(this)))
                           {
                              §§push(0);
                              if(_loc8_)
                              {
                                 _loc3_ = §§pop();
                                 if(!_loc9_)
                                 {
                                    §§push(0);
                                 }
                              }
                              _loc5_ = §§pop();
                              if(!_loc9_)
                              {
                                 _loc6_ = this._data.upgradeCosts;
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc6_,_loc5_));
                                    break loop0;
                                 }
                              }
                           }
                           addr353:
                           this.header.label = LocaUtils.getString("rcl.miniLayer.upgrade","rcl.miniLayer.upgrade.costs");
                        }
                        addr289:
                        if(_loc8_)
                        {
                           §§push(this.rcBuyButton);
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              §§push(this._data);
                              if(!(_loc9_ && Boolean(this)))
                              {
                                 §§push(§§pop().userRCStock);
                                 if(_loc8_ || Boolean(_loc1_))
                                 {
                                    §§pop().showPlus = §§pop() < this._data.instantRCCost;
                                    addr345:
                                    if(_loc8_)
                                    {
                                       §§push(this.rcBuyButton);
                                    }
                                    this.startButton.enabled = this._data.affordable;
                                    if(_loc9_)
                                    {
                                    }
                                 }
                                 addr337:
                                 §§pop().priceToConfirm = §§pop();
                                 if(_loc8_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr345);
                                 }
                              }
                              addr329:
                              §§goto(addr337);
                              §§push(§§pop().instantRCCost);
                           }
                           §§goto(addr329);
                           §§push(this._data);
                        }
                        §§goto(addr353);
                     }
                     §§goto(addr289);
                  }
                  break;
               }
               while(true)
               {
                  if(§§pop())
                  {
                     _loc4_ = §§nextvalue(_loc5_,_loc6_);
                     if(_loc4_.goodConfig)
                     {
                        if(!(_loc9_ && Boolean(this)))
                        {
                           _loc1_[_loc3_].visible = _loc1_[_loc3_].includeInLayout = true;
                           if(_loc8_)
                           {
                           }
                           addr263:
                        }
                        _loc1_[_loc3_].setData(_loc4_,this._data.upgradeCostsAffordable[_loc3_]);
                        if(!(_loc8_ || Boolean(_loc3_)))
                        {
                           continue;
                        }
                        §§goto(addr263);
                     }
                     else if(_loc4_.resourceConfig)
                     {
                        if(!(_loc8_ || Boolean(_loc3_)))
                        {
                           continue;
                        }
                        this.startButton.label = LocaUtils.getThousendSeperatedNumber(Math.abs(_loc4_.outputAmount));
                        if(!_loc8_)
                        {
                           continue;
                        }
                     }
                     _loc3_++;
                     continue;
                  }
                  §§goto(addr288);
               }
            }
            this.startButton.toolTip = this._data.startBtnTooltip;
            §§goto(addr114);
         }
      }
      
      public function set data(param1:InfraUpgradeMiniLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || _loc3_)
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                     this._isDirty = true;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  invalidateProperties();
               }
            }
         }
      }
      
      private function onUpgrade() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            dispatchEvent(new Event(START_UPGRADE,true,true));
         }
      }
      
      private function onInstaUpgrade() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._data.userRCStock >= this._data.instantRCCost)
            {
               if(!_loc1_)
               {
                  dispatchEvent(new Event(START_INSTA_UPGRADE,true,true));
                  if(_loc2_)
                  {
                  }
               }
            }
            else
            {
               dispatchEvent(new Event(OPEN_RC_REBUY,true,true));
            }
         }
      }
      
      private function _InfrastructureUpgradeMiniLayer_Array1_c() : Array
      {
         return [this._InfrastructureUpgradeMiniLayer_VGroup1_i()];
      }
      
      private function _InfrastructureUpgradeMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!_loc2_)
                     {
                        _loc1_.paddingTop = -20;
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                        §§goto(addr131);
                     }
                  }
                  §§goto(addr110);
               }
               addr82:
               _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_HGroup1_c(),this._InfrastructureUpgradeMiniLayer_Group1_c(),this._InfrastructureUpgradeMiniLayer_HGroup3_c()];
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "mainGroup";
                  if(_loc3_)
                  {
                     addr110:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           addr115:
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr131);
                     }
                     this.mainGroup = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr131);
               }
               §§goto(addr115);
            }
            §§goto(addr125);
         }
         _loc1_.gap = 5;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr82);
         }
         addr125:
         BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
         addr131:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.height = 40;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr93);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_LocaLabel1_i()];
                  if(_loc2_ || Boolean(_loc1_))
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
            §§goto(addr93);
         }
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                     _loc1_.id = "flavourText";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               addr79:
               this.flavourText = _loc1_;
               if(_loc3_)
               {
                  BindingManager.executeBindings(this,"flavourText",this.flavourText);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 474;
            if(_loc2_)
            {
            }
            addr57:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr65);
         }
         _loc1_.height = 121;
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_BriskImageDynaLib1_c(),this._InfrastructureUpgradeMiniLayer_VGroup2_c()];
            if(_loc3_)
            {
            }
            addr65:
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      private function _InfrastructureUpgradeMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "dept_upgrade_bg";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaLibName = "gui_popups_miniLayer";
               if(_loc2_)
               {
               }
            }
            _loc1_.width = 474;
            if(_loc2_)
            {
               _loc1_.height = 121;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr71);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc3_)
                  {
                     _loc1_.paddingTop = 10;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               addr87:
               _loc1_.document = this;
            }
            §§goto(addr90);
         }
         _loc1_.gap = 20;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_HeaderComponent1_i(),this._InfrastructureUpgradeMiniLayer_HGroup2_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr87);
                  }
               }
            }
         }
         addr90:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_HeaderComponent1_i() : HeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HeaderComponent = new HeaderComponent();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 28;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr105);
               }
            }
            §§goto(addr99);
         }
         _loc1_.id = "header";
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            this.header = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr99:
               BindingManager.executeBindings(this,"header",this.header);
               §§goto(addr105);
            }
         }
         addr105:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.maxWidth = 470;
               if(!_loc2_)
               {
                  _loc1_.minWidth = 1;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.gap = 16;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
               _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_RequirementMiniComponent1_i(),this._InfrastructureUpgradeMiniLayer_RequirementMiniComponent2_i(),this._InfrastructureUpgradeMiniLayer_RequirementMiniComponent3_i()];
               if(_loc3_)
               {
               }
               §§goto(addr88);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_RequirementMiniComponent1_i() : RequirementMiniComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RequirementMiniComponent = new RequirementMiniComponent();
         if(!_loc2_)
         {
            _loc1_.id = "cost1";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr65);
               }
            }
            §§goto(addr59);
         }
         this.cost1 = _loc1_;
         if(_loc3_)
         {
            addr59:
            BindingManager.executeBindings(this,"cost1",this.cost1);
            §§goto(addr65);
         }
         addr65:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_RequirementMiniComponent2_i() : RequirementMiniComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RequirementMiniComponent = new RequirementMiniComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "cost2";
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr53);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr53:
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
                  addr63:
                  this.cost2 = _loc1_;
                  if(_loc2_)
                  {
                     BindingManager.executeBindings(this,"cost2",this.cost2);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr63);
      }
      
      private function _InfrastructureUpgradeMiniLayer_RequirementMiniComponent3_i() : RequirementMiniComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RequirementMiniComponent = new RequirementMiniComponent();
         if(!_loc2_)
         {
            _loc1_.id = "cost3";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     addr59:
                     BindingManager.executeBindings(this,"cost3",this.cost3);
                  }
               }
            }
            §§goto(addr65);
         }
         this.cost3 = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr59);
         }
         addr65:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.gap = 8;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_Group2_c(),this._InfrastructureUpgradeMiniLayer_DynamicPlusButton1_i()];
                     if(_loc2_ || _loc2_)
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_HGroup4_c(),this._InfrastructureUpgradeMiniLayer_MultistateButton1_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr43);
            }
         }
         _loc1_.document = this;
         addr43:
         return _loc1_;
      }
      
      private function _InfrastructureUpgradeMiniLayer_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 204;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr91:
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                        }
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr67);
               }
            }
            _loc1_.mxmlContent = [this._InfrastructureUpgradeMiniLayer_LocaLabel2_i()];
            addr72:
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr91);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc2_)
         {
            addr67:
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _InfrastructureUpgradeMiniLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
            }
            addr35:
            _loc1_.maxDisplayedLines = 3;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.styleName = "residentialProgressComment";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "rcCostLabel";
               if(_loc3_)
               {
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§goto(addr89);
                     }
                  }
               }
               addr89:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr94:
                  this.rcCostLabel = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr110);
               }
               BindingManager.executeBindings(this,"rcCostLabel",this.rcCostLabel);
               addr110:
               return _loc1_;
            }
            §§goto(addr94);
         }
         _loc1_.minWidth = 1;
         if(!_loc2_)
         {
            §§goto(addr35);
         }
         §§goto(addr72);
      }
      
      private function _InfrastructureUpgradeMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "confirm";
            if(_loc3_)
            {
               _loc1_.width = 204;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.imageNameLeft = "cc_icon_medium";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr96:
                  this.startButton = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr112);
               }
               §§goto(addr106);
            }
         }
         _loc1_.libNameLeft = "gui_popups_paperPopup";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.addEventListener("click",this.__startButton_click);
            if(!_loc2_)
            {
               _loc1_.id = "startButton";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr96);
               }
            }
            §§goto(addr96);
         }
         addr106:
         BindingManager.executeBindings(this,"startButton",this.startButton);
         addr112:
         return _loc1_;
      }
      
      public function __startButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onUpgrade();
         }
      }
      
      private function _InfrastructureUpgradeMiniLayer_DynamicPlusButton1_i() : DynamicPlusButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicPlusButton = new DynamicPlusButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 40;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.useConfirmation = true;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            _loc1_.iconImageName = "dd_button_icon";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.iconLibName = "gui_resources_icons";
               if(_loc2_)
               {
               }
               §§goto(addr108);
            }
            _loc1_.setStyle("skinClass",DynamicPlusButtonSkin);
            if(_loc2_)
            {
               _loc1_.addEventListener("click",this.__rcBuyButton_click);
               if(_loc3_)
               {
               }
               §§goto(addr86);
            }
            addr74:
            _loc1_.addEventListener("rollOut",this.__rcBuyButton_rollOut);
            if(_loc2_ || _loc2_)
            {
               addr86:
               _loc1_.addEventListener("rollOver",this.__rcBuyButton_rollOver);
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "rcBuyButton";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr108:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr141);
            }
            this.rcBuyButton = _loc1_;
            if(_loc3_)
            {
            }
            addr141:
            return _loc1_;
         }
         BindingManager.executeBindings(this,"rcBuyButton",this.rcBuyButton);
         §§goto(addr86);
      }
      
      public function __rcBuyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onInstaUpgrade();
         }
      }
      
      public function __rcBuyButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.rcCostLabel.visible = false;
            if(_loc2_)
            {
               this.startButton.visible = true;
            }
         }
      }
      
      public function __rcBuyButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.rcCostLabel.visible = true;
            if(_loc3_ || _loc3_)
            {
               this.startButton.visible = false;
            }
         }
      }
      
      public function ___InfrastructureUpgradeMiniLayer_MiniLayerWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cost1() : RequirementMiniComponent
      {
         return this._94849540cost1;
      }
      
      public function set cost1(param1:RequirementMiniComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._94849540cost1;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._94849540cost1 = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cost1",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get cost2() : RequirementMiniComponent
      {
         return this._94849541cost2;
      }
      
      public function set cost2(param1:RequirementMiniComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._94849541cost2;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._94849541cost2 = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cost2",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cost3() : RequirementMiniComponent
      {
         return this._94849542cost3;
      }
      
      public function set cost3(param1:RequirementMiniComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._94849542cost3;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._94849542cost3 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cost3",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._800887486flavourText = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : HeaderComponent
      {
         return this._1221270899header;
      }
      
      public function set header(param1:HeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1221270899header = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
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
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get rcBuyButton() : DynamicPlusButton
      {
         return this._236614105rcBuyButton;
      }
      
      public function set rcBuyButton(param1:DynamicPlusButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._236614105rcBuyButton;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._236614105rcBuyButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rcBuyButton",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get rcCostLabel() : LocaLabel
      {
         return this._746926070rcCostLabel;
      }
      
      public function set rcCostLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._746926070rcCostLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._746926070rcCostLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rcCostLabel",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get startButton() : MultistateButton
      {
         return this._1943111220startButton;
      }
      
      public function set startButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1943111220startButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1943111220startButton = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startButton",_loc2_,param1));
            }
         }
         addr67:
      }
   }
}

