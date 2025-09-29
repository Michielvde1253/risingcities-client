package net.bigpoint.cityrama.view.mysteryBuilding.components
{
   import com.greensock.TweenMax;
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
   import mx.core.UIComponent;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedMysteryBuildingVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.mysteryBuilding.skins.MysteryOutcomeSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.SlimProgressBarTimer;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ImprovedMysteryBuildingTab extends Group implements IBindingClient
   {
      public static const BUY_PERMISSION:String = "BUY_PERMISSION";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         BUY_PERMISSION = "BUY_PERMISSION";
         if(_loc2_)
         {
         }
         §§goto(addr43);
      }
      
      public static const GET_RC:String = "GET_RC";
      
      if(!(_loc1_ && _loc2_))
      {
         §§goto(addr43);
      }
      addr43:
      
      public static const BUILD_NOW:String = "BUILD_NOW";
      
      private var _1768148800buildButton:MultistateButton;
      
      private var _813710843contentLabel:LocaLabel;
      
      private var _973878475eventTimer:SlimProgressBarTimer;
      
      private var _1105049158headerTextLabel:LocaLabel;
      
      private var _918837699luckLabel:LocaLabel;
      
      private var _1062744848outcomeList:List;
      
      private var _1639640475permissionLabel:LocaLabel;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var _1818074518seasonGfx:BriskImageDynaLib;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:FeaturedMysteryBuildingVo;
      
      private var _isDirty:Boolean;
      
      private var _disposing:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovedMysteryBuildingTab()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§push(null);
            if(!_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc4_ && _loc2_))
               {
                  addr106:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[1] = this._ImprovedMysteryBuildingTab_bindingsSetup();
                  if(!_loc4_)
                  {
                     addr112:
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_ && _loc3_)
                           {
                           }
                        }
                        addr245:
                        this.percentHeight = 100;
                        if(_loc3_ || _loc3_)
                        {
                           addr255:
                           this.top = -18;
                           if(_loc3_)
                           {
                           }
                           addr296:
                           loop0:
                           while(true)
                           {
                              §§push(§§newactivation());
                              loop1:
                              while(true)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 loop2:
                                 while(true)
                                 {
                                    §§push(§§newactivation());
                                    while(true)
                                    {
                                       if(§§pop() < §§pop().§§slot[1].length)
                                       {
                                          Binding(bindings[i]).execute();
                                          if(_loc4_ && _loc3_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(_loc4_)
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
                                          if(!_loc4_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc4_ && _loc1_)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(_loc4_)
                                          {
                                             continue;
                                          }
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc3_)
                                          {
                                             break;
                                          }
                                       }
                                       return;
                                    }
                                    continue loop0;
                                 }
                              }
                           }
                        }
                     }
                     addr173:
                     §§pop().§§slot[5]["init"](null);
                     if(_loc3_)
                     {
                        addr185:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return ImprovedMysteryBuildingTab[param1];
                        },bindings,watchers);
                        if(_loc3_ || _loc1_)
                        {
                           addr201:
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(_loc3_ || _loc2_)
                           {
                              addr223:
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc3_)
                              {
                                 addr240:
                                 this.percentWidth = 100;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           addr273:
                           this.addEventListener("creationComplete",this.___ImprovedMysteryBuildingTab_Group1_creationComplete);
                           if(_loc4_ && _loc3_)
                           {
                           }
                           §§goto(addr296);
                        }
                        this.addEventListener("removedFromStage",this.___ImprovedMysteryBuildingTab_Group1_removedFromStage);
                        if(!_loc4_)
                        {
                           addr293:
                           i = 0;
                           addr292:
                        }
                        §§goto(addr296);
                     }
                     §§goto(addr245);
                  }
                  addr260:
                  this.mxmlContent = [this._ImprovedMysteryBuildingTab_Group2_c(),this._ImprovedMysteryBuildingTab_Group3_c(),this._ImprovedMysteryBuildingTab_VGroup1_c(),this._ImprovedMysteryBuildingTab_VGroup2_c()];
                  if(!_loc4_)
                  {
                     §§goto(addr273);
                  }
                  §§goto(addr292);
               }
               addr143:
               §§push(§§newactivation());
               if(!(_loc4_ && Boolean(this)))
               {
                  addr151:
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_mysteryBuilding_components_ImprovedMysteryBuildingTabWatcherSetupUtil");
                  if(!(_loc4_ && _loc3_))
                  {
                     addr163:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§goto(addr173);
                     }
                  }
                  §§goto(addr260);
               }
               §§goto(addr293);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && _loc2_))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && Boolean(this)))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc1_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ || _loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                           super();
                           if(!_loc4_)
                           {
                              mx_internal::_document = this;
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§goto(addr106);
                                 }
                                 §§goto(addr151);
                              }
                              §§goto(addr112);
                           }
                           §§goto(addr255);
                        }
                     }
                     §§goto(addr223);
                  }
                  §§goto(addr201);
               }
               §§goto(addr106);
            }
            §§goto(addr143);
         }
         §§pop().§§slot[3] = this;
         if(!_loc4_)
         {
            if(_watcherSetupUtil == null)
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr143);
               }
               §§goto(addr240);
            }
            §§goto(addr185);
         }
         §§goto(addr163);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            ImprovedMysteryBuildingTab._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr48);
            }
            this.__moduleFactoryInitialized = true;
            addr48:
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.headerTextLabel.text = LocaUtils.getString("rcl.booklayer.mysteryBuilding","rcl.booklayer.mysteryBuilding.title.capital");
            if(!(_loc3_ && Boolean(param1)))
            {
               this.buildButton.toolTip = LocaUtils.getString("rcl.tooltips.mysteryBuilding","rcl.tooltips.mysteryBuilding.button.place");
               if(!(_loc3_ && Boolean(this)))
               {
                  this.contentLabel.text = LocaUtils.getString("rcl.booklayer.mysteryBuilding","rcl.booklayer.mysteryBuilding.text");
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr93);
            }
            §§goto(addr85);
         }
         this.luckLabel.text = LocaUtils.getString("rcl.booklayer.mysteryBuilding","rcl.booklayer.mysteryBuilding.preButton.text");
         if(!(_loc3_ && Boolean(this)))
         {
            addr85:
            UIComponent(this.purchaseButton.labelDisplay).setStyle("fontSize",13);
            §§goto(addr93);
         }
         addr93:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               if(this._isDirty)
               {
                  if(!_loc1_)
                  {
                     this._isDirty = false;
                     if(!_loc1_)
                     {
                        this.seasonGfx.briskDynaVo = this._data.seasonGfx;
                        if(!(_loc1_ && _loc1_))
                        {
                           this.permissionLabel.text = this._data.permissionAmount.toString();
                           if(_loc1_ && _loc1_)
                           {
                           }
                        }
                        §§push(this.purchaseButton);
                        if(!_loc1_)
                        {
                           §§push(LocaUtils.getThousendSeperatedNumber(this._data.permissionPrice));
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§pop().label = §§pop();
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 addr168:
                                 §§push(this.purchaseButton);
                                 if(!(_loc1_ && Boolean(this)))
                                 {
                                    §§push(this._data);
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       §§push(§§pop().permissionPrice);
                                       if(!_loc1_)
                                       {
                                          §§pop().priceToConfirm = §§pop();
                                          if(_loc1_ && Boolean(this))
                                          {
                                          }
                                       }
                                       addr144:
                                       §§pop().showPlus = §§pop() > this._data.rcStock;
                                       if(_loc2_)
                                       {
                                          this.outcomeList.dataProvider = this._data.possibleResult;
                                          if(_loc2_ || _loc1_)
                                          {
                                          }
                                       }
                                    }
                                    addr143:
                                    §§goto(addr144);
                                    §§push(§§pop().permissionPrice);
                                 }
                                 if(§§pop().showPlus)
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                    addr217:
                                    this.setTimer();
                                    addr202:
                                 }
                                 else
                                 {
                                    §§push(this.purchaseButton);
                                 }
                                 addr205:
                                 §§push(LocaUtils.getString("rcl.tooltips.mysteryBuilding","rcl.tooltips.mysteryBuilding.button.buy"));
                              }
                              this.buildButton.enabled = this._data.permissionAmount > 0;
                              if(_loc2_)
                              {
                              }
                           }
                           addr209:
                           §§pop().toolTip = §§pop();
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§goto(addr217);
                           }
                        }
                        addr141:
                        §§goto(addr143);
                        §§push(this._data);
                     }
                     §§push(this.purchaseButton);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        addr181:
                        §§push(LocaUtils.getString("rcl.tooltips.mysteryBuilding","rcl.tooltips.mysteryBuilding.button.noCash"));
                        if(!(_loc1_ && _loc1_))
                        {
                           §§pop().toolTip = §§pop();
                           if(_loc2_)
                           {
                              §§goto(addr202);
                           }
                           §§goto(addr217);
                        }
                     }
                     else
                     {
                        §§goto(addr205);
                     }
                     §§goto(addr209);
                  }
               }
               return;
            }
            §§push(this.purchaseButton);
            if(_loc2_ || _loc1_)
            {
               §§goto(addr141);
            }
            §§goto(addr205);
         }
         §§push(this.purchaseButton);
         if(_loc2_)
         {
            §§goto(addr168);
         }
         §§goto(addr181);
      }
      
      private function handleBuildNow(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(new Event(BUILD_NOW));
         }
      }
      
      private function handleBuyButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(this.purchaseButton.showPlus)
            {
               if(_loc2_)
               {
               }
               addr45:
            }
            else
            {
               dispatchEvent(new Event(BUY_PERMISSION));
            }
            §§goto(addr51);
         }
         dispatchEvent(new Event(GET_RC));
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr45);
         }
         addr51:
      }
      
      private function handleRemoved(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            TweenMax.killDelayedCallsTo(this.setTimer);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr41);
         }
         this._disposing = true;
         addr41:
      }
      
      private function setTimer() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._disposing)
            {
               if(!_loc2_)
               {
                  return;
               }
               addr105:
               TweenMax.delayedCall(60,this.setTimer);
            }
            else if(this._data.availabilityTimer)
            {
               if(_loc1_ || _loc1_)
               {
               }
               addr56:
               §§push(this.eventTimer);
               §§push(LocaUtils);
               §§push("rcl.tooltips.mysteryBuilding");
               §§push("rcl.tooltips.mysteryBuilding.timeline");
               §§push(LocaUtils);
               §§push(this._data.availabilityTimer.targetTime);
               if(_loc1_ || Boolean(this))
               {
                  §§push(§§pop() - this._data.availabilityTimer.currentTime);
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(§§pop() / 1000);
                  }
               }
               §§pop().toolTip = §§pop().getString(§§pop(),§§pop(),[§§pop().getDurationHM(§§pop())]);
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr105);
               }
            }
            return;
         }
         §§push(this.eventTimer);
         if(!_loc2_)
         {
            §§pop().data = this._data.availabilityTimer;
            if(_loc1_)
            {
               §§goto(addr56);
            }
            §§goto(addr105);
         }
         §§goto(addr56);
      }
      
      public function set data(param1:FeaturedMysteryBuildingVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(RandomUtilities.isUnEqual(this._data,param1))
            {
               if(!_loc2_)
               {
                  this._isDirty = true;
                  if(_loc3_)
                  {
                  }
               }
               this._data = param1;
               if(_loc2_)
               {
               }
            }
            §§goto(addr48);
         }
         invalidateProperties();
         addr48:
      }
      
      private function _ImprovedMysteryBuildingTab_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.bottom = -5;
            if(_loc3_)
            {
               _loc1_.left = -5;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_BriskImageDynaLib1_c()];
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr66:
               _loc1_.document = this;
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr66);
            }
         }
         addr69:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_architect_featured";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mystery_bg";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 746;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr74:
                  _loc1_.document = this;
               }
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr74);
                  }
               }
            }
            §§goto(addr77);
         }
         _loc1_.height = 318;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr69);
         }
         addr77:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.bottom = 5;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr74);
         }
         _loc1_.left = 5;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_BriskImageDynaLib2_i()];
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr74:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_architect_featured";
            if(_loc3_)
            {
               _loc1_.id = "seasonGfx";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr69:
                  this.seasonGfx = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     BindingManager.executeBindings(this,"seasonGfx",this.seasonGfx);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr69);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr79);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.gap = 3;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr79);
                  }
               }
            }
            addr79:
            _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_Group4_c()];
            if(!_loc2_)
            {
               addr86:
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
         §§goto(addr86);
      }
      
      private function _ImprovedMysteryBuildingTab_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_HGroup1_c(),this._ImprovedMysteryBuildingTab_Group5_c(),this._ImprovedMysteryBuildingTab_HGroup2_c(),this._ImprovedMysteryBuildingTab_HGroup3_c()];
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr66);
            }
         }
         addr66:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.height = 30;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr89);
                  }
               }
               §§goto(addr86);
            }
            §§goto(addr81);
         }
         _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_BlueBarComponent1_c()];
         if(_loc3_ || _loc2_)
         {
            addr81:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr86:
                  _loc1_.document = this;
                  §§goto(addr89);
               }
            }
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.width = 574;
               if(_loc2_)
               {
               }
               addr47:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr47);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 574;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_BriskImageDynaLib3_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         addr68:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.height = 48;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 43;
               if(_loc2_ && _loc2_)
               {
               }
               _loc1_.dynaBmpSourceName = "mystery_icon";
               addr67:
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr97);
            }
            _loc1_.left = 50;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaLibName = "gui_popups_architect_featured";
               if(_loc2_)
               {
               }
               addr97:
               return _loc1_;
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         §§goto(addr67);
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               addr46:
               _loc1_.height = 30;
               if(!_loc3_)
               {
                  _loc1_.paddingTop = 2;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_LocaLabel1_i()];
               if(!_loc3_)
               {
                  addr70:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr83);
               }
               _loc1_.document = this;
               §§goto(addr83);
            }
            §§goto(addr70);
         }
         addr83:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "StatusBarStyle";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.maxWidth = 356;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.id = "headerTextLabel";
         if(!_loc2_)
         {
            addr67:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr79:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr100);
               }
               §§goto(addr94);
            }
            this.headerTextLabel = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               addr94:
               BindingManager.executeBindings(this,"headerTextLabel",this.headerTextLabel);
               §§goto(addr100);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 17;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                        _loc1_.top = 32;
                        if(_loc3_)
                        {
                           _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_BriskImageDynaLib4_c(),this._ImprovedMysteryBuildingTab_SlimProgressBarTimer1_i()];
                           if(!_loc2_)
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
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.dynaBmpSourceName = "layer_clock_mini_icon";
         if(!_loc3_)
         {
            _loc1_.width = 18;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 17;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr68);
         }
         addr68:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr73:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_SlimProgressBarTimer1_i() : SlimProgressBarTimer
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarTimer = new SlimProgressBarTimer();
         if(_loc3_)
         {
            _loc1_.progressBarTint = 10739019;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.revertProgress = true;
               if(!_loc2_)
               {
                  _loc1_.width = 330;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "eventTimer";
                     if(_loc2_ && _loc3_)
                     {
                     }
                     addr79:
                     _loc1_.document = this;
                     if(!(_loc2_ && _loc2_))
                     {
                        addr89:
                        this.eventTimer = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr100);
               }
            }
            BindingManager.executeBindings(this,"eventTimer",this.eventTimer);
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr79);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _ImprovedMysteryBuildingTab_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.bottom = 26;
            if(_loc2_)
            {
               _loc1_.height = 274;
               if(_loc2_ || _loc2_)
               {
               }
               addr108:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr113:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr116);
            }
            addr71:
            _loc1_.horizontalAlign = "right";
            if(_loc2_)
            {
               §§goto(addr76);
            }
            §§goto(addr108);
         }
         _loc1_.right = 10;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.maxHeight = 274;
            if(_loc2_)
            {
               _loc1_.minHeight = 274;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr71);
               }
               addr76:
               _loc1_.width = 446;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_HGroup4_c(),this._ImprovedMysteryBuildingTab_Group6_c(),this._ImprovedMysteryBuildingTab_Group7_c(),this._ImprovedMysteryBuildingTab_HGroup5_c(),this._ImprovedMysteryBuildingTab_HGroup6_c()];
                  addr81:
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr113);
               }
               addr116:
               return _loc1_;
            }
            §§goto(addr108);
         }
         §§goto(addr81);
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.verticalAlign = "bottom";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(this))
               {
               }
               addr73:
               _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_LocaLabel2_i()];
               if(_loc2_)
               {
                  addr80:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr93);
               }
            }
            §§goto(addr90);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr73);
            }
            §§goto(addr80);
         }
         addr90:
         _loc1_.document = this;
         addr93:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "darkBlueElevenCenter";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc3_)
               {
               }
            }
            §§goto(addr47);
         }
         _loc1_.percentWidth = 70;
         if(_loc3_ || _loc2_)
         {
            addr47:
            _loc1_.id = "contentLabel";
            if(!(_loc2_ && Boolean(this)))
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
               addr74:
               this.contentLabel = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
            BindingManager.executeBindings(this,"contentLabel",this.contentLabel);
            addr85:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _ImprovedMysteryBuildingTab_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_List1_i(),this._ImprovedMysteryBuildingTab_UiInfolayerAlignmentLine1_i()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr46);
               }
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || _loc3_)
         {
            _loc1_.itemRenderer = this._ImprovedMysteryBuildingTab_ClassFactory1_c();
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && _loc2_)
               {
               }
               addr86:
               this.outcomeList = _loc1_;
               if(!_loc2_)
               {
                  addr91:
                  BindingManager.executeBindings(this,"outcomeList",this.outcomeList);
               }
            }
            §§goto(addr97);
         }
         _loc1_.setStyle("skinClass",MysteryOutcomeSkin);
         if(!_loc2_)
         {
            _loc1_.id = "outcomeList";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr86);
            }
            addr97:
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr86);
         }
         §§goto(addr91);
      }
      
      private function _ImprovedMysteryBuildingTab_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.generator = MysteryOutcomeRenderer;
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(!_loc2_)
            {
               _loc1_.top = 20;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr84:
                  this.uiInfolayerAlignmentLine = _loc1_;
                  if(_loc3_)
                  {
                     addr89:
                     BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
                  }
                  §§goto(addr95);
               }
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr79);
                  }
                  §§goto(addr89);
               }
               §§goto(addr84);
            }
            _loc1_.lineId = 0;
            if(_loc3_)
            {
            }
            addr79:
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            addr95:
            return _loc1_;
         }
         _loc1_.id = "uiInfolayerAlignmentLine";
         if(_loc3_)
         {
            §§goto(addr62);
         }
         §§goto(addr89);
      }
      
      private function _ImprovedMysteryBuildingTab_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.height = 1;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr71);
               }
            }
         }
         _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_LocaLabel3_i()];
         if(_loc3_ || Boolean(this))
         {
            addr71:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr81:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr81);
      }
      
      private function _ImprovedMysteryBuildingTab_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.styleName = "darkBlueThirteenCenter";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 85;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "luckLabel";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr89:
                     this.luckLabel = _loc1_;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr72:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr89);
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr72);
                  }
               }
               §§goto(addr89);
            }
            BindingManager.executeBindings(this,"luckLabel",this.luckLabel);
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_HGroup7_c(),this._ImprovedMysteryBuildingTab_HGroup8_c()];
                  if(!(_loc2_ && Boolean(_loc1_)))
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.gap = 0;
                  if(_loc3_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
                  §§goto(addr81);
               }
            }
            _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_Group8_c(),this._ImprovedMysteryBuildingTab_MultistateButton1_i()];
            if(_loc2_ && _loc2_)
            {
            }
            addr81:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr78);
            }
         }
         §§goto(addr78);
      }
      
      private function _ImprovedMysteryBuildingTab_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 76;
            if(_loc3_)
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
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.useConfirmation = true;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 185;
               if(!_loc3_)
               {
                  _loc1_.libNameRight = "gui_resources_icons";
                  if(!_loc3_)
                  {
                     _loc1_.imageNameRight = "dd_button_icon";
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr111);
                  }
                  §§goto(addr78);
               }
               addr68:
               _loc1_.id = "purchaseButton";
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr78);
               }
            }
            _loc1_.addEventListener("click",this.__purchaseButton_click);
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr78:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr111);
            }
            this.purchaseButton = _loc1_;
            if(_loc2_)
            {
               addr105:
               BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
            }
            addr111:
            return _loc1_;
         }
         §§goto(addr105);
      }
      
      public function __purchaseButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.handleBuyButtonClick(param1);
         }
      }
      
      private function _ImprovedMysteryBuildingTab_HGroup8_c() : HGroup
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
               if(_loc3_ || _loc2_)
               {
               }
               addr77:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr87);
         }
         _loc1_.gap = 3;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._ImprovedMysteryBuildingTab_LocaLabel4_i(),this._ImprovedMysteryBuildingTab_BriskImageDynaLib5_c(),this._ImprovedMysteryBuildingTab_MultistateButton2_i(),this._ImprovedMysteryBuildingTab_Group9_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr77);
            }
            addr87:
            _loc1_.document = this;
            addr90:
            return _loc1_;
         }
         §§goto(addr77);
      }
      
      private function _ImprovedMysteryBuildingTab_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_)
            {
               _loc1_.styleName = "blueFifteenRight";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr52);
            }
            _loc1_.width = 35;
            if(_loc3_ || Boolean(this))
            {
               addr52:
               _loc1_.id = "permissionLabel";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr69:
                        _loc1_.document = this;
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr90);
                  }
               }
               this.permissionLabel = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr69);
         }
         BindingManager.executeBindings(this,"permissionLabel",this.permissionLabel);
         addr90:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_architect_featured";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "permission_icon";
               if(!_loc3_)
               {
                  _loc1_.width = 22;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.height = 22;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     §§goto(addr86);
                  }
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _ImprovedMysteryBuildingTab_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 40;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.enabled = false;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.imageNameLeft = "button_icon_build";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.libNameLeft = "gui_popups_paperPopup";
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.addEventListener("click",this.__buildButton_click);
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr126);
                  }
                  addr110:
                  this.buildButton = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr126);
               }
            }
            _loc1_.id = "buildButton";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr126);
                  }
               }
               §§goto(addr110);
            }
         }
         BindingManager.executeBindings(this,"buildButton",this.buildButton);
         addr126:
         return _loc1_;
      }
      
      public function __buildButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.handleBuildNow(param1);
         }
      }
      
      private function _ImprovedMysteryBuildingTab_Group9_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 5;
            if(!_loc3_)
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
         return _loc1_;
      }
      
      public function ___ImprovedMysteryBuildingTab_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      public function ___ImprovedMysteryBuildingTab_Group1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleRemoved(param1);
         }
      }
      
      private function _ImprovedMysteryBuildingTab_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc1_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc2_)
                  {
                     §§pop()[0] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                     },null,"uiInfolayerAlignmentLine.alignment");
                  }
                  §§goto(addr66);
               }
            }
            §§push(§§newactivation());
         }
         addr66:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get buildButton() : MultistateButton
      {
         return this._1768148800buildButton;
      }
      
      public function set buildButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1768148800buildButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1768148800buildButton = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildButton",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentLabel() : LocaLabel
      {
         return this._813710843contentLabel;
      }
      
      public function set contentLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._813710843contentLabel;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._813710843contentLabel = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentLabel",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventTimer() : SlimProgressBarTimer
      {
         return this._973878475eventTimer;
      }
      
      public function set eventTimer(param1:SlimProgressBarTimer) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._973878475eventTimer;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._973878475eventTimer = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventTimer",_loc2_,param1));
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
      public function get headerTextLabel() : LocaLabel
      {
         return this._1105049158headerTextLabel;
      }
      
      public function set headerTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1105049158headerTextLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1105049158headerTextLabel = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerTextLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get luckLabel() : LocaLabel
      {
         return this._918837699luckLabel;
      }
      
      public function set luckLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._918837699luckLabel;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._918837699luckLabel = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"luckLabel",_loc2_,param1));
               }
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
      public function get outcomeList() : List
      {
         return this._1062744848outcomeList;
      }
      
      public function set outcomeList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1062744848outcomeList;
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
                  if(_loc4_ || Boolean(param1))
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outcomeList",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1062744848outcomeList = param1;
         if(_loc4_)
         {
            §§goto(addr44);
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get permissionLabel() : LocaLabel
      {
         return this._1639640475permissionLabel;
      }
      
      public function set permissionLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1639640475permissionLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"permissionLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1639640475permissionLabel = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get purchaseButton() : MultistateButton
      {
         return this._1082037139purchaseButton;
      }
      
      public function set purchaseButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1082037139purchaseButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1082037139purchaseButton = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get seasonGfx() : BriskImageDynaLib
      {
         return this._1818074518seasonGfx;
      }
      
      public function set seasonGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1818074518seasonGfx;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1818074518seasonGfx = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"seasonGfx",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
               }
            }
         }
      }
   }
}

