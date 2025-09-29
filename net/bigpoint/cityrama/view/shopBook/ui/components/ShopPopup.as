package net.bigpoint.cityrama.view.shopBook.ui.components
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.detailViews.vo.ShopDetailViewVo;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.good.vo.ShopStockGoodVo;
   import net.bigpoint.cityrama.model.residentialBook.vo.UpgradeProgressVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.UpgradeProgressComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialHeaderComponent;
   import net.bigpoint.cityrama.view.shopBook.ui.skins.SorageInterestsListSkin;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ShopPopup extends PaperPopupWindow implements IBindingClient
   {
      public static const TO_STORE:String = "toStore";
      
      public static const TO_STORAGE:String = "toStorage";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         TO_STORE = "toStore";
         if(!(_loc2_ && ShopPopup))
         {
            TO_STORAGE = "toStorage";
            if(!_loc2_)
            {
               _skinParts = {
                  "moveArea":false,
                  "closeButton":false,
                  "controlBarGroup":false,
                  "contentGroup":false,
                  "backButton":false,
                  "tabBar":false,
                  "sideMenu":false,
                  "titleDisplay":false
               };
            }
         }
      }
      
      public var _ShopPopup_BriskImageDynaLib9:BriskImageDynaLib;
      
      private var _271979082cardBoard:BriskImageDynaLib;
      
      private var _713468034effectHeader:ResidentialHeaderComponent;
      
      private var _911984155effectsComponent:StickyNoteComponent;
      
      private var _1464688417energyIcon:BriskImageDynaLib;
      
      private var _1836601012energyLabel:LocaLabel;
      
      private var _1415215337evaluationHeader:ResidentialHeaderComponent;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1356539550goodImage:BriskImageDynaLib;
      
      private var _895838659moodLabel:LocaLabel;
      
      private var _884864252numericStepper:NumericMaxStepperComponent;
      
      private var _186942507radiusIcon:BriskImageDynaLib;
      
      private var _1502948738radiusLabel:LocaLabel;
      
      private var _1463740125shopHeader:LocaLabel;
      
      private var _345533260shopList:List;
      
      private var _1267755849stockItem:BriskImageDynaLib;
      
      private var _647927166stockLabel:LocaLabel;
      
      private var _1378814184storageHeader:LocaLabel;
      
      private var _525815367storageList:List;
      
      private var _747477888toStorage:MultistateButton;
      
      private var _1165701338toStore:MultistateButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var _2007548268upgradeProgressComponent:UpgradeProgressComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ShopDetailViewVo;
      
      private var _dataIsDirty:Boolean;
      
      private var _itemIndex:int = 0;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ShopPopup()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§push(null);
            if(_loc3_ || Boolean(this))
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc4_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr306:
                  §§pop().§§slot[4] = 0;
                  addr309:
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
                                 if(!(_loc3_ || _loc3_))
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc3_ || Boolean(this)))
                                 {
                                    continue loop1;
                                 }
                                 §§push(§§pop().§§slot[4]);
                                 if(!_loc4_)
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(_loc4_)
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(!_loc3_)
                                 {
                                    continue;
                                 }
                                 §§pop().§§slot[4] = §§pop();
                                 if(!(_loc4_ && _loc1_))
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
               addr60:
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc4_ && _loc1_))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ || Boolean(this))
                     {
                        addr85:
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                           super();
                           if(!_loc4_)
                           {
                              mx_internal::_document = this;
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§pop().§§slot[1] = this._ShopPopup_bindingsSetup();
                                    addr140:
                                    if(!_loc4_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_ || _loc3_)
                                       {
                                       }
                                       addr143:
                                       §§pop().§§slot[3] = this;
                                       if(_loc4_ && _loc2_)
                                       {
                                       }
                                       addr270:
                                       this.height = 430;
                                       if(_loc3_ || Boolean(this))
                                       {
                                          addr280:
                                          this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ShopPopup_Array1_c);
                                          if(!(_loc4_ && _loc1_))
                                          {
                                             addr293:
                                             this.addEventListener("creationComplete",this.___ShopPopup_PaperPopupWindow1_creationComplete);
                                             if(_loc4_ && Boolean(this))
                                             {
                                             }
                                          }
                                          §§goto(addr309);
                                       }
                                       §§goto(addr306);
                                       §§push(§§newactivation());
                                    }
                                    §§push(§§newactivation());
                                    if(!_loc4_)
                                    {
                                       §§goto(addr143);
                                    }
                                    §§pop().§§slot[5]["init"](null);
                                    if(_loc3_ || _loc1_)
                                    {
                                       addr210:
                                       _watcherSetupUtil.setup(this,function(param1:String):*
                                       {
                                          return target[param1];
                                       },function(param1:String):*
                                       {
                                          return ShopPopup[param1];
                                       },bindings,watchers);
                                       if(_loc3_)
                                       {
                                          addr221:
                                          mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                          if(_loc4_)
                                          {
                                          }
                                          this.styleName = "shop";
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                    }
                                    §§goto(addr293);
                                 }
                                 §§pop().§§slot[2] = [];
                                 if(_loc3_ || _loc1_)
                                 {
                                    §§goto(addr140);
                                 }
                                 §§goto(addr221);
                              }
                              addr265:
                              this.width = 785;
                              if(!_loc4_)
                              {
                                 §§goto(addr270);
                              }
                              §§goto(addr143);
                           }
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(!_loc4_)
                           {
                              §§goto(addr221);
                           }
                           §§goto(addr265);
                        }
                     }
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc4_ && _loc2_)
                        {
                        }
                        §§goto(addr221);
                     }
                     §§goto(addr210);
                  }
                  this.showBackButton = false;
                  if(_loc3_)
                  {
                     §§goto(addr265);
                  }
                  §§goto(addr280);
               }
               §§push(§§newactivation());
               if(!(_loc4_ && Boolean(this)))
               {
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_shopBook_ui_components_ShopPopupWatcherSetupUtil");
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§goto(addr140);
                     }
                  }
                  §§goto(addr221);
               }
               §§goto(addr306);
            }
            addr51:
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || _loc2_)
            {
               §§goto(addr60);
            }
            §§goto(addr85);
         }
         §§goto(addr51);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || ShopPopup)
         {
            ShopPopup._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.storageHeader.text = LocaUtils.getString("rcl.shopbook.layer","rcl.shopbook.layer.yourStorage");
            if(!_loc2_)
            {
               this.toStorage.label = LocaUtils.getString("rcl.shopbook.layer","rcl.shopbook.layer.toStorage");
               if(_loc2_)
               {
               }
               addr71:
               this.evaluationHeader.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.currentUpgrade",[this._data.currentLevel]);
               §§goto(addr82);
            }
         }
         this.toStore.label = LocaUtils.getString("rcl.shopbook.layer","rcl.shopbook.layer.deliver");
         if(!(_loc2_ && _loc3_))
         {
            this.flavorText.text = LocaUtils.getString("rcl.shopbook.layer","rcl.shopbook.layer.flavorText");
            if(_loc2_)
            {
            }
            addr82:
            §§push(LocaUtils);
            §§push("rcl.tooltips.shopBook");
            §§push("rcl.tooltips.shopBook.fillShop");
            §§push(LocaUtils);
            §§push("rcl.playfielditems.name");
            §§push("rcl.playfielditems.name.");
            if(!_loc2_)
            {
               §§push(§§pop() + this._data.localeId.toString());
            }
            §§push(§§pop().getString(§§pop(),§§pop(),[§§pop().getString(§§pop(),§§pop())]));
            if(_loc3_)
            {
               §§push(§§pop());
            }
            var _loc1_:* = §§pop();
            if(_loc3_)
            {
               §§push(this.numericStepper);
               if(_loc3_ || _loc2_)
               {
                  §§push("tooltipMaxPlus");
                  if(!_loc2_)
                  {
                     §§push(_loc1_);
                     if(_loc3_ || Boolean(this))
                     {
                        §§pop().setStyle(§§pop(),§§pop());
                        if(_loc3_)
                        {
                           §§push(this.numericStepper);
                           if(_loc3_ || _loc2_)
                           {
                           }
                           §§goto(addr206);
                        }
                        addr188:
                        §§push(this.numericStepper);
                        if(_loc3_ || _loc3_)
                        {
                           §§pop().addEventListener(Event.CHANGE,this.handleStepperChange);
                           if(!_loc2_)
                           {
                              addr204:
                              §§push(this.numericStepper);
                           }
                        }
                        §§goto(addr206);
                     }
                     addr148:
                     §§pop().setStyle(§§pop(),§§pop());
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(this.upgradeProgressComponent);
                        if(_loc3_)
                        {
                           §§pop().buyButton.addEventListener(MouseEvent.MOUSE_OVER,this.shopUpgradeValues);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(this.upgradeProgressComponent);
                           }
                           §§goto(addr206);
                        }
                        §§pop().upgradeButton.addEventListener(MouseEvent.MOUSE_OVER,this.shopUpgradeValues);
                        if(!(_loc2_ && _loc3_))
                        {
                           §§goto(addr188);
                        }
                        §§goto(addr204);
                     }
                  }
                  addr144:
                  §§goto(addr148);
                  §§push(LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.fillStorage"));
               }
               §§goto(addr144);
               §§push("tooltipMaxMinus");
            }
            this.toStore.addEventListener(MouseEvent.CLICK,this.handleToStoreClick);
            addr206:
            §§pop().addEventListener(NumericStepperComponent.KEY_RETURN,this.handleReturn);
            if(_loc3_)
            {
               this.toStorage.addEventListener(MouseEvent.CLICK,this.handleToStorageClick);
               if(_loc3_ || _loc3_)
               {
               }
            }
            return;
         }
         this.effectHeader.text = LocaUtils.getString("rcl.shopbook.layer","rcl.shopbook.layer.stats.capital");
         if(_loc2_ && _loc2_)
         {
         }
         §§goto(addr71);
      }
      
      private function shopUpgradeValues(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            §§push(this.upgradeProgressComponent);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(§§pop().buyButton);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.shopUpgradeValues);
                  if(_loc2_)
                  {
                     §§push(this.upgradeProgressComponent);
                     if(!_loc3_)
                     {
                        §§push(§§pop().upgradeButton);
                        if(!_loc3_)
                        {
                           §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.shopUpgradeValues);
                           if(!_loc3_)
                           {
                              §§push(this.upgradeProgressComponent);
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                           addr253:
                        }
                        addr78:
                        §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.showCurrentLevelData);
                        if(_loc2_ || Boolean(param1))
                        {
                        }
                        §§goto(addr105);
                     }
                     §§push(§§pop().buyButton);
                  }
                  this.stockLabel.text = this._data.nextLevelData.maxStock.toString();
                  if(_loc2_ || Boolean(param1))
                  {
                     addr105:
                     this.radiusLabel.text = this._data.nextLevelData.radiusX + LocaUtils.getString("rcl.shopbook.layer","rcl.shopbook.layer.radiusDivider") + this._data.nextLevelData.radiusY;
                     if(_loc2_)
                     {
                        addr124:
                        §§push(this.moodLabel);
                        if(!_loc3_)
                        {
                           §§pop().text = this._data.nextLevelData.currentMood.toString();
                           if(_loc2_ || _loc3_)
                           {
                           }
                           addr216:
                        }
                        addr257:
                        §§pop().styleName = "shopEffectsNeutral";
                        §§goto(addr256);
                     }
                     §§push(this.energyLabel);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§pop().text = this._data.nextLevelData.currentEnergy.toString();
                        if(_loc2_)
                        {
                           addr269:
                           §§push(this._data);
                           if(_loc2_ || Boolean(param1))
                           {
                              §§push(§§pop().nextLevelData);
                              if(_loc2_)
                              {
                                 §§push(§§pop().currentMood);
                                 if(_loc2_)
                                 {
                                    §§push(0);
                                    if(!(_loc3_ && Boolean(param1)))
                                    {
                                       if(§§pop() > §§pop())
                                       {
                                          if(!_loc3_)
                                          {
                                             addr191:
                                             §§push(this.moodLabel);
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§push("shopEffectsPositive");
                                                if(_loc2_ || _loc3_)
                                                {
                                                   §§pop().styleName = §§pop();
                                                   if(_loc2_ || Boolean(param1))
                                                   {
                                                      §§goto(addr216);
                                                   }
                                                }
                                                else
                                                {
                                                   addr250:
                                                   §§pop().styleName = §§pop();
                                                   if(!_loc3_)
                                                   {
                                                      §§goto(addr253);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr256);
                                             }
                                             §§goto(addr256);
                                          }
                                       }
                                       else
                                       {
                                          §§push(this._data);
                                          if(_loc2_)
                                          {
                                             §§push(§§pop().nextLevelData);
                                             if(_loc2_)
                                             {
                                                §§push(§§pop().currentMood);
                                                if(_loc2_ || _loc2_)
                                                {
                                                }
                                                addr285:
                                                §§push(0);
                                                if(_loc2_ || _loc3_)
                                                {
                                                }
                                                addr327:
                                                if(§§pop() < §§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§goto(addr256);
                                                   }
                                                   §§goto(addr357);
                                                }
                                                else
                                                {
                                                   §§push(this.energyLabel);
                                                }
                                                §§goto(addr360);
                                             }
                                          }
                                       }
                                    }
                                    addr293:
                                    if(§§pop() > §§pop())
                                    {
                                       if(!(_loc2_ || Boolean(param1)))
                                       {
                                          addr256:
                                          if(_loc2_ || _loc3_)
                                          {
                                          }
                                          §§push(this.energyLabel);
                                          if(!(_loc3_ && _loc2_))
                                          {
                                             §§push("shopEffectsNegative");
                                             if(!(_loc3_ && Boolean(param1)))
                                             {
                                                addr354:
                                                §§pop().styleName = §§pop();
                                                if(!_loc3_)
                                                {
                                                   addr357:
                                                }
                                             }
                                             §§goto(addr362);
                                          }
                                          else
                                          {
                                             addr360:
                                             §§push("shopEffectsNeutral");
                                          }
                                          §§pop().styleName = §§pop();
                                          §§goto(addr362);
                                       }
                                    }
                                    else
                                    {
                                       addr324:
                                       §§push(this._data.nextLevelData);
                                    }
                                    §§goto(addr360);
                                 }
                                 §§push(0);
                                 if(!_loc3_)
                                 {
                                    if(§§pop() < §§pop())
                                    {
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(this.moodLabel);
                                          if(!_loc3_)
                                          {
                                             §§push("shopEffectsNegative");
                                             if(_loc2_)
                                             {
                                                §§goto(addr250);
                                             }
                                          }
                                       }
                                       §§goto(addr257);
                                    }
                                    else
                                    {
                                       §§push(this.moodLabel);
                                    }
                                    §§goto(addr257);
                                 }
                                 §§goto(addr293);
                              }
                              addr326:
                              §§goto(addr327);
                              §§push(§§pop().currentEnergy);
                              §§push(0);
                           }
                           §§push(§§pop().nextLevelData);
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§push(§§pop().currentEnergy);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr285);
                              }
                           }
                           §§goto(addr326);
                        }
                        §§push(this.energyLabel);
                        if(!(_loc2_ || _loc3_))
                        {
                           §§goto(addr360);
                        }
                        §§goto(addr362);
                     }
                     §§push("shopEffectsPositive");
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop().styleName = §§pop();
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        §§goto(addr354);
                     }
                     addr362:
                     return;
                  }
                  §§goto(addr124);
               }
               §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.showCurrentLevelData);
               if(!_loc3_)
               {
                  §§push(this.upgradeProgressComponent);
               }
               §§goto(addr191);
            }
            §§goto(addr78);
            §§push(§§pop().upgradeButton);
         }
         §§push(this._data);
         if(_loc2_)
         {
            §§goto(addr269);
         }
         §§goto(addr324);
      }
      
      private function showCurrentLevelData(param1:MouseEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(param1 != null)
            {
               addr228:
               if(!_loc2_)
               {
                  §§push(this.upgradeProgressComponent);
                  if(!(_loc2_ && Boolean(param1)))
                  {
                     §§push(§§pop().buyButton);
                     if(_loc3_)
                     {
                        §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.shopUpgradeValues);
                        addr154:
                        if(_loc3_)
                        {
                           §§push(this.upgradeProgressComponent);
                           if(_loc3_ || _loc2_)
                           {
                              §§push(§§pop().upgradeButton);
                              if(!(_loc2_ && Boolean(param1)))
                              {
                                 §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.shopUpgradeValues);
                                 if(_loc3_ || Boolean(param1))
                                 {
                                    §§push(this.upgradeProgressComponent);
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr89);
                           }
                           addr88:
                           addr89:
                           §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.showCurrentLevelData);
                           if(_loc3_)
                           {
                           }
                           §§push(this.energyLabel);
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push("shopEffectsPositive");
                              if(_loc3_ || _loc2_)
                              {
                                 §§pop().styleName = §§pop();
                                 if(!_loc2_)
                                 {
                                    addr303:
                                 }
                              }
                              §§goto(addr343);
                           }
                           else
                           {
                              addr341:
                              §§push("shopEffectsNeutral");
                           }
                           §§pop().styleName = §§pop();
                           addr343:
                           return;
                           §§push(§§pop().upgradeButton);
                        }
                        §§push(this._data);
                        if(!_loc2_)
                        {
                           §§push(§§pop().currentMood);
                           if(!(_loc2_ && Boolean(param1)))
                           {
                              addr225:
                              §§push(0);
                              if(!_loc2_)
                              {
                                 if(§§pop() > §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       §§push(this.moodLabel);
                                       if(!(_loc2_ && Boolean(param1)))
                                       {
                                          §§push("shopEffectsPositive");
                                          if(!(_loc2_ && Boolean(param1)))
                                          {
                                             §§pop().styleName = §§pop();
                                             if(_loc3_ || Boolean(param1))
                                             {
                                                addr255:
                                                §§push(this._data);
                                                if(_loc3_ || Boolean(this))
                                                {
                                                }
                                                addr204:
                                             }
                                             addr338:
                                             §§goto(addr343);
                                          }
                                          addr252:
                                          §§pop().styleName = §§pop();
                                          if(_loc3_)
                                          {
                                             §§goto(addr255);
                                          }
                                          §§goto(addr338);
                                       }
                                       addr251:
                                       §§goto(addr252);
                                       §§push("shopEffectsNeutral");
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._data);
                                    if(!(_loc2_ && Boolean(param1)))
                                    {
                                       §§push(§§pop().currentMood);
                                       if(_loc3_ || _loc2_)
                                       {
                                       }
                                       addr307:
                                       if(§§pop() < 0)
                                       {
                                          if(!_loc2_)
                                          {
                                             §§push(this.energyLabel);
                                             if(!_loc2_)
                                             {
                                                §§push("shopEffectsNegative");
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§pop().styleName = §§pop();
                                                   if(_loc2_ && _loc2_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr343);
                                             }
                                             §§goto(addr89);
                                          }
                                          §§goto(addr338);
                                       }
                                       else
                                       {
                                          §§push(this.energyLabel);
                                       }
                                       §§goto(addr341);
                                    }
                                 }
                                 addr306:
                                 §§goto(addr307);
                                 §§push(§§pop().currentEnergy);
                              }
                              if(§§pop() < §§pop())
                              {
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr343);
                              }
                              else
                              {
                                 §§push(this.moodLabel);
                              }
                              §§goto(addr251);
                           }
                           §§push(0);
                           if(_loc3_)
                           {
                              §§goto(addr225);
                           }
                           §§goto(addr307);
                        }
                        §§push(§§pop().currentEnergy);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(0);
                           if(_loc3_)
                           {
                              if(§§pop() > §§pop())
                              {
                                 if(_loc3_ || Boolean(param1))
                                 {
                                    §§goto(addr89);
                                 }
                                 §§goto(addr303);
                              }
                              else
                              {
                                 §§goto(addr306);
                                 §§push(this._data);
                              }
                              §§goto(addr341);
                           }
                        }
                        §§goto(addr307);
                     }
                     addr79:
                     §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.showCurrentLevelData);
                     if(_loc3_)
                     {
                        §§goto(addr88);
                        §§push(this.upgradeProgressComponent);
                     }
                     §§goto(addr204);
                  }
                  §§goto(addr79);
                  §§push(§§pop().buyButton);
               }
               §§push(this.moodLabel);
               if(!_loc2_)
               {
                  §§push("shopEffectsNegative");
                  if(!(_loc2_ && _loc3_))
                  {
                     §§pop().styleName = §§pop();
                     if(!(_loc2_ && _loc2_))
                     {
                        addr248:
                        §§goto(addr255);
                     }
                     §§goto(addr303);
                  }
                  §§goto(addr338);
               }
               else
               {
                  §§goto(addr251);
               }
            }
            this.stockLabel.text = this._data.maxStock.toString();
            if(_loc3_ || _loc2_)
            {
               this.radiusLabel.text = this._data.radiusX + LocaUtils.getString("rcl.shopbook.layer","rcl.shopbook.layer.radiusDivider") + this._data.radiusY;
               if(_loc3_)
               {
                  §§push(this.moodLabel);
                  if(_loc3_)
                  {
                     §§pop().text = this._data.currentMood.toString();
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr338);
                  }
                  §§goto(addr251);
               }
               §§goto(addr228);
            }
            §§goto(addr248);
         }
         §§push(this.energyLabel);
         if(!_loc2_)
         {
            §§pop().text = this._data.currentEnergy.toString();
            if(!_loc2_)
            {
               §§goto(addr154);
            }
            §§goto(addr89);
         }
         §§goto(addr341);
      }
      
      private function handleReturn(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.toStore);
            if(!_loc3_)
            {
               §§goto(addr107);
            }
            §§push(false);
            if(_loc2_ || Boolean(this))
            {
               §§pop().enabled = §§pop();
               if(_loc3_)
               {
               }
            }
            else
            {
               §§goto(addr106);
            }
            §§goto(addr107);
         }
         this.setMouse(this.toStore,false);
         if(!(_loc3_ && _loc3_))
         {
            dispatchEvent(new Event(TO_STORE));
            if(_loc2_ || _loc3_)
            {
            }
            addr107:
            if(§§pop().enabled)
            {
               addr102:
               if(_loc2_)
               {
                  if(this._data.storeStock[this._itemIndex].stockCurrent + this.numericStepper.value <= this._data.storeStock[this._itemIndex].stockMax)
                  {
                     if(_loc2_)
                     {
                        §§push(this.toStore);
                        if(_loc3_ && _loc3_)
                        {
                        }
                        addr106:
                        §§pop().enabled = §§pop();
                     }
                  }
                  else
                  {
                     §§push(this.toStore);
                  }
                  §§goto(addr106);
                  §§push(false);
               }
            }
            return;
         }
         §§goto(addr102);
      }
      
      private function handleToStoreClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._data.storeStock[this._itemIndex].stockCurrent + this.numericStepper.value <= this._data.storeStock[this._itemIndex].stockMax)
            {
               if(!_loc3_)
               {
                  §§push(this.toStore);
                  if(_loc2_)
                  {
                     §§push(false);
                     if(_loc2_)
                     {
                        §§pop().enabled = §§pop();
                        if(_loc2_)
                        {
                        }
                        addr67:
                        dispatchEvent(new Event(TO_STORE));
                        if(_loc2_ || Boolean(param1))
                        {
                           addr79:
                        }
                     }
                  }
                  addr83:
                  §§pop().enabled = §§pop();
               }
               return;
            }
            §§push(this.toStore);
            §§goto(addr83);
            §§push(false);
         }
         this.setMouse(this.toStore,false);
         if(!_loc3_)
         {
            §§goto(addr67);
         }
         §§goto(addr79);
      }
      
      private function handleToStorageClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(this._data.storeStock[this._itemIndex].stockCurrent >= this.numericStepper.value)
            {
               if(!_loc3_)
               {
                  §§push(this.toStorage);
                  if(_loc2_ || Boolean(param1))
                  {
                     §§push(false);
                     if(!_loc3_)
                     {
                        §§pop().enabled = §§pop();
                        if(!(_loc3_ && _loc3_))
                        {
                           this.setMouse(this.toStorage,false);
                           if(_loc2_ || _loc2_)
                           {
                              §§push(this.toStorage);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§push(false);
                                 if(_loc2_)
                                 {
                                    §§pop().mouseEnabled = §§pop();
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                 }
                                 addr130:
                                 §§pop().enabled = §§pop();
                              }
                           }
                        }
                        §§push(this.toStorage);
                        if(_loc2_ || _loc2_)
                        {
                        }
                        §§goto(addr130);
                     }
                     addr111:
                     §§pop().mouseChildren = §§pop();
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§push(false);
                  if(_loc2_)
                  {
                     §§goto(addr111);
                  }
                  else
                  {
                     §§goto(addr130);
                  }
               }
               §§goto(addr131);
            }
            else
            {
               §§push(this.toStorage);
            }
            §§goto(addr130);
            §§push(false);
         }
         dispatchEvent(new Event(TO_STORAGE));
         if(_loc2_)
         {
         }
         addr131:
      }
      
      private function handleStepperChange(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.actionButtonCheck();
         }
      }
      
      private function actionButtonCheck() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:GoodObjectVo = this._data.storageInterests[this._itemIndex];
         var _loc2_:ShopStockGoodVo = this._data.storeStock[this._itemIndex];
         if(_loc4_)
         {
            §§push(this.numericStepper);
            if(_loc4_)
            {
               §§push(§§pop().value);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(_loc2_.stockCurrent);
                  if(!_loc3_)
                  {
                     if(§§pop() > §§pop())
                     {
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§push(this.toStorage);
                           if(_loc4_)
                           {
                              §§push(false);
                              if(!(_loc3_ && Boolean(_loc2_)))
                              {
                                 §§pop().enabled = §§pop();
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    this.setMouse(this.toStorage,false);
                                    addr159:
                                    if(_loc4_)
                                    {
                                       addr111:
                                       §§push(this.numericStepper);
                                       if(_loc4_ || _loc3_)
                                       {
                                          §§push(§§pop().value);
                                          if(!_loc3_)
                                          {
                                             §§push(_loc1_.playerStock);
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr290);
                                          }
                                       }
                                       addr244:
                                       §§push(§§pop().value);
                                    }
                                    §§push(this.numericStepper);
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr244);
                                 }
                              }
                              else
                              {
                                 addr96:
                                 §§pop().enabled = §§pop();
                                 if(!(_loc3_ && Boolean(_loc1_)))
                                 {
                                    this.setMouse(this.toStorage,true);
                                    if(!_loc3_)
                                    {
                                       §§goto(addr111);
                                    }
                                    §§goto(addr290);
                                 }
                              }
                              §§goto(addr182);
                           }
                           else
                           {
                              addr88:
                              §§push(true);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr96);
                              }
                           }
                           addr257:
                           §§pop().enabled = §§pop();
                           if(!(_loc3_ && Boolean(_loc2_)))
                           {
                              §§goto(addr272);
                           }
                           §§goto(addr279);
                        }
                        addr242:
                        §§goto(addr111);
                        §§push(this.numericStepper);
                     }
                     else
                     {
                        §§push(this.toStorage);
                        if(_loc4_)
                        {
                           §§goto(addr88);
                        }
                     }
                     §§goto(addr257);
                     §§push(false);
                  }
                  §§push(§§pop() > §§pop());
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(!§§pop())
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                     addr174:
                     if(§§pop())
                     {
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           addr182:
                           §§push(this.toStore);
                           if(!_loc3_)
                           {
                              §§push(false);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§pop().enabled = §§pop();
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    this.setMouse(this.toStore,false);
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr290);
                                 }
                                 addr285:
                                 this.setMouse(this.toStore,false);
                                 §§goto(addr290);
                              }
                           }
                           else
                           {
                              addr214:
                              §§push(true);
                              if(!(_loc3_ && Boolean(_loc2_)))
                              {
                                 §§pop().enabled = §§pop();
                                 if(_loc3_ && Boolean(_loc1_))
                                 {
                                 }
                                 addr272:
                                 this.setMouse(this.toStorage,false);
                                 if(_loc4_)
                                 {
                                    addr279:
                                    §§push(this.toStore);
                                    §§push(false);
                                 }
                                 §§goto(addr290);
                              }
                           }
                           §§pop().enabled = §§pop();
                           if(!_loc3_)
                           {
                              §§goto(addr285);
                           }
                           §§goto(addr290);
                        }
                        §§goto(addr242);
                     }
                     else
                     {
                        §§push(this.toStore);
                        if(!_loc3_)
                        {
                           §§goto(addr214);
                        }
                     }
                     §§goto(addr279);
                  }
                  §§pop();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr159);
                  }
                  §§goto(addr254);
               }
               addr245:
               addr290:
               if(§§pop() == §§pop())
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr254:
                     §§push(this.toStorage);
                  }
               }
               return;
               §§push(0);
            }
            §§push(§§pop().value);
            if(_loc4_)
            {
               §§push(_loc2_.stockMax);
               if(_loc4_)
               {
                  §§goto(addr174);
                  §§push(§§pop() > §§pop() - _loc2_.stockCurrent);
               }
               §§goto(addr290);
            }
            §§goto(addr245);
         }
         this.setMouse(this.toStore,true);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr242);
         }
         §§goto(addr290);
      }
      
      public function get amount() : int
      {
         return this.numericStepper.value;
      }
      
      public function get good() : GoodObjectVo
      {
         return this._data.storageInterests[this._itemIndex];
      }
      
      private function showGood() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._data.storageInterests.length <= 0)
            {
               throw new ArgumentError("StorageInterests empty!");
            }
            if(!_loc1_)
            {
               §§push(this.goodImage);
               §§push("large_");
               if(!(_loc1_ && _loc2_))
               {
                  §§push(§§pop() + this._data.storageInterests[this._itemIndex].gfxId);
               }
               §§pop().dynaBmpSourceName = §§pop();
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr80);
            }
         }
         this.numericStepper.value = 1;
         if(_loc2_ || _loc1_)
         {
         }
         addr80:
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(param1);
         }
      }
      
      public function set data(param1:ShopDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._data = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               this._dataIsDirty = true;
               if(_loc2_ || Boolean(param1))
               {
               }
            }
            §§goto(addr49);
         }
         invalidateProperties();
         addr49:
      }
      
      override protected function commitProperties() : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:GoodObjectVo = null;
         var _loc3_:ArrayCollection = null;
         var _loc4_:ShopStockGoodVo = null;
         var _loc5_:UpgradeProgressVo = null;
         if(!_loc9_)
         {
            super.commitProperties();
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               if(this._dataIsDirty)
               {
                  if(_loc8_ || Boolean(this))
                  {
                  }
                  addr94:
                  _loc1_ = new ArrayCollection();
                  for each(_loc2_ in this._data.storageInterests)
                  {
                     if(!_loc9_)
                     {
                        _loc1_.addItem(_loc2_);
                     }
                  }
                  if(_loc8_ || Boolean(_loc1_))
                  {
                     this.storageList.dataProvider = _loc1_;
                  }
                  _loc3_ = new ArrayCollection();
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     var _loc6_:int = 0;
                     if(!_loc9_)
                     {
                        for each(_loc4_ in this._data.storeStock)
                        {
                           if(_loc8_ || Boolean(_loc2_))
                           {
                              _loc3_.addItem(_loc4_);
                           }
                        }
                     }
                     if(_loc8_)
                     {
                        this.shopList.dataProvider = _loc3_;
                        if(_loc8_ || Boolean(this))
                        {
                        }
                     }
                     addr220:
                     this.actionButtonCheck();
                     addr222:
                     _loc5_ = new UpgradeProgressVo();
                     _loc5_.currentProgress = 1;
                     if(!_loc9_)
                     {
                        _loc5_.hasEnoughMoney = this._data.hasEnoughDD;
                        addr267:
                        if(_loc8_)
                        {
                           _loc5_.neededProgress = 1;
                           if(_loc8_ || Boolean(this))
                           {
                              _loc5_.price = this._data.upgradeMMPrice;
                              if(_loc9_)
                              {
                              }
                              addr288:
                              §§push(this.upgradeProgressComponent);
                              if(!(_loc9_ && Boolean(_loc2_)))
                              {
                                 §§pop().data = _loc5_;
                                 if(_loc9_)
                                 {
                                 }
                                 addr308:
                                 this.showCurrentLevelData();
                              }
                              addr303:
                              §§pop().buyButton.showSparkle = true;
                              if(_loc8_)
                              {
                                 §§goto(addr308);
                              }
                           }
                           §§goto(addr303);
                           §§push(this.upgradeProgressComponent);
                        }
                        _loc5_.upgradeMaxLevel = this._data.upgradeMaxLevel;
                        if(!_loc9_)
                        {
                           _loc5_.upgradeNextLevel = this._data.upgradeNextLevel;
                           if(!_loc9_)
                           {
                              §§goto(addr288);
                           }
                           §§goto(addr308);
                        }
                     }
                     _loc5_.upgradeCurrentLevel = this._data.currentLevel;
                     if(_loc8_ || Boolean(_loc3_))
                     {
                        §§goto(addr267);
                     }
                  }
                  this.setTooltips();
                  if(_loc8_ || Boolean(this))
                  {
                     this.showGood();
                     if(_loc8_ || Boolean(this))
                     {
                        this.updateButtons();
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           §§goto(addr220);
                        }
                     }
                  }
                  §§goto(addr222);
               }
               return;
            }
         }
         this._dataIsDirty = false;
         if(!_loc9_)
         {
            §§push(§§findproperty(title));
            §§push(LocaUtils);
            §§push("rcl.playfielditems.name");
            §§push("rcl.playfielditems.name.");
            if(!(_loc9_ && Boolean(this)))
            {
               §§push(§§pop() + this._data.localeId.toString());
            }
            §§pop().title = §§pop().getString(§§pop(),§§pop());
            if(_loc8_ || Boolean(this))
            {
            }
            §§goto(addr94);
         }
         §§push(this.shopHeader);
         §§push(LocaUtils);
         §§push("rcl.playfielditems.name");
         §§push("rcl.playfielditems.name.");
         if(_loc8_)
         {
            §§push(§§pop() + this._data.localeId.toString());
         }
         §§pop().text = §§pop().getString(§§pop(),§§pop()).toUpperCase();
         §§goto(addr94);
      }
      
      private function updateButtons() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this.numericStepper);
            if(!_loc1_)
            {
               §§push(this._data);
               if(_loc2_)
               {
                  §§push(§§pop().storeStock[this._itemIndex].stockCurrent > 0);
                  if(!_loc1_)
                  {
                     §§pop().enableMaxMinusButton(§§pop());
                     if(_loc2_)
                     {
                        §§push(this.numericStepper);
                        if(!_loc1_)
                        {
                           §§push(this._data);
                           if(_loc2_ || _loc2_)
                           {
                              §§push(§§pop().storageInterests[this._itemIndex].playerStock > 0);
                              if(_loc2_ || _loc2_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc1_)
                                    {
                                    }
                                 }
                                 addr97:
                                 §§pop().enableMaxPlusButton(§§pop());
                              }
                           }
                        }
                     }
                  }
                  §§pop();
               }
               addr84:
               §§goto(addr97);
               §§push(§§pop().storeStock[this._itemIndex].stockCurrent < this._data.storeStock[this._itemIndex].stockMax);
            }
            §§goto(addr84);
            §§push(this._data);
         }
      }
      
      private function setTooltips() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.toStorage.toolTip = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.into.storage");
         }
         §§push(LocaUtils);
         §§push("rcl.playfielditems.name");
         §§push("rcl.playfielditems.name.");
         if(_loc2_)
         {
            §§push(§§pop() + this._data.localeId);
         }
         §§push(§§pop().getString(§§pop(),§§pop()));
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(!(_loc3_ && _loc1_))
         {
            this.toStore.toolTip = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.into.shop",[_loc1_]);
            if(!_loc3_)
            {
               §§push(this.upgradeProgressComponent);
               if(!_loc3_)
               {
                  §§pop().upgradeButton.toolTip = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.button.upgrade");
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(this._data);
                     if(_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr143);
                     }
                     addr92:
                     if(!§§pop().hasEnoughDD)
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr134);
                     }
                     else
                     {
                        §§push(this.upgradeProgressComponent);
                     }
                  }
                  §§push(this.upgradeProgressComponent);
                  if(!(_loc3_ && _loc1_))
                  {
                     §§push(§§pop().buyButton);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.button.getMore"));
                        if(!_loc3_)
                        {
                           §§pop().toolTip = §§pop();
                           if(_loc2_ || _loc3_)
                           {
                              addr134:
                              §§goto(addr143);
                           }
                        }
                        §§goto(addr143);
                     }
                     §§goto(addr142);
                  }
                  addr138:
                  addr142:
                  §§pop().toolTip = §§pop();
                  addr143:
                  return;
                  §§push(LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.button.instantupgrade"));
               }
               §§goto(addr138);
               §§push(§§pop().buyButton);
            }
         }
         §§goto(addr92);
         §§push(this._data);
      }
      
      private function setMouse(param1:MultistateButton, param2:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            param1.mouseChildren = param2;
            if(!(_loc4_ && param2))
            {
               param1.mouseEnabled = param2;
            }
         }
      }
      
      private function cardBoard_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,this._data.storageInterests[0].groupType,this._data.storageInterests[0].config.id));
         }
      }
      
      private function cardBoard_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      private function _ShopPopup_Array1_c() : Array
      {
         return [this._ShopPopup_VGroup1_c()];
      }
      
      private function _ShopPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 340;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
            _loc1_.bottom = 10;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr83);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            _loc1_.gap = 10;
            if(_loc3_)
            {
            }
            §§goto(addr97);
         }
         addr83:
         _loc1_.mxmlContent = [this._ShopPopup_LocaLabel1_i(),this._ShopPopup_HGroup1_c()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr97:
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ShopPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 90;
            if(!_loc3_)
            {
               _loc1_.height = 25;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "flavorText";
                  if(!_loc3_)
                  {
                     _loc1_.text = "";
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr83);
               }
               _loc1_.id = "flavorText";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr83:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr104);
                  }
               }
               §§goto(addr98);
            }
         }
         this.flavorText = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr98:
            BindingManager.executeBindings(this,"flavorText",this.flavorText);
            §§goto(addr104);
         }
         addr104:
         return _loc1_;
      }
      
      private function _ShopPopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.gap = 0;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr92);
               }
               _loc1_.mxmlContent = [this._ShopPopup_Group1_c(),this._ShopPopup_HGroup3_c(),this._ShopPopup_Group6_c()];
               if(_loc2_)
               {
               }
               §§goto(addr92);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr92:
         return _loc1_;
      }
      
      private function _ShopPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 240;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 300;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ShopPopup_Group2_c(),this._ShopPopup_BriskImageDynaLib1_c(),this._ShopPopup_HGroup2_c(),this._ShopPopup_StickyNoteComponent1_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr80);
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr77:
               _loc1_.document = this;
               §§goto(addr80);
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _ShopPopup_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.height = 11;
            if(_loc3_ || _loc2_)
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
      
      private function _ShopPopup_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr63);
         }
         _loc1_.left = 3;
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_medium";
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         addr63:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               addr73:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ShopPopup_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.paddingTop = 110;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ShopPopup_Group3_c()];
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr74);
               }
            }
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _ShopPopup_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr77:
            _loc1_.document = this;
            §§goto(addr80);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._ShopPopup_LocaLabel2_i(),this._ShopPopup_BriskImageDynaLib2_c(),this._ShopPopup_List1_i(),this._ShopPopup_MultistateButton1_i()];
            if(_loc2_)
            {
            }
            addr80:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr77);
            }
         }
         §§goto(addr77);
      }
      
      private function _ShopPopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "residentialOutputHeader";
                  if(_loc3_)
                  {
                     _loc1_.top = 22;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     addr99:
                     this.storageHeader = _loc1_;
                     if(!_loc2_)
                     {
                        addr104:
                        BindingManager.executeBindings(this,"storageHeader",this.storageHeader);
                     }
                  }
               }
               _loc1_.id = "storageHeader";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr99);
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr99);
            }
            §§goto(addr104);
         }
         return _loc1_;
      }
      
      private function _ShopPopup_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "head_line_medium";
               if(_loc3_)
               {
                  _loc1_.top = 34;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr87);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _ShopPopup_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.itemRenderer = this._ShopPopup_ClassFactory1_c();
            if(!_loc3_)
            {
               _loc1_.left = 20;
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            _loc1_.right = 20;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr90:
                     _loc1_.document = this;
                     if(!_loc3_)
                     {
                        addr95:
                        this.storageList = _loc1_;
                        if(_loc2_ || _loc2_)
                        {
                           addr105:
                           BindingManager.executeBindings(this,"storageList",this.storageList);
                        }
                     }
                     return _loc1_;
                  }
               }
               §§goto(addr95);
            }
            §§goto(addr105);
         }
         _loc1_.setStyle("skinClass",SorageInterestsListSkin);
         if(_loc2_)
         {
            _loc1_.id = "storageList";
            if(_loc2_)
            {
               §§goto(addr73);
            }
         }
         §§goto(addr95);
      }
      
      private function _ShopPopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc3_)
         {
            _loc1_.generator = StorageInterestItemRendered;
         }
         return _loc1_;
      }
      
      private function _ShopPopup_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.bottom = 8;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 186;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.imageNameLeft = "button_icon_storage";
                  if(_loc2_)
                  {
                  }
                  addr76:
                  _loc1_.id = "toStorage";
                  if(!_loc3_)
                  {
                     addr81:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr103:
                     this.toStorage = _loc1_;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"toStorage",this.toStorage);
               }
               _loc1_.libNameLeft = "gui_popups_shopBook";
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr76);
               }
               §§goto(addr103);
            }
            return _loc1_;
         }
         _loc1_.enabled = false;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr76);
         }
         §§goto(addr81);
      }
      
      private function _ShopPopup_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.height = 128;
            if(_loc3_)
            {
               _loc1_.right = 2;
               if(_loc3_)
               {
                  _loc1_.tapeTop = true;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.top = -5;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ShopPopup_Array7_c);
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr95);
            }
            §§goto(addr92);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               addr92:
               _loc1_.document = this;
               §§goto(addr95);
            }
         }
         addr95:
         return _loc1_;
      }
      
      private function _ShopPopup_Array7_c() : Array
      {
         return [this._ShopPopup_VGroup2_c()];
      }
      
      private function _ShopPopup_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ShopPopup_ResidentialHeaderComponent1_i(),this._ShopPopup_UpgradeProgressComponent1_i()];
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ShopPopup_ResidentialHeaderComponent1_i() : ResidentialHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ResidentialHeaderComponent = new ResidentialHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "evaluationHeader";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr54:
               this.evaluationHeader = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  BindingManager.executeBindings(this,"evaluationHeader",this.evaluationHeader);
               }
            }
            §§goto(addr70);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr54);
         }
         addr70:
         return _loc1_;
      }
      
      private function _ShopPopup_UpgradeProgressComponent1_i() : UpgradeProgressComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UpgradeProgressComponent = new UpgradeProgressComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "upgradeProgressComponent";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr79);
            }
            §§goto(addr73);
         }
         this.upgradeProgressComponent = _loc1_;
         if(!_loc3_)
         {
            addr73:
            BindingManager.executeBindings(this,"upgradeProgressComponent",this.upgradeProgressComponent);
            §§goto(addr79);
         }
         addr79:
         return _loc1_;
      }
      
      private function _ShopPopup_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.gap = -10;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
            _loc1_.width = 270;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._ShopPopup_Group4_c()];
               if(_loc3_ && _loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _ShopPopup_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ShopPopup_Group5_c(),this._ShopPopup_BriskImageDynaLib3_i(),this._ShopPopup_BriskImageDynaLib4_i(),this._ShopPopup_BriskMCDynaLib1_c(),this._ShopPopup_UiInfolayerAlignmentLine1_i(),this._ShopPopup_NumericMaxStepperComponent1_i()];
            if(_loc2_)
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
         return _loc1_;
      }
      
      private function _ShopPopup_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 210;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 75;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.top = 194;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr89:
                  _loc1_.document = this;
               }
               addr79:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr89);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr79);
         }
         §§goto(addr89);
      }
      
      private function _ShopPopup_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(_loc3_)
            {
            }
            addr35:
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = 6;
               if(!_loc2_)
               {
                  _loc1_.addEventListener("rollOut",this.__cardBoard_rollOut);
                  if(_loc3_)
                  {
                     _loc1_.addEventListener("rollOver",this.__cardBoard_rollOver);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr83:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr98:
                        BindingManager.executeBindings(this,"cardBoard",this.cardBoard);
                     }
                  }
                  this.cardBoard = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr98);
                  }
               }
               return _loc1_;
            }
            _loc1_.id = "cardBoard";
            if(_loc3_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.dynaBmpSourceName = "ressource_cardboard_big";
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr35);
         }
         §§goto(addr83);
      }
      
      public function __cardBoard_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.cardBoard_rollOutHandler(param1);
         }
      }
      
      public function __cardBoard_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.cardBoard_rollOverHandler(param1);
         }
      }
      
      private function _ShopPopup_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_largeGoodIcons";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.verticalCenter = -40;
                  if(_loc3_)
                  {
                     _loc1_.mouseChildren = false;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.mouseEnabled = false;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr115);
                  }
                  _loc1_.id = "goodImage";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr94:
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr115);
               }
               addr109:
               BindingManager.executeBindings(this,"goodImage",this.goodImage);
               §§goto(addr115);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr94);
               }
               §§goto(addr115);
            }
         }
         this.goodImage = _loc1_;
         if(_loc3_)
         {
            §§goto(addr109);
         }
         addr115:
         return _loc1_;
      }
      
      private function _ShopPopup_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc2_)
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
            }
            §§goto(addr81);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 140;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         addr81:
         return _loc1_;
      }
      
      private function _ShopPopup_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_)
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
               _loc1_.top = 120;
               if(_loc2_)
               {
               }
            }
            _loc1_.right = 0;
            if(_loc2_)
            {
               _loc1_.lineId = 0;
               if(_loc2_)
               {
               }
            }
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(_loc3_)
            {
            }
            addr78:
            this.uiInfolayerAlignmentLine = _loc1_;
            if(_loc2_ || _loc3_)
            {
               BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _ShopPopup_NumericMaxStepperComponent1_i() : NumericMaxStepperComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:NumericMaxStepperComponent = new NumericMaxStepperComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.bottom = 17;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr100);
         }
         _loc1_.width = 230;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "numericStepper";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr84:
            this.numericStepper = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr94:
               BindingManager.executeBindings(this,"numericStepper",this.numericStepper);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _ShopPopup_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 240;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._ShopPopup_Group7_c(),this._ShopPopup_BriskImageDynaLib5_c(),this._ShopPopup_HGroup4_c(),this._ShopPopup_HGroup5_c()];
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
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
      
      private function _ShopPopup_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 10;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr45);
         }
         _loc1_.document = this;
         addr45:
         return _loc1_;
      }
      
      private function _ShopPopup_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(_loc3_)
            {
               _loc1_.left = 6;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr67);
            }
         }
         _loc1_.top = 5;
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_medium";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _ShopPopup_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.paddingTop = 110;
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(this))
         {
            addr42:
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._ShopPopup_Group8_c()];
               if(_loc3_ || _loc3_)
               {
                  addr66:
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _ShopPopup_Group8_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._ShopPopup_LocaLabel3_i(),this._ShopPopup_BriskImageDynaLib6_c(),this._ShopPopup_List2_i(),this._ShopPopup_MultistateButton2_i()];
            if(!(_loc3_ && _loc3_))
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
         addr84:
         return _loc1_;
      }
      
      private function _ShopPopup_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "residentialOutputHeader";
                  if(_loc3_)
                  {
                     _loc1_.top = 22;
                     if(!_loc2_)
                     {
                        _loc1_.id = "shopHeader";
                        if(_loc2_)
                        {
                        }
                        addr84:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     addr99:
                     BindingManager.executeBindings(this,"shopHeader",this.shopHeader);
                  }
               }
               §§goto(addr105);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr84);
            }
         }
         addr89:
         this.shopHeader = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr99);
         }
         addr105:
         return _loc1_;
      }
      
      private function _ShopPopup_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "head_line_medium";
               if(_loc2_ && Boolean(this))
               {
               }
               addr54:
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
               §§goto(addr64);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr64);
               }
            }
            addr64:
            _loc1_.document = this;
            return _loc1_;
         }
         _loc1_.top = 34;
         if(_loc2_)
         {
         }
         §§goto(addr54);
      }
      
      private function _ShopPopup_List2_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.itemRenderer = this._ShopPopup_ClassFactory2_c();
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = 57;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.left = 20;
                  if(_loc2_)
                  {
                  }
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr116:
                        BindingManager.executeBindings(this,"shopList",this.shopList);
                     }
                     §§goto(addr122);
                  }
               }
               _loc1_.right = 20;
               if(_loc3_)
               {
               }
               addr74:
               _loc1_.id = "shopList";
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr84);
               }
               §§goto(addr116);
            }
            this.shopList = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr116);
            }
            §§goto(addr122);
         }
         _loc1_.setStyle("skinClass",SorageInterestsListSkin);
         if(_loc3_ || _loc3_)
         {
            §§goto(addr74);
         }
         addr122:
         return _loc1_;
      }
      
      private function _ShopPopup_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.generator = ShopStockItemRendered;
         }
         return _loc1_;
      }
      
      private function _ShopPopup_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.bottom = 18;
            if(!_loc2_)
            {
               _loc1_.width = 186;
               if(!_loc2_)
               {
                  _loc1_.imageNameLeft = "button_icon_commercial";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.libNameLeft = "gui_popups_shopBook";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && _loc3_))
         {
            addr67:
            _loc1_.enabled = false;
            if(!_loc2_)
            {
               _loc1_.id = "toStore";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr89);
                     }
                  }
                  §§goto(addr99);
               }
               §§goto(addr104);
            }
            addr89:
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               addr99:
               this.toStore = _loc1_;
               if(!_loc2_)
               {
                  addr104:
                  BindingManager.executeBindings(this,"toStore",this.toStore);
               }
            }
            return _loc1_;
         }
         §§goto(addr104);
      }
      
      private function _ShopPopup_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
            }
            addr66:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr79);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._ShopPopup_StickyNoteComponent2_i()];
            if(_loc2_ && Boolean(this))
            {
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr66);
      }
      
      private function _ShopPopup_StickyNoteComponent2_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 130;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.tapeTop = true;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ShopPopup_Array15_c);
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  _loc1_.id = "effectsComponent";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                        addr102:
                        BindingManager.executeBindings(this,"effectsComponent",this.effectsComponent);
                     }
                  }
               }
               addr92:
               this.effectsComponent = _loc1_;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr102);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr92);
         }
         §§goto(addr102);
      }
      
      private function _ShopPopup_Array15_c() : Array
      {
         return [this._ShopPopup_VGroup3_c()];
      }
      
      private function _ShopPopup_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.paddingLeft = 5;
            if(_loc3_)
            {
            }
            _loc1_.percentWidth = 100;
            §§goto(addr34);
         }
         _loc1_.paddingRight = 5;
         if(_loc2_)
         {
            addr34:
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr87);
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               addr68:
               _loc1_.mxmlContent = [this._ShopPopup_ResidentialHeaderComponent2_i(),this._ShopPopup_HGroup6_c()];
               if(_loc3_)
               {
               }
               §§goto(addr87);
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr87);
               }
            }
            addr87:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _ShopPopup_ResidentialHeaderComponent2_i() : ResidentialHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ResidentialHeaderComponent = new ResidentialHeaderComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.text = "";
               if(!_loc2_)
               {
                  _loc1_.top = -5;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr79:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr100);
               }
               §§goto(addr84);
            }
            §§goto(addr62);
         }
         _loc1_.id = "effectHeader";
         if(_loc3_ || Boolean(_loc1_))
         {
            addr62:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr79);
               }
               §§goto(addr94);
            }
            addr84:
            this.effectHeader = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr94:
               BindingManager.executeBindings(this,"effectHeader",this.effectHeader);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _ShopPopup_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 7;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(this))
               {
               }
               addr79:
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr92);
            }
            §§goto(addr89);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._ShopPopup_VGroup4_c(),this._ShopPopup_VGroup5_c(),this._ShopPopup_Group9_c(),this._ShopPopup_VGroup6_c(),this._ShopPopup_VGroup7_c()];
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         addr89:
         _loc1_.document = this;
         addr92:
         return _loc1_;
      }
      
      private function _ShopPopup_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._ShopPopup_BriskImageDynaLib7_i(),this._ShopPopup_BriskImageDynaLib8_i()];
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr71);
            }
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _ShopPopup_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "shopstock";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "stockItem";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        addr79:
                        BindingManager.executeBindings(this,"stockItem",this.stockItem);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               this.stockItem = _loc1_;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr79);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ShopPopup_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "shopradius";
               if(!_loc2_)
               {
                  _loc1_.id = "radiusIcon";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        addr74:
                        BindingManager.executeBindings(this,"radiusIcon",this.radiusIcon);
                     }
                     addr64:
                     this.radiusIcon = _loc1_;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr74);
                     }
                  }
               }
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr64);
               }
               §§goto(addr74);
            }
         }
         return _loc1_;
      }
      
      private function _ShopPopup_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.minWidth = 55;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "left";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr78:
                     _loc1_.mxmlContent = [this._ShopPopup_LocaLabel4_i(),this._ShopPopup_LocaLabel5_i()];
                     if(_loc2_ || Boolean(this))
                     {
                        addr92:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr100);
               }
               _loc1_.gap = 20;
               if(_loc3_)
               {
               }
               §§goto(addr92);
            }
            _loc1_.document = this;
            §§goto(addr100);
         }
         _loc1_.paddingTop = 7;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         addr100:
         return _loc1_;
      }
      
      private function _ShopPopup_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "shopEffectsNeutral";
            if(!_loc2_)
            {
               _loc1_.id = "stockLabel";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr69:
                     BindingManager.executeBindings(this,"stockLabel",this.stockLabel);
                  }
               }
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr69);
            }
            §§goto(addr75);
         }
         this.stockLabel = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr75:
         return _loc1_;
      }
      
      private function _ShopPopup_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "shopEffectsNeutral";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "radiusLabel";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                        addr78:
                        BindingManager.executeBindings(this,"radiusLabel",this.radiusLabel);
                     }
                  }
               }
            }
            this.radiusLabel = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _ShopPopup_Group9_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 10;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _ShopPopup_VGroup6_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            addr73:
            _loc1_.document = this;
            §§goto(addr76);
         }
         _loc1_.mxmlContent = [this._ShopPopup_BriskImageDynaLib9_i(),this._ShopPopup_BriskImageDynaLib10_i()];
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ShopPopup_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "layer_happyness_icon";
               if(!_loc3_)
               {
                  _loc1_.id = "_ShopPopup_BriskImageDynaLib9";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               addr78:
               BindingManager.executeBindings(this,"_ShopPopup_BriskImageDynaLib9",this._ShopPopup_BriskImageDynaLib9);
            }
            this._ShopPopup_BriskImageDynaLib9 = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _ShopPopup_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "shopenergy";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "energyIcon";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr89);
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            addr79:
            this.energyIcon = _loc1_;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr89);
         }
         addr89:
         BindingManager.executeBindings(this,"energyIcon",this.energyIcon);
         return _loc1_;
      }
      
      private function _ShopPopup_VGroup7_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr57);
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr57:
               _loc1_.gap = 20;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr67:
                  _loc1_.paddingTop = 7;
                  if(!_loc2_)
                  {
                     addr79:
                     _loc1_.mxmlContent = [this._ShopPopup_LocaLabel6_i(),this._ShopPopup_LocaLabel7_i()];
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
               }
               return _loc1_;
            }
            §§goto(addr79);
         }
         §§goto(addr67);
      }
      
      private function _ShopPopup_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "shopEffectsNegative";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "moodLabel";
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr79);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr79);
         }
         addr79:
         this.moodLabel = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"moodLabel",this.moodLabel);
         }
         return _loc1_;
      }
      
      private function _ShopPopup_LocaLabel7_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.text = "";
            if(!_loc3_)
            {
               _loc1_.styleName = "shopEffectsPositive";
               if(!_loc3_)
               {
                  _loc1_.id = "energyLabel";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr68);
            }
         }
         this.energyLabel = _loc1_;
         if(!_loc3_)
         {
            addr68:
            BindingManager.executeBindings(this,"energyLabel",this.energyLabel);
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      public function ___ShopPopup_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      private function _ShopPopup_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(!_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                        },null,"uiInfolayerAlignmentLine.alignment");
                        if(_loc3_ || _loc2_)
                        {
                        }
                        addr216:
                        §§push(§§newactivation());
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr300);
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.maxStock");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"stockLabel.toolTip");
                     addr134:
                     if(_loc3_)
                     {
                        addr150:
                        §§push(§§newactivation());
                        if(!(_loc2_ && _loc3_))
                        {
                           addr158:
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(4);
                              if(_loc3_ || _loc3_)
                              {
                                 addr174:
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.radius");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"radiusLabel.toolTip");
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§push(§§newactivation());
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       addr290:
                                       §§push(§§pop().§§slot[1]);
                                       if(!_loc2_)
                                       {
                                          §§push(5);
                                          if(_loc2_)
                                          {
                                          }
                                          addr291:
                                          §§pop()[§§pop()] = new Binding(this,function():String
                                          {
                                             var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.energy");
                                             return _loc1_ == undefined ? null : String(_loc1_);
                                          },null,"energyLabel.toolTip");
                                          addr300:
                                          return §§pop();
                                          §§push(result);
                                       }
                                       §§goto(addr291);
                                       §§push(8);
                                    }
                                 }
                              }
                              §§pop()[§§pop()] = new Binding(this,function():String
                              {
                                 var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.mood");
                                 return _loc1_ == undefined ? null : String(_loc1_);
                              },null,"_ShopPopup_BriskImageDynaLib9.toolTip");
                              if(_loc3_ || _loc1_)
                              {
                                 §§goto(addr216);
                              }
                           }
                           addr250:
                           §§push(7);
                           if(!_loc2_)
                           {
                              addr253:
                              §§pop()[§§pop()] = new Binding(this,function():String
                              {
                                 var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.mood");
                                 return _loc1_ == undefined ? null : String(_loc1_);
                              },null,"moodLabel.toolTip");
                              if(!(_loc2_ && _loc1_))
                              {
                                 addr267:
                                 §§push(§§newactivation());
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr291);
                        }
                        addr247:
                        §§push(§§pop().§§slot[1]);
                        if(!_loc2_)
                        {
                           §§goto(addr250);
                        }
                        §§goto(addr300);
                     }
                     addr244:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§goto(addr247);
                     }
                  }
                  §§push(6);
                  if(!_loc2_)
                  {
                     addr230:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.energy");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"energyIcon.toolTip");
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr244);
                     }
                     §§goto(addr267);
                  }
                  §§goto(addr253);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || _loc1_)
               {
                  §§goto(addr290);
               }
               §§goto(addr300);
            }
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || _loc3_)
               {
                  §§push(1);
                  if(!_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.maxStock");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"stockItem.toolTip");
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(§§newactivation());
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                           }
                           addr131:
                           §§push(3);
                           if(!_loc2_)
                           {
                              §§goto(addr134);
                           }
                           §§goto(addr230);
                        }
                     }
                     §§goto(addr134);
                  }
                  §§goto(addr174);
               }
               §§push(2);
               if(!(_loc2_ && _loc3_))
               {
                  §§pop()[§§pop()] = new Binding(this,function():String
                  {
                     var _loc1_:* = LocaUtils.getString("rcl.tooltips.shopBook","rcl.tooltips.shopBook.radius");
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"radiusIcon.toolTip");
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr290);
                  }
                  §§goto(addr150);
               }
               §§goto(addr134);
            }
            §§goto(addr158);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || _loc1_)
         {
            §§goto(addr131);
         }
         §§goto(addr290);
      }
      
      [Bindable(event="propertyChange")]
      public function get cardBoard() : BriskImageDynaLib
      {
         return this._271979082cardBoard;
      }
      
      public function set cardBoard(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._271979082cardBoard;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._271979082cardBoard = param1;
                  if(_loc3_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cardBoard",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectHeader() : ResidentialHeaderComponent
      {
         return this._713468034effectHeader;
      }
      
      public function set effectHeader(param1:ResidentialHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._713468034effectHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._713468034effectHeader = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectHeader",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsComponent() : StickyNoteComponent
      {
         return this._911984155effectsComponent;
      }
      
      public function set effectsComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._911984155effectsComponent;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._911984155effectsComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsComponent",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get energyIcon() : BriskImageDynaLib
      {
         return this._1464688417energyIcon;
      }
      
      public function set energyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1464688417energyIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1464688417energyIcon = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyIcon",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get energyLabel() : LocaLabel
      {
         return this._1836601012energyLabel;
      }
      
      public function set energyLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1836601012energyLabel;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1836601012energyLabel = param1;
                  if(_loc3_ || Boolean(param1))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get evaluationHeader() : ResidentialHeaderComponent
      {
         return this._1415215337evaluationHeader;
      }
      
      public function set evaluationHeader(param1:ResidentialHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1415215337evaluationHeader;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(this))
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"evaluationHeader",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1415215337evaluationHeader = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684755691flavorText;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1684755691flavorText = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodImage() : BriskImageDynaLib
      {
         return this._1356539550goodImage;
      }
      
      public function set goodImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1356539550goodImage;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1356539550goodImage = param1;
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
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodImage",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodLabel() : LocaLabel
      {
         return this._895838659moodLabel;
      }
      
      public function set moodLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._895838659moodLabel;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._895838659moodLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodLabel",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get numericStepper() : NumericMaxStepperComponent
      {
         return this._884864252numericStepper;
      }
      
      public function set numericStepper(param1:NumericMaxStepperComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._884864252numericStepper;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"numericStepper",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._884864252numericStepper = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get radiusIcon() : BriskImageDynaLib
      {
         return this._186942507radiusIcon;
      }
      
      public function set radiusIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._186942507radiusIcon;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._186942507radiusIcon = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"radiusIcon",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get radiusLabel() : LocaLabel
      {
         return this._1502948738radiusLabel;
      }
      
      public function set radiusLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1502948738radiusLabel;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1502948738radiusLabel = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"radiusLabel",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get shopHeader() : LocaLabel
      {
         return this._1463740125shopHeader;
      }
      
      public function set shopHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1463740125shopHeader;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shopHeader",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1463740125shopHeader = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get shopList() : List
      {
         return this._345533260shopList;
      }
      
      public function set shopList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._345533260shopList;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._345533260shopList = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shopList",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get stockItem() : BriskImageDynaLib
      {
         return this._1267755849stockItem;
      }
      
      public function set stockItem(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1267755849stockItem;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1267755849stockItem = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stockItem",_loc2_,param1));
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
      public function get stockLabel() : LocaLabel
      {
         return this._647927166stockLabel;
      }
      
      public function set stockLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._647927166stockLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._647927166stockLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stockLabel",_loc2_,param1));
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
      public function get storageHeader() : LocaLabel
      {
         return this._1378814184storageHeader;
      }
      
      public function set storageHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1378814184storageHeader;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1378814184storageHeader = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"storageHeader",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get storageList() : List
      {
         return this._525815367storageList;
      }
      
      public function set storageList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._525815367storageList;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._525815367storageList = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"storageList",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get toStorage() : MultistateButton
      {
         return this._747477888toStorage;
      }
      
      public function set toStorage(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._747477888toStorage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._747477888toStorage = param1;
                  if(_loc4_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"toStorage",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     §§goto(addr42);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get toStore() : MultistateButton
      {
         return this._1165701338toStore;
      }
      
      public function set toStore(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1165701338toStore;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"toStore",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._1165701338toStore = param1;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1218573432uiInfolayerAlignmentLine = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeProgressComponent() : UpgradeProgressComponent
      {
         return this._2007548268upgradeProgressComponent;
      }
      
      public function set upgradeProgressComponent(param1:UpgradeProgressComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2007548268upgradeProgressComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._2007548268upgradeProgressComponent = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeProgressComponent",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
   }
}

