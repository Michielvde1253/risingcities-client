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
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.common.vo.RewardImprovementItemComponentVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementStoreAnimationLayerVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.ExternalScrollableList;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.VScaleThreeComponent;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.skins.ImprovementStoreRewardSkinClass;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class ImprovementStoreAnimationGrid extends Group implements IBindingClient
   {
      public static const SKIP_ANIMATION:String = "SKIP_ANIMATION";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || ImprovementStoreAnimationGrid)
      {
         SKIP_ANIMATION = "SKIP_ANIMATION";
      }
      
      private var _1351490918buyAgainLabel:LocaLabel;
      
      private var _1271589544buyButton:MultistateButton;
      
      private var _874936911itemAnimation:BriskMCDynaLib;
      
      private var _1295462561itemBackground:BriskImageDynaLib;
      
      private var _1177184812itemIcon:BriskImageDynaLib;
      
      private var _1177280081itemList:ExternalScrollableList;
      
      private var _865758629pageLabel:LocaLabel;
      
      private var _872747822specialIcon:BriskImageDynaLib;
      
      private var _843932899storeFlavourText:LocaLabel;
      
      private var _1364472877uiInfolayerAlignmentLineBottom:UiInfolayerAlignmentLine;
      
      private var _1457442643uiInfolayerAlignmentLineTop:UiInfolayerAlignmentLine;
      
      private var _1429398013yourRewardsLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ImprovementStoreAnimationLayerVo;
      
      private var _isDirty:Boolean;
      
      private var _hasEnoughResources:Boolean;
      
      private var _itemAnimationClip:BitmapClip;
      
      private var _autoStartItemAnimation:Boolean;
      
      private var _currentPage:int;
      
      private var _showingBuyButton:Boolean;
      
      private var _resourcesChanged:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementStoreAnimationGrid()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(!_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc4_)
               {
                  addr105:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(_loc3_ || _loc3_)
                  {
                     addr115:
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc3_ || _loc2_)
                        {
                           addr128:
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc3_)
                              {
                                 addr133:
                                 §§push(§§newactivation());
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                                 addr260:
                                 §§pop().§§slot[4] = 0;
                                 addr263:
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
                                                if(_loc4_)
                                                {
                                                   continue loop1;
                                                }
                                                §§push(§§pop().§§slot[4]);
                                                if(!_loc4_)
                                                {
                                                   §§push(uint(§§pop() + 1));
                                                   if(!_loc3_)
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
                                                if(!_loc4_)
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
                           addr170:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ImprovementStoreAnimationGrid[param1];
                           },bindings,watchers);
                           if(_loc3_ || _loc2_)
                           {
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc3_ || _loc3_)
                              {
                                 addr208:
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc3_)
                                 {
                                    addr225:
                                    this.percentWidth = 100;
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr263);
                                 }
                              }
                              addr252:
                              this.addEventListener("creationComplete",this.___ImprovementStoreAnimationGrid_Group1_creationComplete);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr263);
                           }
                           addr240:
                           this.mxmlContent = [this._ImprovementStoreAnimationGrid_VGroup1_c()];
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr252);
                           }
                        }
                        addr230:
                        this.percentHeight = 100;
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr240);
                        }
                        §§goto(addr263);
                     }
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_homeImprovement_improvementStore_ui_components_ImprovementStoreAnimationGridWatcherSetupUtil");
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(!_loc4_)
                        {
                           §§pop().§§slot[5]["init"](null);
                           if(_loc3_)
                           {
                              §§goto(addr170);
                           }
                           §§goto(addr252);
                        }
                        §§goto(addr260);
                     }
                     §§goto(addr170);
                  }
               }
               §§goto(addr260);
               §§push(§§newactivation());
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc2_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && Boolean(this)))
                        {
                           super();
                           if(!(_loc4_ && Boolean(this)))
                           {
                              mx_internal::_document = this;
                              if(_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr260);
                              }
                           }
                           §§goto(addr133);
                        }
                        §§goto(addr115);
                     }
                     §§goto(addr230);
                  }
               }
               §§goto(addr225);
            }
            §§goto(addr128);
         }
         §§pop().§§slot[1] = this._ImprovementStoreAnimationGrid_bindingsSetup();
         if(!_loc4_)
         {
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§goto(addr105);
            }
            §§goto(addr115);
         }
         §§goto(addr208);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            ImprovementStoreAnimationGrid._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr49);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:ImprovementStoreAnimationLayerVo) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:RewardImprovementItemComponentVo = null;
         if(_loc6_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc5_)
               {
                  this._isDirty = true;
                  if(_loc5_)
                  {
                  }
                  addr47:
                  var _loc3_:* = 0;
                  for each(_loc2_ in this._data.rewards)
                  {
                     if(!(_loc5_ && Boolean(this)))
                     {
                        this.itemList.dataProvider.addItem(_loc2_);
                     }
                  }
                  if(_loc6_)
                  {
                     §§push(this.itemIcon);
                     §§push("improvementPack_");
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop() + this._data.boosterpackVo.gfxId);
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                     if(!_loc5_)
                     {
                        if(this._data.boosterpackVo.currencyType == ServerResConst.RESOURCE_REALCURRENCY)
                        {
                           if(_loc6_ || Boolean(this))
                           {
                              §§push(this.itemBackground);
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 §§push("improvement_shop_item_background_big_yellow");
                                 if(!_loc5_)
                                 {
                                    §§pop().dynaBmpSourceName = §§pop();
                                    if(_loc6_)
                                    {
                                    }
                                 }
                              }
                              addr208:
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc6_ || Boolean(param1))
                              {
                                 addr223:
                                 this.specialIcon.includeInLayout = _loc3_ = false;
                                 addr226:
                                 this.specialIcon.visible = _loc3_;
                                 addr216:
                                 if(_loc6_)
                                 {
                                 }
                              }
                           }
                           addr229:
                           invalidateProperties();
                        }
                        else
                        {
                           §§push(this.itemBackground);
                        }
                        §§goto(addr208);
                        §§push("improvement_shop_item_background_big_blue");
                     }
                  }
                  §§push(this.specialIcon);
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(this.specialIcon);
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(true);
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(§§pop());
                           if(_loc6_)
                           {
                              _loc3_ = §§pop();
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 §§pop().includeInLayout = §§pop();
                                 if(!(_loc5_ && _loc3_))
                                 {
                                    §§push(_loc3_);
                                    if(_loc6_)
                                    {
                                       if(_loc6_ || Boolean(_loc2_))
                                       {
                                          §§pop().visible = §§pop();
                                          if(!(_loc5_ && _loc3_))
                                          {
                                             §§goto(addr229);
                                          }
                                          else
                                          {
                                             §§goto(addr216);
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr226);
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr223);
               }
               this._data = param1;
               if(_loc5_ && Boolean(_loc2_))
               {
               }
               §§goto(addr47);
            }
            return;
         }
         this.itemList.dataProvider = new ArrayCollection();
         §§goto(addr47);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(!(_loc3_ && _loc3_))
            {
               §§push(this._data);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     §§push(§§pop());
                     if(!(_loc3_ && _loc2_))
                     {
                        if(§§pop())
                        {
                           if(!_loc3_)
                           {
                              §§pop();
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§push(this._isDirty);
                                 if(!_loc3_)
                                 {
                                    §§push(§§pop());
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    addr174:
                                    §§pop();
                                    if(_loc2_)
                                    {
                                       addr177:
                                       §§push(this._resourcesChanged);
                                       if(_loc3_ && _loc1_)
                                       {
                                       }
                                    }
                                    §§goto(addr226);
                                 }
                                 addr189:
                                 if(§§pop())
                                 {
                                    if(_loc2_ || _loc2_)
                                    {
                                    }
                                    addr214:
                                    if(this._showingBuyButton)
                                    {
                                       if(_loc2_ || _loc2_)
                                       {
                                          addr224:
                                          this.ShowBuyButton();
                                       }
                                    }
                                 }
                                 §§goto(addr226);
                              }
                              addr160:
                              §§push(this._data);
                           }
                        }
                        if(§§pop())
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              this._isDirty = false;
                              if(_loc2_ || _loc3_)
                              {
                                 §§push(this.itemAnimation);
                                 if(!_loc3_)
                                 {
                                    var _loc1_:Boolean;
                                    this.itemAnimation.includeInLayout = _loc1_ = false;
                                    §§pop().visible = _loc1_;
                                    if(!(_loc3_ && _loc1_))
                                    {
                                       this._autoStartItemAnimation = false;
                                       if(_loc2_)
                                       {
                                          §§push(this.itemAnimation);
                                          if(_loc2_ || _loc2_)
                                          {
                                          }
                                          addr140:
                                          §§push("improvementStore_pack_");
                                          if(_loc2_)
                                          {
                                             §§push(§§pop() + this._data.boosterpackVo.gfxId);
                                          }
                                          §§pop().dynaMCSourceName = §§pop();
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr214);
                                       }
                                       this.ShowBuyButton();
                                       if(_loc2_ || _loc1_)
                                       {
                                       }
                                       §§goto(addr224);
                                    }
                                 }
                                 §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onItemAnimationLoaded);
                                 if(_loc3_)
                                 {
                                 }
                                 addr226:
                                 return;
                              }
                              §§goto(addr177);
                           }
                        }
                        §§goto(addr160);
                     }
                     addr166:
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr174);
                        }
                     }
                     §§goto(addr189);
                  }
                  addr186:
                  §§push(§§pop());
                  if(!_loc3_)
                  {
                     §§goto(addr189);
                  }
                  §§goto(addr214);
               }
               §§push(§§pop());
               if(_loc2_)
               {
                  §§goto(addr166);
                  §§push(§§pop());
               }
               §§goto(addr186);
            }
            this._resourcesChanged = false;
            if(_loc2_ || _loc1_)
            {
               §§goto(addr214);
            }
            §§goto(addr224);
         }
         §§goto(addr140);
         §§push(this.itemAnimation);
      }
      
      private function handleBuy(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this.buyButton.showPlus)
            {
               if(_loc2_)
               {
               }
               dispatchEvent(new Event(ImprovementStoreDataGrid.OPEN_CURRENCY_VIRTUAL,true,true));
               addr91:
               if(!(_loc2_ && _loc3_))
               {
                  addr113:
               }
            }
            else
            {
               dispatchEvent(new Event(ImprovementStoreDataGrid.BUY_PACK,true,true));
            }
            §§goto(addr122);
         }
         §§push(this._data);
         if(_loc3_ || Boolean(this))
         {
            addr85:
            §§push(§§pop().boosterpackVo);
            if(!_loc2_)
            {
               §§push(§§pop().currencyType);
               if(_loc3_ || _loc3_)
               {
                  §§push(ServerResConst.RESOURCE_REALCURRENCY);
                  if(_loc3_ || Boolean(this))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc3_ || _loc2_)
                        {
                           dispatchEvent(new Event(ImprovementStoreDataGrid.OPEN_CURRENCY_REAL,true,true));
                           if(_loc2_ && _loc2_)
                           {
                              §§goto(addr91);
                           }
                        }
                        addr122:
                        return;
                     }
                     §§push(this._data);
                     §§goto(addr113);
                  }
                  addr88:
                  if(§§pop() == §§pop())
                  {
                     if(_loc3_)
                     {
                        §§goto(addr91);
                     }
                  }
                  §§goto(addr113);
               }
               addr86:
               §§goto(addr88);
               §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
            }
            §§goto(addr86);
            §§push(§§pop().currencyType);
         }
         §§goto(addr85);
         §§push(§§pop().boosterpackVo);
      }
      
      private function handleSkip(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            dispatchEvent(new Event(SKIP_ANIMATION,true));
         }
      }
      
      public function ShowBuyButton() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.buyButton);
            if(!_loc3_)
            {
               if(§§pop().hasEventListener(MouseEvent.CLICK))
               {
                  if(_loc2_)
                  {
                     §§push(this.buyButton);
                     if(_loc2_ || _loc1_)
                     {
                     }
                     §§goto(addr142);
                  }
                  addr179:
                  §§push(this.buyButton);
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr188);
                  }
                  §§goto(addr217);
               }
               §§goto(addr41);
            }
            §§pop().removeEventListener(MouseEvent.CLICK,this.handleSkip);
            if(!_loc3_)
            {
               addr41:
               this._showingBuyButton = true;
               if(_loc2_ || Boolean(this))
               {
                  this.buyAgainLabel.text = LocaUtils.getString("rcl.booklayer.hipStore","rcl.booklayer.hipStore.buyAgain");
                  if(_loc3_)
                  {
                  }
                  addr89:
                  §§push(this.buyButton);
                  if(!_loc3_)
                  {
                     §§push(this._data);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(§§pop().boosterpackVo);
                        if(!_loc3_)
                        {
                           §§push(§§pop().currencyType);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(ServerResConst.RESOURCE_REALCURRENCY);
                              if(_loc2_)
                              {
                                 addr125:
                                 §§pop().useConfirmation = §§pop() == §§pop();
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    §§push(this.buyButton);
                                    if(_loc2_ || _loc2_)
                                    {
                                       §§goto(addr142);
                                    }
                                    §§goto(addr217);
                                 }
                                 §§goto(addr179);
                              }
                              §§goto(addr166);
                           }
                           §§goto(addr164);
                        }
                        §§goto(addr163);
                     }
                     §§goto(addr162);
                  }
                  §§goto(addr169);
               }
               addr142:
               §§pop().priceToConfirm = Math.abs(this._data.boosterpackVo.defaultCostAmount);
               if(_loc2_)
               {
                  addr151:
                  §§push(this.buyButton);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr166:
                     addr164:
                     addr163:
                     addr162:
                     if(this._data.boosterpackVo.currencyType == ServerResConst.RESOURCE_REALCURRENCY)
                     {
                        addr188:
                        if(_loc2_)
                        {
                           addr169:
                           §§push("layer_rc_icon");
                           if(_loc2_)
                           {
                           }
                           addr176:
                           §§pop().imageNameRight = §§pop();
                           if(_loc3_)
                           {
                           }
                           addr206:
                           §§push(this.buyButton);
                           if(!_loc3_)
                           {
                              addr217:
                              §§push(Math.abs(this._data.boosterpackVo.defaultCostAmount) + "");
                           }
                        }
                        §§pop().iconRight.visible = this.buyButton.iconRight.includeInLayout = true;
                        if(_loc2_ || _loc3_)
                        {
                           §§goto(addr206);
                        }
                        addr233:
                        §§push(this.buyButton);
                     }
                     else
                     {
                        §§push("layer_cc_icon");
                        if(!_loc3_)
                        {
                           §§goto(addr176);
                        }
                     }
                     §§pop().label = §§pop();
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr233);
                     }
                  }
                  §§pop().addEventListener(MouseEvent.CLICK,this.handleBuy);
               }
               return;
            }
            §§goto(addr151);
         }
         §§push(this.buyButton);
         if(!(_loc3_ && _loc1_))
         {
            §§push(this._hasEnoughResources);
            if(_loc2_ || Boolean(this))
            {
               §§push(!§§pop());
               if(!(_loc3_ && _loc1_))
               {
                  §§pop().showPlus = §§pop();
                  if(!_loc3_)
                  {
                     §§goto(addr89);
                  }
                  §§goto(addr169);
               }
            }
            §§goto(addr125);
         }
         §§goto(addr151);
      }
      
      public function hasEnoughResources(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._resourcesChanged = true;
            if(!(_loc2_ && param1))
            {
               this._hasEnoughResources = param1;
               if(_loc3_)
               {
               }
               §§goto(addr45);
            }
         }
         this.commitProperties();
         addr45:
      }
      
      public function enableScrolling(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.itemList.enabled = param1;
         }
      }
      
      public function scrollToNextPage() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            this._currentPage = this.itemList.pageIndex;
            if(!(_loc3_ && Boolean(this)))
            {
               var _loc1_:* = this;
               §§push(_loc1_._currentPage);
               if(!_loc3_)
               {
                  §§push(§§pop() + 1);
               }
               var _loc2_:* = §§pop();
               if(!_loc3_)
               {
                  _loc1_._currentPage = _loc2_;
               }
               if(_loc3_)
               {
               }
               §§goto(addr88);
            }
         }
         this.pageLabel.text = LocaUtils.getString("rcl.booklayer.hipStore","rcl.booklayer.hipStore.page",[this._currentPage + 1,this.itemList.numPages + 1]);
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr88);
         }
         addr88:
         this.itemList.scrollToPage(this._currentPage);
      }
      
      public function get hasNextPage() : Boolean
      {
         return this._currentPage < this.itemList.numPages;
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._currentPage = -1;
            if(_loc2_)
            {
            }
            addr59:
            this.yourRewardsLabel.text = LocaUtils.getString("rcl.booklayer.hipStore","rcl.booklayer.hipStore.rewards.capital");
            §§goto(addr66);
         }
         this.itemList.hscrollerBar.addEventListener(FlexEvent.UPDATE_COMPLETE,this.scrollChangeHandler);
         if(_loc3_ || _loc2_)
         {
            this.storeFlavourText.text = LocaUtils.getString("rcl.booklayer.hipStore","rcl.booklayer.hipStore.flavour");
            if(_loc3_)
            {
            }
            addr66:
            return;
         }
         §§goto(addr59);
      }
      
      private function scrollChangeHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._currentPage != this.itemList.pageIndex)
            {
               if(_loc2_)
               {
                  this._currentPage = this.itemList.pageIndex;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               this.pageLabel.text = LocaUtils.getString("rcl.booklayer.hipStore","rcl.booklayer.hipStore.page",[this._currentPage + 1,this.itemList.numPages + 1]);
            }
         }
      }
      
      private function onItemAnimationLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.itemAnimation.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onItemAnimationLoaded);
            if(!(_loc2_ && _loc3_))
            {
               this._itemAnimationClip = new BitmapClip(this.itemAnimation.movieClip as MovieClip,"improvementStore_pack_" + this._data.boosterpackVo.gfxId,12);
               if(_loc3_ || _loc3_)
               {
                  if(this._autoStartItemAnimation)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr74);
         }
         this.startItemAnimation();
         addr74:
      }
      
      public function startItemAnimation() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._autoStartItemAnimation = true;
            if(_loc2_ || _loc1_)
            {
               §§push(this._itemAnimationClip);
               if(!(_loc3_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        this.itemIcon.visible = false;
                        if(_loc3_)
                        {
                        }
                        addr135:
                        §§push(this._itemAnimationClip);
                     }
                     §§push(this.itemAnimation);
                     if(_loc2_ || _loc2_)
                     {
                        §§pop().removeChildren();
                        if(_loc2_)
                        {
                        }
                        addr107:
                        §§push(this._itemAnimationClip);
                        if(_loc2_ || _loc3_)
                        {
                           §§pop().addEventListener(Event.REMOVED,this.RemoveItemAnimation);
                           if(!(_loc3_ && _loc2_))
                           {
                              §§goto(addr135);
                           }
                        }
                     }
                     addr83:
                     var _loc1_:Boolean;
                     this.itemAnimation.includeInLayout = _loc1_ = true;
                     §§pop().visible = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr135);
                  }
                  §§goto(addr138);
               }
               §§goto(addr137);
            }
            §§push(this._itemAnimationClip);
            if(!(_loc3_ && _loc1_))
            {
               §§pop().removeAfterPlay = true;
               if(!_loc3_)
               {
                  §§goto(addr107);
               }
               §§goto(addr135);
            }
            addr137:
            §§pop().playOnce();
            addr138:
            return;
         }
         §§push(this.itemAnimation);
         if(_loc2_ || _loc2_)
         {
            §§pop().addChild(this._itemAnimationClip);
            if(!_loc3_)
            {
               §§push(this.itemAnimation);
            }
            §§goto(addr107);
         }
         §§goto(addr83);
      }
      
      public function RemoveItemAnimation(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this.itemIcon);
            if(!(_loc4_ && Boolean(param1)))
            {
               §§pop().visible = true;
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr65);
            }
            §§goto(addr42);
         }
         addr42:
         §§push("improvementPackUnwrapped_");
         if(_loc3_)
         {
            §§push(§§pop() + this._data.boosterpackVo.gfxId);
         }
         §§pop().dynaBmpSourceName = §§pop();
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr65);
         }
         addr65:
         this.itemAnimation.visible = this.itemAnimation.includeInLayout = false;
         this.itemIcon;
      }
      
      private function _ImprovementStoreAnimationGrid_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.width = 675;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = -11;
               if(_loc3_)
               {
                  _loc1_.paddingLeft = 14;
                  if(!_loc2_)
                  {
                     _loc1_.paddingRight = 6;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr121);
                  }
               }
               §§goto(addr108);
            }
            addr99:
            _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_VGroup2_c(),this._ImprovementStoreAnimationGrid_HGroup1_c()];
            if(_loc3_)
            {
               §§goto(addr108);
            }
            §§goto(addr118);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "top";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr99);
            }
            addr108:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  addr118:
                  _loc1_.document = this;
               }
            }
            addr121:
            return _loc1_;
         }
         §§goto(addr118);
      }
      
      private function _ImprovementStoreAnimationGrid_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 35;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
         }
         _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_LocaLabel1_i()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.text = "DEV: Some explanation text here";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.maxDisplayedLines = 2;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "flavorText";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.maxWidth = 675;
               if(!_loc3_)
               {
                  §§goto(addr66);
               }
               addr66:
               _loc1_.setStyle("textAlign","center");
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "storeFlavourText";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr115);
                     }
                  }
                  §§goto(addr109);
               }
               this.storeFlavourText = _loc1_;
               if(!_loc3_)
               {
                  addr109:
                  BindingManager.executeBindings(this,"storeFlavourText",this.storeFlavourText);
               }
               §§goto(addr115);
            }
         }
         addr115:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_VGroup3_c(),this._ImprovementStoreAnimationGrid_Group3_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr60);
            }
         }
         _loc1_.document = this;
         addr60:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.gap = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_Group2_c(),this._ImprovementStoreAnimationGrid_VGroup4_c(),this._ImprovementStoreAnimationGrid_MultistateButton1_i()];
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr77);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               addr74:
               _loc1_.document = this;
               §§goto(addr77);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 202;
            if(_loc3_ || _loc3_)
            {
               _loc1_.height = 195;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_BriskImageDynaLib1_i(),this._ImprovementStoreAnimationGrid_BriskImageDynaLib2_i(),this._ImprovementStoreAnimationGrid_BriskMCDynaLib1_i(),this._ImprovementStoreAnimationGrid_BriskImageDynaLib3_i()];
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr85:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.width = 202;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.height = 188;
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "itemBackground";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr66);
               }
               §§goto(addr93);
            }
         }
         addr66:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr99);
         }
         this.itemBackground = _loc1_;
         if(_loc2_)
         {
            addr93:
            BindingManager.executeBindings(this,"itemBackground",this.itemBackground);
         }
         addr99:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_improvementStore";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = -4;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr84:
                  BindingManager.executeBindings(this,"itemIcon",this.itemIcon);
                  §§goto(addr90);
               }
               §§goto(addr74);
            }
            addr79:
            this.itemIcon = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.id = "itemIcon";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr74:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  addr90:
                  return _loc1_;
               }
               §§goto(addr84);
            }
         }
         §§goto(addr79);
      }
      
      private function _ImprovementStoreAnimationGrid_BriskMCDynaLib1_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.left = 101;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.top = 10;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.dynaLibName = "gui_popups_improvementStore";
                  if(!_loc2_)
                  {
                     _loc1_.id = "itemAnimation";
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  addr79:
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr79);
                  }
               }
            }
            this.itemAnimation = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"itemAnimation",this.itemAnimation);
         addr100:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.top = -18;
            if(_loc3_)
            {
               _loc1_.left = -11;
               if(!_loc2_)
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.dynaBmpSourceName = "improvement_shop_sparkle_big";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.visible = false;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        addr77:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr94:
                        this.specialIcon = _loc1_;
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr110);
                     }
                  }
               }
            }
            BindingManager.executeBindings(this,"specialIcon",this.specialIcon);
            addr110:
            return _loc1_;
         }
         _loc1_.includeInLayout = false;
         if(_loc3_)
         {
            _loc1_.id = "specialIcon";
            if(_loc3_)
            {
            }
            §§goto(addr94);
         }
         §§goto(addr77);
      }
      
      private function _ImprovementStoreAnimationGrid_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 55;
            if(!_loc2_)
            {
               _loc1_.paddingTop = 10;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_LocaLabel2_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.text = "";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.maxWidth = 180;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               _loc1_.maxDisplayedLines = 2;
               addr45:
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.styleName = "improvementStoreDescription";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr73);
               }
               _loc1_.setStyle("textAlign","center");
               if(_loc3_)
               {
                  §§goto(addr73);
               }
               §§goto(addr95);
            }
            _loc1_.width = 180;
            if(_loc3_)
            {
               §§goto(addr45);
            }
         }
         this.buyAgainLabel = _loc1_;
         if(_loc3_)
         {
            §§goto(addr105);
         }
         addr73:
         _loc1_.id = "buyAgainLabel";
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr95:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               addr105:
               BindingManager.executeBindings(this,"buyAgainLabel",this.buyAgainLabel);
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.libNameRight = "gui_resources_icons";
            if(_loc3_ || Boolean(this))
            {
            }
            addr89:
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               addr99:
               this.buyButton = _loc1_;
               if(!_loc2_)
               {
                  addr104:
                  BindingManager.executeBindings(this,"buyButton",this.buyButton);
               }
            }
            §§goto(addr110);
         }
         _loc1_.label = "";
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 180;
            if(_loc2_ && _loc3_)
            {
            }
            addr110:
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "buyButton";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr104);
               }
               §§goto(addr99);
            }
         }
         §§goto(addr89);
      }
      
      private function _ImprovementStoreAnimationGrid_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_VScaleThreeComponent1_c(),this._ImprovementStoreAnimationGrid_VGroup5_c()];
            if(_loc2_)
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_VScaleThreeComponent1_c() : VScaleThreeComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VScaleThreeComponent = new VScaleThreeComponent();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.width = 472;
                  if(_loc2_)
                  {
                     _loc1_.height = 315;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.dynaLibName = "gui_popups_paperPopup";
                        if(_loc2_)
                        {
                           _loc1_.dynaBmpSourceNameTop = "improvement_shop_item_description_background_top";
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr101);
                     }
                  }
                  _loc1_.dynaBmpSourceNameMiddle = "improvement_shop_item_description_background_middle";
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            addr98:
            _loc1_.document = this;
            §§goto(addr101);
         }
         _loc1_.dynaBmpSourceNameBottom = "improvement_shop_item_description_background_bottom";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr101:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _ImprovementStoreAnimationGrid_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
                  _loc1_.width = 472;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr56);
               }
            }
            _loc1_.height = 315;
            if(_loc2_)
            {
               addr56:
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
         }
         _loc1_.paddingBottom = 15;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_Group4_c(),this._ImprovementStoreAnimationGrid_Group5_c(),this._ImprovementStoreAnimationGrid_LocaLabel4_i()];
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr99);
         }
         addr94:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr99:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.height = 45;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_Rect1_c(),this._ImprovementStoreAnimationGrid_HGroup2_c()];
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr70);
            }
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.left = 10;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.right = 10;
               if(!_loc2_)
               {
                  _loc1_.top = 10;
                  if(_loc3_)
                  {
                  }
                  addr102:
                  _loc1_.topRightRadiusX = 10;
                  if(_loc3_)
                  {
                     _loc1_.topRightRadiusY = 30;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr161);
                  }
               }
               _loc1_.bottomLeftRadiusX = 10;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.bottomLeftRadiusY = 30;
                  if(_loc2_)
                  {
                  }
                  addr157:
                  _loc1_.initialized(this,null);
                  §§goto(addr161);
               }
               addr122:
               _loc1_.maxHeight = 35;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.fill = this._ImprovementStoreAnimationGrid_RadialGradient1_c();
                  if(!_loc2_)
                  {
                     _loc1_.filters = [this._ImprovementStoreAnimationGrid_DropShadowFilter1_c()];
                     if(_loc2_ && _loc3_)
                     {
                     }
                     §§goto(addr161);
                  }
               }
               §§goto(addr157);
            }
            _loc1_.bottomRightRadiusX = 10;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.bottomRightRadiusY = 30;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.topLeftRadiusX = 10;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr157);
               }
               §§goto(addr122);
            }
            _loc1_.topLeftRadiusY = 30;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr102);
            }
            §§goto(addr161);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.minHeight = 35;
            if(_loc2_)
            {
            }
            addr161:
            return _loc1_;
         }
         §§goto(addr122);
      }
      
      private function _ImprovementStoreAnimationGrid_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(!_loc3_)
         {
            _loc1_.entries = [this._ImprovementStoreAnimationGrid_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_GradientEntry1_c() : GradientEntry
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
               if(_loc3_)
               {
               }
               §§goto(addr45);
            }
         }
         _loc1_.alpha = 0.45;
         addr45:
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.distance = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.blurX = 3;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.blurY = 3;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.color = 165328;
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.alpha = 0.45;
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.paddingLeft = 18;
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
            _loc1_.paddingRight = 18;
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_LocaLabel3_i()];
         if(!_loc2_)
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
      
      private function _ImprovementStoreAnimationGrid_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "StatusBarStylePadding";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr128);
            }
            addr85:
            _loc1_.id = "yourRewardsLabel";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     addr107:
                     _loc1_.document = this;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr122);
               }
            }
            §§goto(addr117);
         }
         _loc1_.maxDisplayedLines = 1;
         if(_loc3_)
         {
            _loc1_.text = "";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.setStyle("fontSize",13);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.setStyle("paddingTop",24);
                  if(!_loc2_)
                  {
                     _loc1_.setStyle("textAlign","center");
                     if(_loc2_)
                     {
                     }
                     addr117:
                     this.yourRewardsLabel = _loc1_;
                     if(!_loc2_)
                     {
                        addr122:
                        BindingManager.executeBindings(this,"yourRewardsLabel",this.yourRewardsLabel);
                        §§goto(addr128);
                     }
                     addr128:
                     return _loc1_;
                  }
                  §§goto(addr85);
               }
            }
            §§goto(addr107);
         }
         §§goto(addr122);
      }
      
      private function _ImprovementStoreAnimationGrid_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._ImprovementStoreAnimationGrid_ExternalScrollableList1_i(),this._ImprovementStoreAnimationGrid_UiInfolayerAlignmentLine1_i(),this._ImprovementStoreAnimationGrid_UiInfolayerAlignmentLine2_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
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
      
      private function _ImprovementStoreAnimationGrid_ExternalScrollableList1_i() : ExternalScrollableList
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ExternalScrollableList = new ExternalScrollableList();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.itemRenderer = this._ImprovementStoreAnimationGrid_ClassFactory1_c();
            if(_loc3_ || _loc2_)
            {
               _loc1_.width = 448;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.height = 240;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr101:
                  this.itemList = _loc1_;
                  if(_loc3_)
                  {
                     addr106:
                     BindingManager.executeBindings(this,"itemList",this.itemList);
                  }
               }
               return _loc1_;
            }
            addr69:
            _loc1_.id = "itemList";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr101);
            }
            §§goto(addr106);
         }
         _loc1_.setStyle("skinClass",ImprovementStoreRewardSkinClass);
         if(_loc3_)
         {
            §§goto(addr69);
         }
         §§goto(addr106);
      }
      
      private function _ImprovementStoreAnimationGrid_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.generator = ImprovementStoreRewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ImprovementStoreAnimationGrid_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_)
         {
            _loc1_.left = 90;
            if(_loc2_)
            {
               _loc1_.top = 70;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.right = 90;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr98);
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     addr83:
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr98);
               }
               this.uiInfolayerAlignmentLineTop = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr98);
            }
            _loc1_.lineId = 0;
            if(_loc2_ || _loc2_)
            {
            }
            addr98:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLineTop",this.uiInfolayerAlignmentLineTop);
            return _loc1_;
         }
         _loc1_.id = "uiInfolayerAlignmentLineTop";
         if(!_loc3_)
         {
            §§goto(addr66);
         }
         §§goto(addr83);
      }
      
      private function _ImprovementStoreAnimationGrid_UiInfolayerAlignmentLine2_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_)
         {
            _loc1_.left = 90;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.top = 190;
               if(!_loc2_)
               {
                  _loc1_.right = 90;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.lineId = 1;
                     if(_loc2_)
                     {
                     }
                  }
                  addr89:
                  BindingManager.executeBindings(this,"uiInfolayerAlignmentLineBottom",this.uiInfolayerAlignmentLineBottom);
                  §§goto(addr95);
               }
               _loc1_.id = "uiInfolayerAlignmentLineBottom";
               if(_loc2_)
               {
               }
               addr95:
               return _loc1_;
            }
            addr84:
            this.uiInfolayerAlignmentLineBottom = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
         }
         §§goto(addr84);
      }
      
      private function _ImprovementStoreAnimationGrid_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "improvementStorePage";
            if(!_loc2_)
            {
               _loc1_.id = "pageLabel";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.pageLabel = _loc1_;
               if(_loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"pageLabel",this.pageLabel);
         }
         return _loc1_;
      }
      
      public function ___ImprovementStoreAnimationGrid_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _ImprovementStoreAnimationGrid_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr99);
            }
            §§goto(addr78);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§push(0);
            if(!(_loc2_ && _loc3_))
            {
               §§pop()[§§pop()] = new Binding(this,function():uint
               {
                  return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
               },null,"uiInfolayerAlignmentLineTop.alignment");
               if(_loc3_ || _loc2_)
               {
                  addr78:
                  §§push(§§newactivation());
                  if(!_loc2_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc3_ || _loc1_)
                     {
                        addr90:
                        §§pop()[1] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                        },null,"uiInfolayerAlignmentLineBottom.alignment");
                        addr97:
                        §§push(§§newactivation());
                        addr89:
                     }
                     §§goto(addr99);
                  }
                  addr99:
                  return §§pop().§§slot[1];
               }
               §§goto(addr97);
            }
            §§goto(addr90);
         }
         §§goto(addr89);
      }
      
      [Bindable(event="propertyChange")]
      public function get buyAgainLabel() : LocaLabel
      {
         return this._1351490918buyAgainLabel;
      }
      
      public function set buyAgainLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1351490918buyAgainLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1351490918buyAgainLabel = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyAgainLabel",_loc2_,param1));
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
      public function get buyButton() : MultistateButton
      {
         return this._1271589544buyButton;
      }
      
      public function set buyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1271589544buyButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1271589544buyButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buyButton",_loc2_,param1));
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
      public function get itemAnimation() : BriskMCDynaLib
      {
         return this._874936911itemAnimation;
      }
      
      public function set itemAnimation(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._874936911itemAnimation;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._874936911itemAnimation = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemAnimation",_loc2_,param1));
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1295462561itemBackground = param1;
                  if(_loc3_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemBackground",_loc2_,param1));
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr42);
            }
         }
         addr50:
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
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1177184812itemIcon = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemIcon",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemList() : ExternalScrollableList
      {
         return this._1177280081itemList;
      }
      
      public function set itemList(param1:ExternalScrollableList) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1177280081itemList;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1177280081itemList = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get pageLabel() : LocaLabel
      {
         return this._865758629pageLabel;
      }
      
      public function set pageLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._865758629pageLabel;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr72);
         }
         this._865758629pageLabel = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pageLabel",_loc2_,param1));
         addr72:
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._872747822specialIcon = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialIcon",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get storeFlavourText() : LocaLabel
      {
         return this._843932899storeFlavourText;
      }
      
      public function set storeFlavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._843932899storeFlavourText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._843932899storeFlavourText = param1;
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"storeFlavourText",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLineBottom() : UiInfolayerAlignmentLine
      {
         return this._1364472877uiInfolayerAlignmentLineBottom;
      }
      
      public function set uiInfolayerAlignmentLineBottom(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1364472877uiInfolayerAlignmentLineBottom;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLineBottom",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1364472877uiInfolayerAlignmentLineBottom = param1;
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLineTop() : UiInfolayerAlignmentLine
      {
         return this._1457442643uiInfolayerAlignmentLineTop;
      }
      
      public function set uiInfolayerAlignmentLineTop(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1457442643uiInfolayerAlignmentLineTop;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1457442643uiInfolayerAlignmentLineTop = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLineTop",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get yourRewardsLabel() : LocaLabel
      {
         return this._1429398013yourRewardsLabel;
      }
      
      public function set yourRewardsLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1429398013yourRewardsLabel;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"yourRewardsLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1429398013yourRewardsLabel = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr68:
      }
   }
}

