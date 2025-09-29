package net.bigpoint.cityrama.view.hud.ui.components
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
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.menu.vo.HUDVo;
   import net.bigpoint.cityrama.model.menu.vo.SpecialCurrencyVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.DropDownList;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.core.SpriteVisualElement;
   import spark.events.IndexChangeEvent;
   
   public class HUDBar extends Group
   {
      private var _717028414energyHappinessComponent:EnergyHappinessComponent;
      
      private var _1129806925forumButton:DynamicImageButton;
      
      private var _863205922forumGroup:Group;
      
      private var _1846837112humanResources:DropDownListComponent;
      
      private var _2131654161levelBar:LevelBarComponent;
      
      private var _184876379levelGroup:Group;
      
      private var _1695650217levelSparkleSprite:SpriteVisualElement;
      
      private var _1255627100logoutButton:DynamicImageButton;
      
      private var _273241018mainGroup:HGroup;
      
      private var _751905573multiCurrencyResources:DropDownListComponent;
      
      private var _85068827newsButton:DynamicImageButton;
      
      private var _278873964newsGroup:Group;
      
      private var _1848586191realCurrency:CurrencyBar;
      
      private var _729060372realCurrencySparkleSprite:SpriteVisualElement;
      
      private var _590841624residentsSparkleSprite:SpriteVisualElement;
      
      private var _644241750resourcesSparkleSprite:SpriteVisualElement;
      
      private var _947594878simpleCurrencyResources:CurrencyBar;
      
      private var _1463272479supportButton:DynamicImageButton;
      
      private var _290535484virtualCurrency:CurrencyBar;
      
      private var _228246369virtualCurrencySparkleSprite:SpriteVisualElement;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:HUDVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function HUDBar()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(!(_loc2_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
                  this.right = 2;
                  if(!(_loc2_ && _loc1_))
                  {
                     this.left = 1;
                     if(_loc1_ || Boolean(this))
                     {
                     }
                  }
                  addr82:
                  this.mouseEnabled = false;
                  if(_loc1_)
                  {
                  }
                  this.addEventListener("creationComplete",this.___HUDBar_Group1_creationComplete);
               }
               §§goto(addr104);
            }
            this.percentWidth = 100;
            if(_loc1_)
            {
               §§goto(addr82);
            }
         }
         this.mxmlContent = [this._HUDBar_HGroup1_i()];
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr82);
         }
         addr104:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr45);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr45);
         }
         addr45:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.commitProperties();
            if(_loc2_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this._dataIsDirty = false;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  this.virtualCurrency.labelDisplay.text = LocaUtils.getThousendSeperatedNumber(this._data.virtualCurrency);
                  if(_loc2_)
                  {
                     this.realCurrency.labelDisplay.text = LocaUtils.getThousendSeperatedNumber(this._data.realCurrency);
                     if(_loc2_ || _loc1_)
                     {
                     }
                  }
                  addr155:
                  this.energyHappinessComponent.energyBar.progress = this._data.energy;
                  addr153:
                  if(_loc2_)
                  {
                     addr162:
                     this.humanResources.dataProvider = this._data.populationData;
                     if(_loc3_)
                     {
                     }
                  }
                  addr170:
                  §§push(this.multiCurrencyResources);
                  if(!_loc3_)
                  {
                     §§pop().dataProvider = this._data.specialCurrencyData;
                     addr200:
                     if(_loc2_)
                     {
                        addr180:
                        §§push(this.multiCurrencyResources);
                     }
                     §§push(this.simpleCurrencyResources);
                     §§push(this.simpleCurrencyResources);
                     §§push(this._data.showMultipleCurrencyResources);
                     if(_loc2_)
                     {
                        §§push(!§§pop());
                     }
                     §§pop().includeInLayout = §§pop().visible = §§pop();
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  var _loc1_:*;
                  this.multiCurrencyResources.visible = _loc1_ = this._data.showMultipleCurrencyResources;
                  §§pop().includeInLayout = _loc1_;
                  if(!(_loc3_ && _loc1_))
                  {
                     §§goto(addr200);
                  }
               }
               §§goto(addr232);
            }
            this.createToolTips();
            addr232:
            return;
         }
         §§push(this.simpleCurrencyResources);
         if(_loc2_ || _loc2_)
         {
            §§pop().labelDisplay.text = this._data.specialCurrencies[0].amountString;
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this.levelBar);
               if(!_loc3_)
               {
                  §§pop().progress = this._data.levelProgress;
                  if(_loc2_ || _loc3_)
                  {
                     §§push(this.levelBar);
                  }
               }
               §§pop().leveLabel.text = this._data.level.toString();
               if(!(_loc3_ && _loc1_))
               {
                  §§push(this.energyHappinessComponent);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop().happinessBar.progress = this._data.happiness;
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr153);
                     }
                     §§goto(addr170);
                  }
                  §§goto(addr155);
               }
               §§goto(addr162);
            }
            §§goto(addr180);
         }
         §§goto(addr200);
      }
      
      private function createToolTips() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.virtualCurrency);
            if(!(_loc1_ && _loc1_))
            {
               §§pop().toolTip = LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.vcBar");
               if(_loc2_ || Boolean(this))
               {
                  §§push(this.virtualCurrency);
                  if(_loc1_)
                  {
                  }
                  addr59:
                  §§push(§§pop().plusButton);
                  if(_loc2_)
                  {
                     §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.vcBarAdd"));
                     if(_loc2_)
                     {
                        §§pop().toolTip = §§pop();
                        if(!(_loc1_ && _loc2_))
                        {
                           addr76:
                           §§push(this.realCurrency);
                           if(_loc2_ || _loc1_)
                           {
                              §§pop().toolTip = LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.rcBar");
                              addr102:
                              if(!_loc1_)
                              {
                                 §§push(this.realCurrency);
                                 if(_loc2_)
                                 {
                                 }
                                 addr104:
                                 §§push(§§pop().plusButton);
                                 §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.rcBarAdd"));
                              }
                              §§goto(addr104);
                              §§push(this.realCurrency);
                           }
                           §§push(§§pop().plusButton);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr104);
                        }
                        addr174:
                        this.humanResources.toolTip = this._data.populationTooltip;
                        if(!_loc1_)
                        {
                           this.levelBar.toolTip = this._data.levelBarTooltip;
                           if(_loc2_)
                           {
                              addr190:
                              §§push(this.energyHappinessComponent);
                              if(!(_loc1_ && _loc1_))
                              {
                                 §§pop().energyBar.toolTip = this._data.energyBarTooltip;
                                 addr232:
                                 if(!(_loc1_ && _loc2_))
                                 {
                                    addr218:
                                    §§push(this.energyHappinessComponent);
                                 }
                                 this.setSpecialCurrencyTooltip();
                              }
                              §§pop().happinessBar.toolTip = this._data.happinessBarTooltip;
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§goto(addr232);
                              }
                           }
                        }
                     }
                     §§pop().toolTip = §§pop();
                     if(_loc2_)
                     {
                        addr119:
                        this.simpleCurrencyResources.toolTip = LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.ppBar");
                        if(_loc2_)
                        {
                           this.supportButton.toolTip = LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.help");
                           if(!_loc1_)
                           {
                              this.logoutButton.toolTip = LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.exit");
                              if(!(_loc1_ && _loc2_))
                              {
                                 addr151:
                                 this.forumButton.toolTip = LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.forum");
                                 if(_loc1_ && _loc1_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr174);
                        }
                        §§goto(addr232);
                     }
                     §§goto(addr218);
                  }
                  if(§§pop())
                  {
                     if(!_loc1_)
                     {
                        §§goto(addr102);
                     }
                     §§goto(addr174);
                  }
                  §§goto(addr119);
               }
               return;
            }
            §§push(§§pop().plusButton);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop())
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     §§goto(addr59);
                     §§push(this.virtualCurrency);
                  }
                  §§goto(addr151);
               }
               §§goto(addr76);
            }
            §§goto(addr59);
         }
         this.newsButton.toolTip = LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.opennewsscreen");
         if(_loc2_)
         {
            §§goto(addr174);
         }
         §§goto(addr190);
      }
      
      public function set data(param1:HUDVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || Boolean(this))
               {
                  this._data = param1;
                  if(_loc2_ || _loc3_)
                  {
                     this._dataIsDirty = true;
                     if(_loc3_ && Boolean(param1))
                     {
                     }
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      public function changeResourceSelectionTo(param1:String) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         for each(_loc2_ in this.multiCurrencyResources.dataProvider)
         {
            if(!_loc6_)
            {
               if(_loc2_.type != param1)
               {
                  continue;
               }
               if(_loc5_ || Boolean(param1))
               {
                  this.multiCurrencyResources.externelSelectedIndex = _loc2_;
                  if(_loc6_ && Boolean(this))
                  {
                     continue;
                  }
               }
            }
            this.setSpecialCurrencyTooltip();
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               return;
            }
         }
      }
      
      private function handleCCPlusClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            dispatchEvent(new Event("addCC"));
         }
      }
      
      private function handleLevelPreviewClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event("openLevelPreview"));
         }
      }
      
      private function handleDDPlusClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event("addDD"));
         }
      }
      
      private function handlePPPlusClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            dispatchEvent(new Event("addPP"));
         }
      }
      
      private function handleLogout() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            dispatchEvent(new Event("logout"));
         }
      }
      
      private function handleSupport() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            dispatchEvent(new Event("support"));
         }
      }
      
      private function handleForum() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event("forum"));
         }
      }
      
      private function setSpecialCurrencyTooltip() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.multiCurrencyResources);
            if(_loc2_)
            {
               if(§§pop().userselectedIndex != -1)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.multiCurrencyResources);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(SpecialCurrencyVo(this._data.specialCurrencyData.source[this.multiCurrencyResources.userselectedIndex]).tooltip);
                        if(_loc2_)
                        {
                           §§pop().toolTip = §§pop();
                           if(_loc1_)
                           {
                           }
                        }
                        addr89:
                        §§pop().toolTip = §§pop();
                     }
                  }
                  addr78:
                  §§push(this.multiCurrencyResources);
               }
               else if(this._data.specialCurrencyData.source.length)
               {
                  if(_loc2_)
                  {
                     §§goto(addr78);
                  }
               }
            }
            §§goto(addr89);
            §§push(SpecialCurrencyVo(this._data.specialCurrencyData.source[0]).tooltip);
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.humanResources.addEventListener(MouseEvent.ROLL_OVER,this.onListOver);
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr43);
         }
         this.multiCurrencyResources.addEventListener(MouseEvent.ROLL_OVER,this.onListOver);
         addr43:
      }
      
      private function onListOver(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:DropDownList = param1.currentTarget as DropDownList;
         if(_loc3_ || _loc3_)
         {
            _loc2_.addEventListener(MouseEvent.ROLL_OUT,this.onListOut);
            if(!_loc4_)
            {
               _loc2_.removeEventListener(MouseEvent.ROLL_OVER,this.onListOver);
               if(_loc4_)
               {
               }
            }
            _loc2_.openDropDown();
         }
      }
      
      private function onListOut(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:DropDownList = param1.currentTarget as DropDownList;
         if(_loc4_)
         {
            _loc2_.addEventListener(MouseEvent.ROLL_OVER,this.onListOver);
            if(!_loc3_)
            {
               _loc2_.removeEventListener(MouseEvent.ROLL_OUT,this.onListOut);
               if(_loc3_)
               {
               }
            }
            _loc2_.closeDropDown(true);
         }
      }
      
      private function newsButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            dispatchEvent(new Event("news"));
         }
      }
      
      public function get vcElement() : DisplayObject
      {
         return this.virtualCurrency;
      }
      
      public function get rcElement() : DisplayObject
      {
         return this.realCurrency;
      }
      
      public function get xpElement() : DisplayObject
      {
         return this.levelBar;
      }
      
      public function get residentElement() : DisplayObject
      {
         return this.humanResources;
      }
      
      public function get resourceElement() : DisplayObject
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._data.showMultipleCurrencyResources)
            {
               if(_loc2_)
               {
               }
            }
            return this.simpleCurrencyResources;
         }
         return this.multiCurrencyResources;
      }
      
      private function _HUDBar_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc2_)
               {
               }
               §§goto(addr104);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.gap = 4;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr121);
         }
         _loc1_.mouseEnabled = false;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._HUDBar_Group2_c(),this._HUDBar_Group3_c(),this._HUDBar_Group4_c(),this._HUDBar_Group5_i(),this._HUDBar_Group6_c(),this._HUDBar_Group7_c(),this._HUDBar_EnergyHappinessComponent1_i(),this._HUDBar_Group8_i(),this._HUDBar_Group10_i(),this._HUDBar_Group12_c(),this._HUDBar_Group14_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "mainGroup";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr121);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr104:
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  addr121:
                  this.mainGroup = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr137);
               }
               BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
               addr137:
               return _loc1_;
            }
         }
         §§goto(addr121);
      }
      
      private function _HUDBar_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 44;
            if(!_loc2_)
            {
               _loc1_.mouseEnabled = false;
               if(_loc2_ && _loc2_)
               {
               }
               addr73:
               _loc1_.document = this;
               §§goto(addr76);
            }
            _loc1_.mxmlContent = [this._HUDBar_CurrencyBar1_i(),this._HUDBar_SpriteVisualElement1_i()];
            if(_loc2_)
            {
            }
            addr76:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr73);
            }
         }
         §§goto(addr73);
      }
      
      private function _HUDBar_CurrencyBar1_i() : CurrencyBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CurrencyBar = new CurrencyBar();
         if(!_loc2_)
         {
            _loc1_.width = 134;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = -2;
               if(_loc3_)
               {
                  _loc1_.styleName = "virtualCurrency";
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("plusClick",this.__virtualCurrency_plusClick);
                     if(_loc3_)
                     {
                        _loc1_.id = "virtualCurrency";
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_ || _loc3_)
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr102);
                  }
                  §§goto(addr96);
               }
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr86:
            this.virtualCurrency = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               addr96:
               BindingManager.executeBindings(this,"virtualCurrency",this.virtualCurrency);
               §§goto(addr102);
            }
            addr102:
            return _loc1_;
         }
         §§goto(addr96);
      }
      
      public function __virtualCurrency_plusClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCCPlusClick();
         }
      }
      
      private function _HUDBar_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mouseChildren = false;
                  if(_loc2_)
                  {
                     _loc1_.mouseEnabled = false;
                     if(!_loc3_)
                     {
                        _loc1_.initialized(this,"virtualCurrencySparkleSprite");
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  this.virtualCurrencySparkleSprite = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
         }
         BindingManager.executeBindings(this,"virtualCurrencySparkleSprite",this.virtualCurrencySparkleSprite);
         addr85:
         return _loc1_;
      }
      
      private function _HUDBar_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 44;
            if(_loc3_ || Boolean(this))
            {
            }
            addr73:
            _loc1_.document = this;
            §§goto(addr76);
         }
         _loc1_.mouseEnabled = false;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._HUDBar_CurrencyBar2_i(),this._HUDBar_SpriteVisualElement2_i()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr76:
               return _loc1_;
            }
         }
         §§goto(addr73);
      }
      
      private function _HUDBar_CurrencyBar2_i() : CurrencyBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CurrencyBar = new CurrencyBar();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 110;
            if(!_loc3_)
            {
               _loc1_.top = -1;
               if(_loc2_)
               {
                  _loc1_.styleName = "realCurrency";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr90);
               }
               addr80:
               this.realCurrency = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
            §§goto(addr53);
         }
         _loc1_.addEventListener("plusClick",this.__realCurrency_plusClick);
         if(_loc2_)
         {
            addr53:
            _loc1_.id = "realCurrency";
            if(_loc2_)
            {
               addr58:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     §§goto(addr90);
                  }
               }
               §§goto(addr80);
            }
            addr90:
            BindingManager.executeBindings(this,"realCurrency",this.realCurrency);
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      public function __realCurrency_plusClick(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.handleDDPlusClick();
         }
      }
      
      private function _HUDBar_SpriteVisualElement2_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.mouseChildren = false;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr80);
               }
               addr62:
               _loc1_.initialized(this,"realCurrencySparkleSprite");
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr80);
               }
            }
            _loc1_.mouseEnabled = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr62);
            }
         }
         BindingManager.executeBindings(this,"realCurrencySparkleSprite",this.realCurrencySparkleSprite);
         addr80:
         this.realCurrencySparkleSprite = _loc1_;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _HUDBar_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 44;
            if(_loc2_)
            {
               _loc1_.mouseEnabled = false;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._HUDBar_CurrencyBar3_i(),this._HUDBar_DropDownListComponent1_i(),this._HUDBar_SpriteVisualElement3_i()];
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr74:
                  _loc1_.document = this;
               }
               §§goto(addr77);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr74);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _HUDBar_CurrencyBar3_i() : CurrencyBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CurrencyBar = new CurrencyBar();
         if(_loc3_)
         {
            _loc1_.width = 138;
            if(_loc3_)
            {
               _loc1_.top = -2;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr54);
            }
            _loc1_.styleName = "production";
            if(_loc3_)
            {
               _loc1_.addEventListener("plusClick",this.__simpleCurrencyResources_plusClick);
               if(_loc3_)
               {
                  §§goto(addr54);
               }
               §§goto(addr81);
            }
            addr64:
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr81);
            }
            §§goto(addr91);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr64);
            }
            §§goto(addr91);
         }
         addr81:
         this.simpleCurrencyResources = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr91:
            BindingManager.executeBindings(this,"simpleCurrencyResources",this.simpleCurrencyResources);
         }
         addr54:
         _loc1_.id = "simpleCurrencyResources";
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      public function __simpleCurrencyResources_plusClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handlePPPlusClick();
         }
      }
      
      private function _HUDBar_DropDownListComponent1_i() : DropDownListComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropDownListComponent = new DropDownListComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "dropDownResources";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.width = 138;
               if(_loc2_)
               {
               }
               _loc1_.labelField = "amountString";
               §§goto(addr49);
            }
         }
         _loc1_.top = -3;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr49);
         }
         addr49:
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._HUDBar_ClassFactory1_c();
            if(!_loc3_)
            {
               _loc1_.prompt = "";
               if(!_loc3_)
               {
                  _loc1_.addEventListener("change",this.__multiCurrencyResources_change);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "multiCurrencyResources";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                           addr116:
                           BindingManager.executeBindings(this,"multiCurrencyResources",this.multiCurrencyResources);
                        }
                     }
                  }
               }
               addr111:
               this.multiCurrencyResources = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr116);
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr111);
            }
         }
         return _loc1_;
      }
      
      private function _HUDBar_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = ListItemRenderer;
         }
         return _loc1_;
      }
      
      public function __multiCurrencyResources_change(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.setSpecialCurrencyTooltip();
         }
      }
      
      private function _HUDBar_SpriteVisualElement3_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr96);
            }
            _loc1_.mouseChildren = false;
            if(_loc3_)
            {
            }
            addr90:
            BindingManager.executeBindings(this,"resourcesSparkleSprite",this.resourcesSparkleSprite);
            §§goto(addr96);
         }
         _loc1_.mouseEnabled = false;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.initialized(this,"resourcesSparkleSprite");
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr96);
         }
         this.resourcesSparkleSprite = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr90);
         }
         addr96:
         return _loc1_;
      }
      
      private function _HUDBar_Group5_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 44;
            if(!_loc2_)
            {
               _loc1_.width = 260;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mouseEnabled = false;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.mxmlContent = [this._HUDBar_LevelBarComponent1_i(),this._HUDBar_SpriteVisualElement4_i()];
                     if(_loc3_)
                     {
                     }
                     addr71:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ && _loc3_)
                           {
                           }
                           addr103:
                           BindingManager.executeBindings(this,"levelGroup",this.levelGroup);
                        }
                        §§goto(addr109);
                     }
                  }
               }
               _loc1_.id = "levelGroup";
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr71);
               }
            }
         }
         this.levelGroup = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr103);
         }
         addr109:
         return _loc1_;
      }
      
      private function _HUDBar_LevelBarComponent1_i() : LevelBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LevelBarComponent = new LevelBarComponent();
         if(_loc2_)
         {
            _loc1_.width = 260;
            if(!_loc3_)
            {
               _loc1_.top = -7;
               if(_loc2_)
               {
                  _loc1_.left = 0;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr90);
            }
            _loc1_.addEventListener("click",this.__levelBar_click);
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "levelBar";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr90);
                  }
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr90);
         }
         this.levelBar = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr90);
         }
         addr90:
         BindingManager.executeBindings(this,"levelBar",this.levelBar);
         return _loc1_;
      }
      
      public function __levelBar_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleLevelPreviewClick();
         }
      }
      
      private function _HUDBar_SpriteVisualElement4_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr68:
               _loc1_.initialized(this,"levelSparkleSprite");
               if(_loc2_)
               {
                  addr74:
                  this.levelSparkleSprite = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"levelSparkleSprite",this.levelSparkleSprite);
            }
            return _loc1_;
         }
         _loc1_.mouseChildren = false;
         if(_loc2_)
         {
            _loc1_.mouseEnabled = false;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         §§goto(addr68);
      }
      
      private function _HUDBar_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr44);
            }
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _HUDBar_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.height = 44;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mouseEnabled = false;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._HUDBar_DropDownListComponent2_i(),this._HUDBar_SpriteVisualElement5_i()];
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _HUDBar_DropDownListComponent2_i() : DropDownListComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropDownListComponent = new DropDownListComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "dropDownResources";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 100;
               if(!_loc2_)
               {
                  _loc1_.top = -3;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr100);
               }
               _loc1_.labelField = "amountString";
               if(_loc3_)
               {
                  _loc1_.itemRenderer = this._HUDBar_ClassFactory2_c();
                  if(_loc3_)
                  {
                     _loc1_.prompt = "";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "humanResources";
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr100);
                     }
                  }
               }
               §§goto(addr100);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr100);
               }
               addr100:
               _loc1_.document = this;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr115);
            }
         }
         this.humanResources = _loc1_;
         if(_loc3_)
         {
            addr115:
            BindingManager.executeBindings(this,"humanResources",this.humanResources);
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      private function _HUDBar_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = ListItemRenderer;
         }
         return _loc1_;
      }
      
      private function _HUDBar_SpriteVisualElement5_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mouseChildren = false;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.mouseEnabled = false;
                     if(_loc3_)
                     {
                        _loc1_.initialized(this,"residentsSparkleSprite");
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr86);
            }
            this.residentsSparkleSprite = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr86);
         }
         BindingManager.executeBindings(this,"residentsSparkleSprite",this.residentsSparkleSprite);
         addr86:
         return _loc1_;
      }
      
      private function _HUDBar_EnergyHappinessComponent1_i() : EnergyHappinessComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:EnergyHappinessComponent = new EnergyHappinessComponent();
         if(_loc3_)
         {
            _loc1_.width = 106;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "energyHappinessComponent";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr64);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         BindingManager.executeBindings(this,"energyHappinessComponent",this.energyHappinessComponent);
         addr64:
         this.energyHappinessComponent = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _HUDBar_Group8_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 30;
            if(_loc2_ || _loc2_)
            {
               _loc1_.left = 2;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.height = 44;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.mxmlContent = [this._HUDBar_Group9_c()];
                     if(_loc2_)
                     {
                     }
                     addr85:
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr100);
                  }
                  §§goto(addr95);
               }
            }
         }
         _loc1_.id = "newsGroup";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr85);
            }
            addr95:
            this.newsGroup = _loc1_;
            if(_loc2_)
            {
               §§goto(addr100);
            }
            addr100:
            BindingManager.executeBindings(this,"newsGroup",this.newsGroup);
            return _loc1_;
         }
         §§goto(addr85);
      }
      
      private function _HUDBar_Group9_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._HUDBar_BriskImageDynaLib1_c(),this._HUDBar_DynamicImageButton1_i()];
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
               }
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr73);
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _HUDBar_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.dynaBmpSourceName = "ui_main_ressourcebase_round";
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr54);
            }
            addr54:
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr69:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _HUDBar_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.verticalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 1;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr74:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr107);
               }
            }
            _loc1_.styleName = "newsButton";
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.__newsButton_click);
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "newsButton";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr74);
                  }
               }
            }
            §§goto(addr107);
         }
         this.newsButton = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            BindingManager.executeBindings(this,"newsButton",this.newsButton);
         }
         addr107:
         return _loc1_;
      }
      
      public function __newsButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.newsButton_clickHandler(param1);
         }
      }
      
      private function _HUDBar_Group10_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 40;
            if(_loc2_ || _loc3_)
            {
               _loc1_.left = 2;
               if(_loc2_)
               {
                  _loc1_.height = 44;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.visible = false;
                     if(_loc2_)
                     {
                        _loc1_.includeInLayout = false;
                        if(!_loc3_)
                        {
                           _loc1_.mxmlContent = [this._HUDBar_Group11_c()];
                           if(!(_loc3_ && _loc3_))
                           {
                              _loc1_.id = "forumGroup";
                              if(_loc3_)
                              {
                              }
                              addr90:
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        §§goto(addr111);
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr90);
               }
               §§goto(addr111);
            }
         }
         this.forumGroup = _loc1_;
         if(_loc2_ || _loc2_)
         {
            BindingManager.executeBindings(this,"forumGroup",this.forumGroup);
         }
         addr111:
         return _loc1_;
      }
      
      private function _HUDBar_Group11_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
            }
            §§goto(addr65);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._HUDBar_BriskImageDynaLib2_c(),this._HUDBar_DynamicImageButton2_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         addr65:
         return _loc1_;
      }
      
      private function _HUDBar_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "ui_main_ressourcebase_round";
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     addr68:
                     _loc1_.document = this;
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr68);
               }
            }
         }
         return _loc1_;
      }
      
      private function _HUDBar_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalCenter = -1;
               if(_loc3_)
               {
                  _loc1_.styleName = "forumButton";
                  if(!_loc2_)
                  {
                     _loc1_.addEventListener("click",this.__forumButton_click);
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.id = "forumButton";
                        if(_loc2_)
                        {
                        }
                        addr69:
                        _loc1_.document = this;
                        if(!(_loc2_ && Boolean(this)))
                        {
                           addr86:
                           this.forumButton = _loc1_;
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr69);
                        }
                     }
                     §§goto(addr86);
                  }
               }
            }
            BindingManager.executeBindings(this,"forumButton",this.forumButton);
         }
         return _loc1_;
      }
      
      public function __forumButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleForum();
         }
      }
      
      private function _HUDBar_Group12_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 30;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 44;
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr74);
         }
         _loc1_.mxmlContent = [this._HUDBar_Group13_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _HUDBar_Group13_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._HUDBar_BriskImageDynaLib3_c(),this._HUDBar_DynamicImageButton3_i()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr60);
            }
         }
         _loc1_.document = this;
         addr60:
         return _loc1_;
      }
      
      private function _HUDBar_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_ressourcebase_round";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!(_loc2_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _HUDBar_DynamicImageButton3_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr96);
            }
            _loc1_.styleName = "supportButton";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.addEventListener("click",this.__supportButton_click);
               if(_loc2_)
               {
               }
               addr86:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr96);
               }
               §§goto(addr101);
            }
            _loc1_.id = "supportButton";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr86);
            }
            §§goto(addr101);
         }
         addr96:
         this.supportButton = _loc1_;
         if(!_loc2_)
         {
            addr101:
            BindingManager.executeBindings(this,"supportButton",this.supportButton);
         }
         return _loc1_;
      }
      
      public function __supportButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleSupport();
         }
      }
      
      private function _HUDBar_Group14_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 35;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr71);
         }
         _loc1_.height = 44;
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._HUDBar_DynamicImageButton4_i()];
            if(_loc3_)
            {
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr71);
            }
         }
         addr71:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _HUDBar_DynamicImageButton4_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.top = -2;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.left = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "logoutButton";
                  if(_loc2_)
                  {
                  }
               }
               addr74:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr112);
                  }
               }
               §§goto(addr96);
            }
            _loc1_.addEventListener("click",this.__logoutButton_click);
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr96:
            this.logoutButton = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr106:
               BindingManager.executeBindings(this,"logoutButton",this.logoutButton);
            }
            addr112:
            return _loc1_;
         }
         _loc1_.id = "logoutButton";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr74);
         }
         §§goto(addr106);
      }
      
      public function __logoutButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleLogout();
         }
      }
      
      public function ___HUDBar_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get energyHappinessComponent() : EnergyHappinessComponent
      {
         return this._717028414energyHappinessComponent;
      }
      
      public function set energyHappinessComponent(param1:EnergyHappinessComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._717028414energyHappinessComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._717028414energyHappinessComponent = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyHappinessComponent",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get forumButton() : DynamicImageButton
      {
         return this._1129806925forumButton;
      }
      
      public function set forumButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1129806925forumButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1129806925forumButton = param1;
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
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"forumButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get forumGroup() : Group
      {
         return this._863205922forumGroup;
      }
      
      public function set forumGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._863205922forumGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._863205922forumGroup = param1;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"forumGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get humanResources() : DropDownListComponent
      {
         return this._1846837112humanResources;
      }
      
      public function set humanResources(param1:DropDownListComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1846837112humanResources;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1846837112humanResources = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"humanResources",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelBar() : LevelBarComponent
      {
         return this._2131654161levelBar;
      }
      
      public function set levelBar(param1:LevelBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2131654161levelBar;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2131654161levelBar = param1;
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
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelBar",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelGroup() : Group
      {
         return this._184876379levelGroup;
      }
      
      public function set levelGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._184876379levelGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._184876379levelGroup = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get levelSparkleSprite() : SpriteVisualElement
      {
         return this._1695650217levelSparkleSprite;
      }
      
      public function set levelSparkleSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1695650217levelSparkleSprite;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1695650217levelSparkleSprite = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelSparkleSprite",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get logoutButton() : DynamicImageButton
      {
         return this._1255627100logoutButton;
      }
      
      public function set logoutButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1255627100logoutButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1255627100logoutButton = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"logoutButton",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : HGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._273241018mainGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get multiCurrencyResources() : DropDownListComponent
      {
         return this._751905573multiCurrencyResources;
      }
      
      public function set multiCurrencyResources(param1:DropDownListComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._751905573multiCurrencyResources;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._751905573multiCurrencyResources = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"multiCurrencyResources",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get newsButton() : DynamicImageButton
      {
         return this._85068827newsButton;
      }
      
      public function set newsButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._85068827newsButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._85068827newsButton = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newsButton",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get newsGroup() : Group
      {
         return this._278873964newsGroup;
      }
      
      public function set newsGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._278873964newsGroup;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._278873964newsGroup = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newsGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get realCurrency() : CurrencyBar
      {
         return this._1848586191realCurrency;
      }
      
      public function set realCurrency(param1:CurrencyBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1848586191realCurrency;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1848586191realCurrency = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"realCurrency",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get realCurrencySparkleSprite() : SpriteVisualElement
      {
         return this._729060372realCurrencySparkleSprite;
      }
      
      public function set realCurrencySparkleSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._729060372realCurrencySparkleSprite;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._729060372realCurrencySparkleSprite = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"realCurrencySparkleSprite",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentsSparkleSprite() : SpriteVisualElement
      {
         return this._590841624residentsSparkleSprite;
      }
      
      public function set residentsSparkleSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._590841624residentsSparkleSprite;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentsSparkleSprite",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._590841624residentsSparkleSprite = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr53);
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get resourcesSparkleSprite() : SpriteVisualElement
      {
         return this._644241750resourcesSparkleSprite;
      }
      
      public function set resourcesSparkleSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._644241750resourcesSparkleSprite;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._644241750resourcesSparkleSprite = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"resourcesSparkleSprite",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get simpleCurrencyResources() : CurrencyBar
      {
         return this._947594878simpleCurrencyResources;
      }
      
      public function set simpleCurrencyResources(param1:CurrencyBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._947594878simpleCurrencyResources;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._947594878simpleCurrencyResources = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"simpleCurrencyResources",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get supportButton() : DynamicImageButton
      {
         return this._1463272479supportButton;
      }
      
      public function set supportButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1463272479supportButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1463272479supportButton = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"supportButton",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get virtualCurrency() : CurrencyBar
      {
         return this._290535484virtualCurrency;
      }
      
      public function set virtualCurrency(param1:CurrencyBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._290535484virtualCurrency;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr37:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr43:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"virtualCurrency",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._290535484virtualCurrency = param1;
         if(!_loc3_)
         {
            §§goto(addr37);
         }
         §§goto(addr43);
      }
      
      [Bindable(event="propertyChange")]
      public function get virtualCurrencySparkleSprite() : SpriteVisualElement
      {
         return this._228246369virtualCurrencySparkleSprite;
      }
      
      public function set virtualCurrencySparkleSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._228246369virtualCurrencySparkleSprite;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr36:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"virtualCurrencySparkleSprite",_loc2_,param1));
                  }
               }
            }
            §§goto(addr50);
         }
         this._228246369virtualCurrencySparkleSprite = param1;
         if(_loc3_)
         {
            §§goto(addr36);
         }
         addr50:
      }
   }
}

