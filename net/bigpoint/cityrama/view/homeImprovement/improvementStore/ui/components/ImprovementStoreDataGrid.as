package net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components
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
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementBoosterpackVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementStoreListVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.VScaleThreeComponent;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.skins.ImprovementStoreListSkin;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.vo.ImprovementStoreDataGridLayerVo;
   import net.bigpoint.cityrama.view.popup.ui.components.FeatureLockedScreen;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.events.IndexChangeEvent;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class ImprovementStoreDataGrid extends Group implements IBindingClient
   {
      public static const BUY_PACK:String = "BUY_PACK";
      
      public static const OPEN_CURRENCY_VIRTUAL:String = "OPEN_CURRENCY_VIRTUAL";
      
      public static const OPEN_CURRENCY_REAL:String = "OPEN_CURRENCY_REAL";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         BUY_PACK = "BUY_PACK";
         if(!(_loc2_ && _loc2_))
         {
            OPEN_CURRENCY_VIRTUAL = "OPEN_CURRENCY_VIRTUAL";
            if(_loc1_)
            {
            }
         }
         OPEN_CURRENCY_REAL = "OPEN_CURRENCY_REAL";
      }
      
      private var _724833207availableItemsHeadlineLabel:LocaLabel;
      
      private var _1271589544buyButton:MultistateButton;
      
      private var _1295462561itemBackground:BriskImageDynaLib;
      
      private var _56713611itemDescriptionLabel:LocaLabel;
      
      private var _1177184812itemIcon:BriskImageDynaLib;
      
      private var _1177280081itemList:List;
      
      private var _777691818itemNameLabel:LocaLabel;
      
      private var _2016210966lockedScreen:FeatureLockedScreen;
      
      private var _872747822specialIcon:BriskImageDynaLib;
      
      private var _843932899storeFlavourText:LocaLabel;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementStoreDataGridLayerVo;
      
      private var _isDirty:Boolean;
      
      private var _selectedIndex:int = 0;
      
      private var _selectedItem:ImprovementBoosterpackVo;
      
      private var _overrideBuyButton:Boolean = true;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementStoreDataGrid()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc3_))
         {
            §§push(null);
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr102:
                  §§pop().§§slot[1] = this._ImprovementStoreDataGrid_bindingsSetup();
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_ || _loc1_)
                     {
                        §§pop().§§slot[2] = [];
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                           }
                           addr278:
                           §§pop().§§slot[4] = 0;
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
                                          if(_loc3_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(_loc3_ && _loc1_)
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
                                          if(_loc4_ || _loc1_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(!(_loc4_ || _loc1_))
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(_loc3_ && _loc3_)
                                          {
                                             continue;
                                          }
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc4_ || _loc2_)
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
                        addr139:
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                           addr142:
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_homeImprovement_improvementStore_ui_components_ImprovementStoreDataGridWatcherSetupUtil");
                           if(_loc4_)
                           {
                              addr149:
                              §§push(§§newactivation());
                              if(_loc3_ && Boolean(this))
                              {
                              }
                              §§goto(addr278);
                           }
                           addr241:
                           this.percentWidth = 100;
                           if(_loc4_)
                           {
                              addr246:
                              this.percentHeight = 100;
                              if(!_loc3_)
                              {
                                 this.mxmlContent = [this._ImprovementStoreDataGrid_VGroup1_c(),this._ImprovementStoreDataGrid_FeatureLockedScreen1_i()];
                                 if(_loc3_ && _loc3_)
                                 {
                                 }
                                 §§goto(addr278);
                              }
                              addr277:
                              §§goto(addr278);
                              §§push(§§newactivation());
                           }
                           this.addEventListener("creationComplete",this.___ImprovementStoreDataGrid_Group1_creationComplete);
                           if(_loc4_ || Boolean(this))
                           {
                              §§goto(addr277);
                           }
                           §§goto(addr278);
                        }
                        §§pop().§§slot[5]["init"](null);
                        if(_loc4_ || _loc3_)
                        {
                           addr181:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ImprovementStoreDataGrid[param1];
                           },bindings,watchers);
                           if(_loc4_ || _loc3_)
                           {
                              addr197:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc4_ || Boolean(this))
                              {
                              }
                           }
                           §§goto(addr278);
                        }
                        §§goto(addr246);
                     }
                     §§pop().§§slot[3] = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr197);
                  }
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr241);
                  }
                  §§goto(addr278);
               }
               addr134:
               if(_watcherSetupUtil == null)
               {
                  if(_loc4_)
                  {
                     §§goto(addr139);
                  }
                  §§goto(addr246);
               }
               §§goto(addr181);
            }
            addr42:
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc1_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc3_)
                  {
                  }
                  §§goto(addr241);
               }
               §§goto(addr181);
            }
            this.mx_internal::_bindingsByDestination = {};
            if(!(_loc3_ && _loc2_))
            {
               this.mx_internal::_bindingsBeginWithWord = {};
               if(!_loc3_)
               {
                  super();
                  if(!_loc3_)
                  {
                     mx_internal::_document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr149);
                  }
               }
               §§goto(addr134);
            }
            §§push(§§newactivation());
            if(!_loc3_)
            {
               §§goto(addr102);
            }
            §§goto(addr142);
         }
         §§goto(addr42);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            ImprovementStoreDataGrid._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.storeFlavourText.text = LocaUtils.getString("rcl.booklayer.hipStore","rcl.booklayer.hipStore.flavour");
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr43);
         }
         this.availableItemsHeadlineLabel.text = LocaUtils.getString("rcl.booklayer.hipStore","rcl.booklayer.hipStore.availablePacks.capital");
         addr43:
      }
      
      public function set data(param1:ImprovementStoreDataGridLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ && Boolean(param1))
               {
               }
               addr46:
               this._data = param1;
               if(!_loc2_)
               {
                  addr51:
                  invalidateProperties();
               }
            }
            return;
         }
         this._isDirty = true;
         if(_loc3_)
         {
            §§goto(addr46);
         }
         §§goto(addr51);
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:ImprovementStoreListVo = null;
         var _loc3_:ImprovementBoosterpackVo = null;
         if(!_loc7_)
         {
            addr46:
            §§push(Boolean(this._data));
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     §§pop();
                     if(_loc6_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr54);
                  }
                  addr45:
                  §§push(§§pop());
               }
            }
            if(§§pop())
            {
               if(_loc6_ || Boolean(_loc1_))
               {
                  addr54:
                  this._isDirty = false;
                  §§goto(addr57);
               }
               addr57:
               _loc1_ = new ArrayCollection();
               for each(_loc3_ in this._data.improvementPacks)
               {
                  _loc2_ = new ImprovementStoreListVo();
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     _loc2_.improvementPack = _loc3_;
                     if(_loc6_)
                     {
                        _loc2_.currencyType = _loc3_.currencyType;
                        if(!(_loc6_ || Boolean(this)))
                        {
                           continue;
                        }
                     }
                  }
                  _loc2_.price = _loc3_.defaultCostAmount;
                  if(!(_loc7_ && Boolean(_loc1_)))
                  {
                     _loc1_.addItem(_loc2_);
                  }
               }
               if(_loc6_ || Boolean(_loc2_))
               {
                  this.itemList.dataProvider = _loc1_;
                  if(!_loc7_)
                  {
                     this.selectItem(this._selectedIndex);
                  }
               }
               super.commitProperties();
               return;
            }
            §§goto(addr54);
         }
         §§push(this._isDirty);
         if(_loc6_)
         {
            §§goto(addr45);
         }
         §§goto(addr46);
      }
      
      public function locked(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            var _loc2_:Boolean;
            this.mouseChildren = _loc2_ = false;
            this.mouseEnabled = _loc2_;
            if(_loc4_)
            {
            }
            §§goto(addr76);
         }
         §§push(this.lockedScreen);
         if(!(_loc3_ && _loc2_))
         {
            §§pop().includeInLayout = this.lockedScreen.visible = true;
            if(!_loc3_)
            {
               §§push(this.lockedScreen);
            }
            §§goto(addr76);
         }
         §§pop().textLabel.text = LocaUtils.getString("rcl.booklayer.lockedFeature","rcl.booklayer.lockedFeature.improvementstore",[param1]);
         addr76:
      }
      
      private function handleButtonClicked(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this.itemList.selectedIndex == -1)
            {
               if(_loc2_ || _loc2_)
               {
                  throw new RamaCityError("There is no ImprovementPack to buy!");
               }
               addr60:
               §§push(this._selectedItem);
               if(!_loc3_)
               {
                  §§push(§§pop().currencyType);
                  if(_loc2_ || _loc3_)
                  {
                     §§push(ServerResConst.RESOURCE_REALCURRENCY);
                     if(!_loc3_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(!(_loc3_ && _loc3_))
                           {
                              dispatchEvent(new Event(OPEN_CURRENCY_REAL,true,true));
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(this._selectedItem);
                        }
                        addr135:
                     }
                     addr111:
                     if(§§pop() == §§pop())
                     {
                        if(_loc2_)
                        {
                           dispatchEvent(new Event(OPEN_CURRENCY_VIRTUAL,true,true));
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr135);
                  }
                  addr109:
                  §§goto(addr111);
                  §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
               }
               §§goto(addr109);
               §§push(§§pop().currencyType);
            }
            else
            {
               this._selectedItem = this._data.improvementPacks[this.itemList.selectedIndex];
               if(_loc2_ || Boolean(param1))
               {
                  if(this.buyButton.showPlus)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr60);
                     }
                  }
                  else
                  {
                     dispatchEvent(new Event(BUY_PACK,true,true));
                  }
               }
            }
            return;
         }
         §§goto(addr135);
      }
      
      private function selectItem(param1:int) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param1))
         {
            §§push(this._data == null);
            if(_loc4_)
            {
               §§push(§§pop());
               if(!_loc5_)
               {
                  if(!§§pop())
                  {
                     if(_loc4_)
                     {
                        §§pop();
                        if(_loc4_ || _loc3_)
                        {
                        }
                        addr88:
                        this._selectedIndex = param1;
                        var _loc2_:ImprovementBoosterpackVo = (this.itemList.dataProvider[param1] as ImprovementStoreListVo).improvementPack;
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           if(_loc2_.currencyType == ServerResConst.RESOURCE_REALCURRENCY)
                           {
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(this.itemBackground);
                                 if(!(_loc5_ && _loc3_))
                                 {
                                    §§push("improvement_shop_item_background_big_yellow");
                                    if(_loc4_)
                                    {
                                       §§pop().dynaBmpSourceName = §§pop();
                                       if(!_loc5_)
                                       {
                                          §§push(this.specialIcon);
                                          if(!_loc5_)
                                          {
                                             §§push(this.specialIcon);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§push(true);
                                                if(_loc4_)
                                                {
                                                   addr210:
                                                   §§push(§§pop());
                                                   if(!_loc5_)
                                                   {
                                                      var _loc3_:* = §§pop();
                                                      if(!(_loc5_ && _loc3_))
                                                      {
                                                         §§pop().includeInLayout = §§pop();
                                                         if(_loc4_ || Boolean(param1))
                                                         {
                                                            §§push(_loc3_);
                                                            if(_loc4_ || Boolean(param1))
                                                            {
                                                               if(_loc4_ || Boolean(param1))
                                                               {
                                                                  §§pop().visible = §§pop();
                                                                  if(_loc4_)
                                                                  {
                                                                     addr216:
                                                                     §§push(this.itemIcon);
                                                                     §§push("improvementPack_");
                                                                     if(!_loc5_)
                                                                     {
                                                                        §§push(§§pop() + _loc2_.gfxId);
                                                                     }
                                                                     §§pop().dynaBmpSourceName = §§pop();
                                                                     if(_loc5_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr290:
                                                                  §§push(this.buyButton);
                                                                  if(!_loc5_)
                                                                  {
                                                                     §§push(Math.abs(_loc2_.defaultCostAmount) + "");
                                                                     if(_loc4_)
                                                                     {
                                                                        §§pop().label = §§pop();
                                                                        if(_loc4_ || Boolean(this))
                                                                        {
                                                                        }
                                                                     }
                                                                     addr345:
                                                                     §§pop().imageNameRight = §§pop();
                                                                     if(_loc4_ || _loc3_)
                                                                     {
                                                                     }
                                                                     addr379:
                                                                     this.buyButton.priceToConfirm = Math.abs(_loc2_.defaultCostAmount);
                                                                     addr384:
                                                                     return;
                                                                     addr377:
                                                                     addr343:
                                                                  }
                                                                  §§pop().useConfirmation = _loc2_.currencyType == ServerResConst.RESOURCE_REALCURRENCY;
                                                                  addr364:
                                                                  if(!(_loc5_ && Boolean(param1)))
                                                                  {
                                                                     §§goto(addr377);
                                                                  }
                                                                  §§goto(addr384);
                                                               }
                                                               addr227:
                                                               §§push(this.itemNameLabel);
                                                               §§push(LocaUtils);
                                                               §§push("rcl.booklayer.hipStore");
                                                               §§push("rcl.booklayer.hipStore.itemLabel.");
                                                               if(!(_loc5_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(§§pop() + _loc2_.locaId);
                                                               }
                                                               §§pop().text = §§pop().getString(§§pop(),§§pop());
                                                               if(_loc4_)
                                                               {
                                                                  §§push(this.itemDescriptionLabel);
                                                                  §§push(LocaUtils);
                                                                  §§push("rcl.booklayer.hipStore");
                                                                  §§push("rcl.booklayer.hipStore.itemContentLabel.");
                                                                  if(_loc4_ || Boolean(this))
                                                                  {
                                                                     §§push(§§pop() + _loc2_.locaId);
                                                                  }
                                                                  §§pop().text = §§pop().getString(§§pop(),§§pop());
                                                                  if(_loc5_ && Boolean(param1))
                                                                  {
                                                                  }
                                                                  §§goto(addr384);
                                                               }
                                                            }
                                                            addr213:
                                                            §§pop().visible = §§pop();
                                                            if(!_loc5_)
                                                            {
                                                               §§goto(addr216);
                                                            }
                                                            §§goto(addr227);
                                                         }
                                                         addr212:
                                                         §§goto(addr213);
                                                      }
                                                      addr211:
                                                      §§goto(addr212);
                                                      §§push(_loc3_);
                                                   }
                                                   §§pop().includeInLayout = §§pop();
                                                   §§goto(addr211);
                                                }
                                                addr209:
                                                _loc3_ = §§pop();
                                                §§goto(addr210);
                                             }
                                             addr208:
                                             §§goto(addr209);
                                             §§push(§§pop());
                                          }
                                          else
                                          {
                                             addr205:
                                             §§push(this.specialIcon);
                                          }
                                          §§goto(addr208);
                                          §§push(false);
                                       }
                                       §§push(this.buyButton);
                                       if(_loc4_)
                                       {
                                          §§goto(addr364);
                                       }
                                       §§goto(addr379);
                                    }
                                    addr270:
                                    §§push(this.buyButton);
                                    if(_loc4_)
                                    {
                                       §§push(this.getBuyButtonState(_loc2_));
                                       if(_loc4_)
                                       {
                                          §§push(!§§pop());
                                          if(_loc4_)
                                          {
                                             §§pop().showPlus = §§pop();
                                             if(_loc4_ || Boolean(_loc2_))
                                             {
                                                §§goto(addr290);
                                             }
                                             §§goto(addr379);
                                          }
                                       }
                                       §§goto(addr290);
                                    }
                                    §§push(_loc2_.currencyType);
                                    if(_loc4_)
                                    {
                                       §§push(ServerResConst.RESOURCE_REALCURRENCY);
                                       if(!(_loc5_ && Boolean(_loc2_)))
                                       {
                                          if(§§pop() == §§pop())
                                          {
                                             if(!(_loc5_ && Boolean(this)))
                                             {
                                                addr335:
                                                §§push("layer_rc_icon");
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§goto(addr343);
                                                }
                                             }
                                             §§goto(addr290);
                                          }
                                          else
                                          {
                                             §§push("layer_cc_icon");
                                          }
                                          §§goto(addr345);
                                       }
                                    }
                                    §§goto(addr290);
                                 }
                                 addr200:
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc5_)
                                 {
                                 }
                                 §§goto(addr270);
                              }
                              §§goto(addr205);
                              §§push(this.specialIcon);
                           }
                           else
                           {
                              §§push(this.itemBackground);
                           }
                           §§goto(addr200);
                           §§push("improvement_shop_item_background_big_blue");
                        }
                        §§push(this.buyButton);
                        if(!_loc5_)
                        {
                           §§goto(addr270);
                        }
                        §§goto(addr335);
                     }
                  }
                  addr47:
                  §§push(§§pop());
               }
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                  }
               }
               addr60:
               if(§§pop())
               {
                  if(_loc4_ || _loc3_)
                  {
                     addr68:
                     this.buyButton.enabled = false;
                     if(_loc5_ && _loc3_)
                     {
                        §§goto(addr88);
                     }
                  }
                  return;
               }
               this.itemList.selectedIndex = param1;
               if(!_loc5_)
               {
                  §§goto(addr88);
               }
               §§goto(addr88);
            }
            §§pop();
            if(!_loc5_)
            {
               addr55:
               §§goto(addr60);
               §§push(param1 >= this.itemList.dataProvider.length);
            }
            §§goto(addr68);
         }
         §§push(param1);
         if(!_loc5_)
         {
            §§push(§§pop() < 0);
            if(!_loc5_)
            {
               §§goto(addr47);
            }
            §§goto(addr60);
         }
         §§goto(addr55);
      }
      
      private function itemList_changeHandler(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.selectItem(param1.newIndex);
         }
      }
      
      public function get selectedItem() : ImprovementBoosterpackVo
      {
         return this._selectedItem;
      }
      
      public function enableBuyButton(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._overrideBuyButton = param1;
            if(_loc3_)
            {
            }
            §§goto(addr25);
         }
         this.selectItem(this._selectedIndex);
         addr25:
      }
      
      private function getBuyButtonState(param1:ImprovementBoosterpackVo) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._overrideBuyButton);
            if(_loc2_)
            {
               §§push(§§pop());
               if(_loc3_)
               {
               }
               addr38:
               §§pop();
               if(_loc2_ || Boolean(this))
               {
               }
               §§push(this._data);
               if(_loc2_)
               {
                  §§goto(addr71);
               }
               else
               {
                  addr69:
                  §§push(§§pop().virtualCurrency);
               }
               addr71:
               §§push(§§pop().realCurrency);
               if(_loc2_)
               {
                  §§push(§§pop());
               }
               return §§pop() >= Math.abs(param1.defaultCostAmount);
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr38);
               }
            }
            §§goto(addr71);
         }
         if(param1.currencyType == ServerResConst.RESOURCE_REALCURRENCY)
         {
            §§goto(addr38);
         }
         else
         {
            §§push(this._data);
         }
         §§goto(addr69);
      }
      
      private function _ImprovementStoreDataGrid_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 675;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr139);
         }
         _loc1_.top = -11;
         if(_loc2_ || _loc3_)
         {
            _loc1_.paddingLeft = 14;
            if(!_loc3_)
            {
               _loc1_.paddingRight = 6;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.gap = 0;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc2_)
                        {
                           _loc1_.horizontalAlign = "center";
                           if(_loc2_)
                           {
                              _loc1_.horizontalCenter = 0;
                              if(_loc3_ && Boolean(_loc1_))
                              {
                              }
                           }
                           addr136:
                           _loc1_.document = this;
                        }
                     }
                  }
                  addr126:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        §§goto(addr136);
                     }
                  }
               }
               _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_VGroup2_c(),this._ImprovementStoreDataGrid_HGroup1_c(),this._ImprovementStoreDataGrid_Group5_c(),this._ImprovementStoreDataGrid_Group6_c()];
               if(!_loc3_)
               {
                  §§goto(addr126);
               }
            }
         }
         addr139:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.height = 35;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_LocaLabel1_i()];
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.styleName = "flavorText";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.maxWidth = 675;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.setStyle("textAlign","center");
                     if(_loc2_)
                     {
                     }
                     addr84:
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        addr94:
                        this.storeFlavourText = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr105);
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr84);
                  }
               }
               §§goto(addr94);
            }
            BindingManager.executeBindings(this,"storeFlavourText",this.storeFlavourText);
            addr105:
            return _loc1_;
         }
         _loc1_.id = "storeFlavourText";
         if(_loc2_)
         {
            §§goto(addr67);
         }
         §§goto(addr94);
      }
      
      private function _ImprovementStoreDataGrid_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.height = 195;
            if(_loc3_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_Group2_c(),this._ImprovementStoreDataGrid_Group3_c()];
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr53);
         }
         addr53:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 202;
            if(_loc2_)
            {
               _loc1_.height = 195;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_BriskImageDynaLib1_i(),this._ImprovementStoreDataGrid_BriskImageDynaLib2_i(),this._ImprovementStoreDataGrid_BriskImageDynaLib3_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 202;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 188;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(!_loc2_)
                  {
                     _loc1_.id = "itemBackground";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr100);
                  }
               }
               §§goto(addr67);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr67:
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                     addr84:
                     this.itemBackground = _loc1_;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr100);
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"itemBackground",this.itemBackground);
         addr100:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_improvementStore";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = -4;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.id = "itemIcon";
                     if(_loc2_)
                     {
                     }
                  }
                  addr79:
                  this.itemIcon = _loc1_;
                  if(_loc3_)
                  {
                     addr84:
                     BindingManager.executeBindings(this,"itemIcon",this.itemIcon);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr79);
            }
            §§goto(addr84);
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.top = -18;
            if(!_loc3_)
            {
               _loc1_.left = -11;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.dynaBmpSourceName = "improvement_shop_sparkle_big";
                     if(!_loc3_)
                     {
                        _loc1_.visible = false;
                        if(!_loc3_)
                        {
                           _loc1_.includeInLayout = false;
                           if(_loc2_)
                           {
                           }
                        }
                        addr83:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     _loc1_.id = "specialIcon";
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr88);
         }
         BindingManager.executeBindings(this,"specialIcon",this.specialIcon);
         addr88:
         this.specialIcon = _loc1_;
         if(_loc2_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_VScaleThreeComponent1_c(),this._ImprovementStoreDataGrid_VGroup3_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr65);
            }
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_VScaleThreeComponent1_c() : VScaleThreeComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VScaleThreeComponent = new VScaleThreeComponent();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.left = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.width = 472;
                  if(!_loc3_)
                  {
                     _loc1_.height = 188;
                     if(!_loc3_)
                     {
                        _loc1_.dynaLibName = "gui_popups_paperPopup";
                        if(!_loc3_)
                        {
                           _loc1_.dynaBmpSourceNameTop = "improvement_shop_item_description_background_top";
                           if(_loc3_ && _loc2_)
                           {
                           }
                           addr83:
                           _loc1_.dynaBmpSourceNameBottom = "improvement_shop_item_description_background_bottom";
                           if(_loc2_)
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
                  §§goto(addr96);
               }
            }
            _loc1_.document = this;
            §§goto(addr96);
         }
         _loc1_.dynaBmpSourceNameMiddle = "improvement_shop_item_description_background_middle";
         if(!_loc3_)
         {
            §§goto(addr83);
         }
         addr96:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
                  _loc1_.width = 472;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.height = 188;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_Group4_c(),this._ImprovementStoreDataGrid_VGroup4_c(),this._ImprovementStoreDataGrid_MultistateButton1_i()];
               addr76:
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            §§goto(addr112);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc3_)
         {
            _loc1_.paddingBottom = 15;
            if(_loc3_)
            {
            }
            addr112:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _ImprovementStoreDataGrid_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 30;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_Rect1_c(),this._ImprovementStoreDataGrid_HGroup2_c()];
                  if(_loc2_)
                  {
                  }
                  addr62:
                  _loc1_.document = this;
               }
            }
            §§goto(addr65);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr62);
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_)
         {
            _loc1_.left = 10;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 10;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.top = 10;
                  if(_loc3_)
                  {
                     _loc1_.bottomLeftRadiusX = 10;
                     if(!_loc2_)
                     {
                        _loc1_.bottomLeftRadiusY = 30;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        addr92:
                        _loc1_.topLeftRadiusY = 30;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr155);
                  }
                  addr149:
                  _loc1_.fill = this._ImprovementStoreDataGrid_RadialGradient1_c();
                  if(!_loc2_)
                  {
                     §§goto(addr155);
                  }
                  §§goto(addr167);
               }
               _loc1_.bottomRightRadiusX = 10;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.bottomRightRadiusY = 30;
                  if(!_loc2_)
                  {
                     _loc1_.topLeftRadiusX = 10;
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr167);
                  }
                  addr107:
                  _loc1_.topRightRadiusY = 30;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr137);
                  }
                  §§goto(addr149);
               }
               §§goto(addr92);
            }
            _loc1_.minHeight = 35;
            if(!(_loc2_ && _loc2_))
            {
               addr137:
               _loc1_.maxHeight = 35;
               if(_loc3_)
               {
               }
               §§goto(addr155);
            }
            §§goto(addr167);
         }
         _loc1_.topRightRadiusX = 10;
         if(!_loc2_)
         {
            §§goto(addr107);
         }
         addr155:
         _loc1_.filters = [this._ImprovementStoreDataGrid_DropShadowFilter1_c()];
         if(!(_loc2_ && _loc3_))
         {
            addr167:
            _loc1_.initialized(this,null);
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.entries = [this._ImprovementStoreDataGrid_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.color = 165328;
            if(!_loc2_)
            {
               _loc1_.ratio = 0.5;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr50);
            }
         }
         _loc1_.alpha = 0.45;
         addr50:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.distance = 0;
            if(_loc2_)
            {
               _loc1_.blurX = 3;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr71);
            }
            §§goto(addr63);
         }
         _loc1_.blurY = 3;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr63:
            _loc1_.color = 165328;
            if(_loc2_)
            {
               addr68:
               _loc1_.alpha = 0.45;
            }
            addr71:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _ImprovementStoreDataGrid_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.paddingLeft = 18;
               if(!_loc3_)
               {
                  _loc1_.paddingRight = 18;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr78);
               }
            }
            _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_LocaLabel2_i()];
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr75:
               _loc1_.document = this;
               §§goto(addr78);
            }
         }
         addr78:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "StatusBarStylePadding";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.maxWidth = 450;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.maxDisplayedLines = 1;
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.setStyle("fontSize",13);
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.setStyle("paddingTop",24);
                           if(_loc3_ && _loc2_)
                           {
                           }
                           addr116:
                           this.itemNameLabel = _loc1_;
                           if(_loc2_ || _loc3_)
                           {
                              addr126:
                              BindingManager.executeBindings(this,"itemNameLabel",this.itemNameLabel);
                           }
                        }
                     }
                  }
                  addr89:
                  _loc1_.id = "itemNameLabel";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr116);
               }
               §§goto(addr132);
            }
            _loc1_.setStyle("textAlign","center");
            if(_loc2_)
            {
               §§goto(addr89);
            }
            §§goto(addr126);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               addr132:
               return _loc1_;
            }
            §§goto(addr126);
         }
         §§goto(addr116);
      }
      
      private function _ImprovementStoreDataGrid_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.paddingTop = 17;
                  if(_loc2_)
                  {
                  }
                  addr52:
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_LocaLabel3_i()];
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               addr81:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            §§goto(addr52);
         }
         §§goto(addr81);
      }
      
      private function _ImprovementStoreDataGrid_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.maxDisplayedLines = 3;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.maxWidth = 450;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "improvementStoreDescription";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr121);
               }
               _loc1_.setStyle("textAlign","center");
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "itemDescriptionLabel";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr115:
                        BindingManager.executeBindings(this,"itemDescriptionLabel",this.itemDescriptionLabel);
                     }
                     addr105:
                     this.itemDescriptionLabel = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§goto(addr115);
                     }
                  }
               }
               addr121:
               return _loc1_;
            }
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr105);
         }
         §§goto(addr115);
      }
      
      private function _ImprovementStoreDataGrid_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.imageNameRight = "layer_rc_icon";
            if(!_loc3_)
            {
               _loc1_.libNameRight = "gui_resources_icons";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 180;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr105);
               }
               addr88:
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr105);
            }
            §§goto(addr115);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.addEventListener("click",this.__buyButton_click);
            if(_loc2_)
            {
               _loc1_.id = "buyButton";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr115:
                     BindingManager.executeBindings(this,"buyButton",this.buyButton);
                     §§goto(addr105);
                  }
               }
            }
            §§goto(addr88);
         }
         addr105:
         this.buyButton = _loc1_;
         if(_loc2_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      public function __buyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleButtonClicked(param1);
         }
      }
      
      private function _ImprovementStoreDataGrid_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.top = 10;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_Rect2_c(),this._ImprovementStoreDataGrid_HGroup3_c()];
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr78:
                  _loc1_.document = this;
               }
               §§goto(addr81);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr78);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_Rect2_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.right = -12;
            if(_loc3_)
            {
            }
            addr131:
            _loc1_.fill = this._ImprovementStoreDataGrid_RadialGradient2_c();
            if(_loc2_ || _loc3_)
            {
               _loc1_.filters = [this._ImprovementStoreDataGrid_DropShadowFilter2_c()];
               if(!(_loc3_ && Boolean(this)))
               {
                  addr161:
                  _loc1_.initialized(this,null);
               }
            }
            §§goto(addr165);
         }
         _loc1_.left = -10;
         if(!_loc3_)
         {
            _loc1_.top = -1;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.bottomLeftRadiusX = 10;
               if(_loc3_)
               {
               }
               §§goto(addr165);
            }
            _loc1_.bottomLeftRadiusY = 30;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.bottomRightRadiusX = 10;
               if(!_loc3_)
               {
                  _loc1_.bottomRightRadiusY = 30;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.topLeftRadiusX = 10;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.topLeftRadiusY = 30;
                        if(_loc3_)
                        {
                        }
                        addr165:
                        return _loc1_;
                     }
                  }
               }
               §§goto(addr131);
            }
            _loc1_.topRightRadiusX = 10;
            if(_loc3_ && _loc3_)
            {
            }
            addr106:
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.minHeight = 24;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.maxHeight = 24;
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr131);
         }
         _loc1_.topRightRadiusY = 30;
         if(!_loc3_)
         {
            §§goto(addr106);
         }
         §§goto(addr161);
      }
      
      private function _ImprovementStoreDataGrid_RadialGradient2_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.entries = [this._ImprovementStoreDataGrid_GradientEntry2_c()];
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_GradientEntry2_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.color = 165328;
            if(_loc2_ || _loc3_)
            {
               _loc1_.ratio = 0.5;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.alpha = 0.45;
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_DropShadowFilter2_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.distance = 0;
            if(!_loc3_)
            {
               _loc1_.blurX = 3;
               if(_loc3_ && _loc3_)
               {
               }
            }
            _loc1_.blurY = 3;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.color = 165328;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr68);
         }
         addr68:
         _loc1_.alpha = 0.45;
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 25;
               if(!_loc3_)
               {
                  _loc1_.top = -4;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.paddingLeft = 18;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  _loc1_.paddingRight = 18;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_LocaLabel4_i()];
                     if(_loc2_)
                     {
                     }
                     addr90:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr93);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr90);
            }
         }
         addr93:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "StatusBarStylePadding";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.setStyle("paddingTop",11);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.setStyle("textAlign","center");
                        if(_loc2_ && _loc3_)
                        {
                        }
                        addr101:
                        this.availableItemsHeadlineLabel = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.id = "availableItemsHeadlineLabel";
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr112);
            }
            §§goto(addr106);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc2_ && _loc2_)
               {
               }
            }
            addr106:
            BindingManager.executeBindings(this,"availableItemsHeadlineLabel",this.availableItemsHeadlineLabel);
            addr112:
            return _loc1_;
         }
         §§goto(addr101);
      }
      
      private function _ImprovementStoreDataGrid_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._ImprovementStoreDataGrid_List1_i(),this._ImprovementStoreDataGrid_UiInfolayerAlignmentLine1_i()];
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr61);
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr58:
               _loc1_.document = this;
               §§goto(addr61);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.itemRenderer = this._ImprovementStoreDataGrid_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.height = 95;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr71);
            }
            §§goto(addr59);
         }
         _loc1_.setStyle("skinClass",ImprovementStoreListSkin);
         if(_loc3_)
         {
            addr59:
            _loc1_.addEventListener("change",this.__itemList_change);
            if(_loc3_ || _loc3_)
            {
               §§goto(addr71);
            }
            addr71:
            _loc1_.id = "itemList";
            if(!_loc2_)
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
                  §§goto(addr104);
               }
            }
            this.itemList = _loc1_;
            if(_loc3_)
            {
               BindingManager.executeBindings(this,"itemList",this.itemList);
            }
            §§goto(addr104);
         }
         addr104:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.generator = ImprovementStoreItemRenderer;
         }
         return _loc1_;
      }
      
      public function __itemList_change(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.itemList_changeHandler(param1);
         }
      }
      
      private function _ImprovementStoreDataGrid_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.left = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.right = 0;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.lineId = 3;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr93:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  addr98:
                  this.uiInfolayerAlignmentLine = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr114);
            }
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr93);
                  }
               }
               §§goto(addr98);
            }
         }
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         addr114:
         return _loc1_;
      }
      
      private function _ImprovementStoreDataGrid_FeatureLockedScreen1_i() : FeatureLockedScreen
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FeatureLockedScreen = new FeatureLockedScreen();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.visible = false;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_)
                     {
                     }
                     addr76:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           addr88:
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           §§goto(addr109);
                        }
                     }
                  }
                  this.lockedScreen = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr109);
               }
            }
            BindingManager.executeBindings(this,"lockedScreen",this.lockedScreen);
            addr109:
            return _loc1_;
         }
         _loc1_.id = "lockedScreen";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr76);
         }
         §§goto(addr88);
      }
      
      public function ___ImprovementStoreDataGrid_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _ImprovementStoreDataGrid_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               addr70:
               return §§pop().§§slot[1];
               addr69:
            }
            addr68:
            §§goto(addr69);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc2_))
         {
            §§pop()[0] = new Binding(this,function():uint
            {
               return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
            },null,"uiInfolayerAlignmentLine.alignment");
            §§goto(addr68);
         }
         §§goto(addr70);
      }
      
      [Bindable(event="propertyChange")]
      public function get availableItemsHeadlineLabel() : LocaLabel
      {
         return this._724833207availableItemsHeadlineLabel;
      }
      
      public function set availableItemsHeadlineLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._724833207availableItemsHeadlineLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._724833207availableItemsHeadlineLabel = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"availableItemsHeadlineLabel",_loc2_,param1));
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
      public function get buyButton() : MultistateButton
      {
         return this._1271589544buyButton;
      }
      
      public function set buyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1271589544buyButton;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1271589544buyButton = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyButton",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemBackground() : BriskImageDynaLib
      {
         return this._1295462561itemBackground;
      }
      
      public function set itemBackground(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1295462561itemBackground;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1295462561itemBackground = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemBackground",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemDescriptionLabel() : LocaLabel
      {
         return this._56713611itemDescriptionLabel;
      }
      
      public function set itemDescriptionLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._56713611itemDescriptionLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._56713611itemDescriptionLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemDescriptionLabel",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemIcon() : BriskImageDynaLib
      {
         return this._1177184812itemIcon;
      }
      
      public function set itemIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1177184812itemIcon;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1177184812itemIcon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemIcon",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemList() : List
      {
         return this._1177280081itemList;
      }
      
      public function set itemList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1177280081itemList;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1177280081itemList = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemNameLabel() : LocaLabel
      {
         return this._777691818itemNameLabel;
      }
      
      public function set itemNameLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._777691818itemNameLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._777691818itemNameLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemNameLabel",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get lockedScreen() : FeatureLockedScreen
      {
         return this._2016210966lockedScreen;
      }
      
      public function set lockedScreen(param1:FeatureLockedScreen) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2016210966lockedScreen;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockedScreen",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._2016210966lockedScreen = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get specialIcon() : BriskImageDynaLib
      {
         return this._872747822specialIcon;
      }
      
      public function set specialIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._872747822specialIcon;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr78);
         }
         this._872747822specialIcon = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialIcon",_loc2_,param1));
               }
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get storeFlavourText() : LocaLabel
      {
         return this._843932899storeFlavourText;
      }
      
      public function set storeFlavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._843932899storeFlavourText;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._843932899storeFlavourText = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"storeFlavourText",_loc2_,param1));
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
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(!_loc3_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
         addr63:
      }
   }
}

