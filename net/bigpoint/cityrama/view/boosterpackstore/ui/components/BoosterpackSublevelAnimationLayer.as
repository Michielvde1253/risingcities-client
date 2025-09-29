package net.bigpoint.cityrama.view.boosterpackstore.ui.components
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
   import mx.styles.*;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackAnimationLayerVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.skins.BoosterpackRewardListSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.layouts.TileLayout;
   
   use namespace mx_internal;
   
   public class BoosterpackSublevelAnimationLayer extends Group implements IBindingClient
   {
      public static const SKIP:String = "SKIP";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         SKIP = "SKIP";
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr29);
      }
      
      public static const BUY_BOOSTER_GOOD:String = "BUY_BOOSTER_GOOD";
      
      addr29:
      
      private var _2130637772animationLayerStars:BriskMCDynaLib;
      
      private var _779621070boosterpackImage:BriskImageDynaLib;
      
      private var _1463972923boosterpackImageOpened:BriskImageDynaLib;
      
      private var _777207093boosterpackLabel:LocaLabel;
      
      private var _1950300443goodBuyButton:MultistateButton;
      
      private var _1177280081itemList:List;
      
      private var _2121281877pricingBg:BriskImageDynaLib;
      
      private var _319513199skipButton:MultistateButton;
      
      private var _2130779630starsAnim:BriskMCDynaLib;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var _878929322uiInfolayerAlignmentLine2:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean = false;
      
      private var _data:BoosterpackAnimationLayerVo;
      
      private var _startAnimation:Boolean = false;
      
      private var _stars:BitmapClip;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function BoosterpackSublevelAnimationLayer()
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
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_ || _loc1_)
               {
                  addr101:
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[1] = this._BoosterpackSublevelAnimationLayer_bindingsSetup();
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr267:
                  i = 0;
                  addr270:
                  loop0:
                  while(true)
                  {
                     §§push(§§newactivation());
                     loop1:
                     while(true)
                     {
                        §§push(§§pop().§§slot[4]);
                        while(true)
                        {
                           §§push(§§newactivation());
                           while(true)
                           {
                              if(§§pop() < §§pop().§§slot[1].length)
                              {
                                 Binding(bindings[i]).execute();
                                 if(!_loc3_)
                                 {
                                    continue loop0;
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc3_ || _loc2_))
                                 {
                                    continue loop1;
                                 }
                                 §§push(§§pop().§§slot[4]);
                                 if(!_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(uint(§§pop() + 1));
                                 if(_loc4_)
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(_loc4_ && _loc1_)
                                 {
                                    continue;
                                 }
                                 §§pop().§§slot[4] = §§pop();
                                 if(!_loc4_)
                                 {
                                    continue loop0;
                                 }
                              }
                              return;
                           }
                        }
                     }
                  }
                  addr266:
               }
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
               }
               addr133:
               §§pop().§§slot[3] = this;
               if(_loc3_)
               {
                  if(_watcherSetupUtil == null)
                  {
                     if(!(_loc4_ && _loc1_))
                     {
                        addr148:
                        §§push(§§newactivation());
                        if(!(_loc4_ && _loc1_))
                        {
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_boosterpackstore_ui_components_BoosterpackSublevelAnimationLayerWatcherSetupUtil");
                           if(_loc3_ || _loc3_)
                           {
                              §§push(§§newactivation());
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 addr183:
                                 §§pop().§§slot[5]["init"](null);
                                 if(_loc4_)
                                 {
                                 }
                                 addr250:
                                 this.mxmlContent = [this._BoosterpackSublevelAnimationLayer_HGroup1_c(),this._BoosterpackSublevelAnimationLayer_BriskMCDynaLib3_i()];
                                 if(!_loc4_)
                                 {
                                    this.addEventListener("creationComplete",this.___BoosterpackSublevelAnimationLayer_Group1_creationComplete);
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr270);
                              }
                           }
                        }
                        §§goto(addr267);
                     }
                  }
                  addr195:
                  _watcherSetupUtil.setup(this,function(param1:String):*
                  {
                     return target[param1];
                  },function(param1:String):*
                  {
                     return BoosterpackSublevelAnimationLayer[param1];
                  },bindings,watchers);
                  if(_loc3_)
                  {
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(_loc4_ && _loc3_)
                     {
                     }
                  }
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(!(_loc4_ && _loc2_))
                  {
                     §§goto(addr250);
                  }
                  §§goto(addr267);
               }
               §§goto(addr266);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc3_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ || _loc1_)
                     {
                     }
                     §§goto(addr250);
                  }
                  addr125:
                  §§push(§§newactivation());
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr133);
                  }
                  §§goto(addr183);
               }
               this.mx_internal::_bindingsBeginWithWord = {};
               if(!_loc4_)
               {
                  super();
                  if(_loc3_ || _loc3_)
                  {
                     mx_internal::_document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr183);
                  }
                  §§goto(addr267);
               }
               §§push(§§newactivation());
               if(_loc4_)
               {
               }
               §§goto(addr101);
            }
            §§goto(addr195);
         }
         §§pop().§§slot[2] = [];
         if(!_loc4_)
         {
            §§goto(addr125);
         }
         §§goto(addr148);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            BoosterpackSublevelAnimationLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function onCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this.itemList.dataProvider == null)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr40);
         }
         this.itemList.dataProvider = new ArrayCollection();
         addr40:
      }
      
      public function set data(param1:BoosterpackAnimationLayerVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || _loc3_)
               {
                  this._data = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               this._isDirty = true;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr65);
         }
         invalidateProperties();
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = null;
         if(_loc4_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(_loc4_ || Boolean(_loc1_))
            {
               if(this._isDirty)
               {
                  if(!_loc3_)
                  {
                     this._isDirty = false;
                     if(_loc4_ || _loc2_)
                     {
                        addr213:
                        §§push(this.boosterpackImage);
                        §§push("large_");
                        if(_loc4_ || _loc3_)
                        {
                           §§push(§§pop() + this._data.boosterpackVo.gfxId);
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(_loc4_ || Boolean(this))
                        {
                           this.boosterpackImageOpened.dynaBmpSourceName = "sublevel_boosterPack_opened";
                           if(_loc4_)
                           {
                           }
                           addr287:
                           §§push(this.animationLayerStars);
                           if(_loc4_)
                           {
                              §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onAnimationLoaded);
                              if(_loc4_ || _loc2_)
                              {
                                 addr303:
                                 §§push(this.animationLayerStars);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    addr319:
                                    §§push("boosterParticleAnim_Stars");
                                    if(_loc4_)
                                    {
                                       §§pop().dynaMCSourceName = §§pop();
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                    }
                                    addr333:
                                    §§pop().dynaLibName = §§pop();
                                 }
                              }
                              addr330:
                              §§push(this.animationLayerStars);
                           }
                           §§goto(addr333);
                           §§push("gui_popups_boosterpackBook");
                        }
                        §§push(this.goodBuyButton);
                        if(!(_loc3_ && _loc2_))
                        {
                           addr222:
                           §§push("gui_popups_boosterpackBook");
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§pop().libNameRight = §§pop();
                              addr267:
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(this.goodBuyButton);
                              }
                              §§push(this.animationLayerStars);
                              if(!(_loc3_ && _loc3_))
                              {
                                 var _loc2_:Boolean;
                                 this.animationLayerStars.includeInLayout = _loc2_ = false;
                                 §§pop().visible = _loc2_;
                                 if(!_loc3_)
                                 {
                                    §§goto(addr287);
                                 }
                                 §§goto(addr303);
                              }
                              §§goto(addr319);
                           }
                           addr259:
                           §§pop().imageNameRight = §§pop();
                           if(_loc4_ || _loc2_)
                           {
                              §§goto(addr267);
                           }
                        }
                        §§push("icon_");
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(§§pop() + this._data.boosterpackVo.defaultCostConfig.goodConfig.gfxId);
                           if(_loc4_)
                           {
                              §§push(§§pop() + "_small");
                           }
                        }
                        §§goto(addr259);
                     }
                  }
                  addr147:
                  §§push(this.boosterpackLabel);
                  §§push(LocaUtils);
                  §§push("rcl.goods.goodname");
                  §§push("rcl.goods.goodname.");
                  if(_loc4_)
                  {
                     §§push(§§pop() + this._data.boosterpackVo.locaId);
                  }
                  §§pop().text = §§pop().getString(§§pop(),§§pop());
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr267);
               }
               §§goto(addr334);
            }
            §§push(this.goodBuyButton);
            if(!(_loc3_ && _loc2_))
            {
               §§push(LocaUtils.getThousendSeperatedNumber(this._data.boosterpackVo.defaultCostAmount));
               if(!_loc3_)
               {
                  §§pop().label = §§pop();
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr205:
                     §§push(LocaUtils);
                     §§push("rcl.goods.goodname");
                     §§push("rcl.goods.goodname.");
                     if(_loc4_)
                     {
                        §§push(§§pop() + this._data.boosterpackVo.defaultCostConfig.goodConfig.gfxId);
                     }
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(_loc4_)
                     {
                        §§push(§§pop());
                     }
                     _loc1_ = §§pop();
                     if(_loc4_ || _loc3_)
                     {
                        §§push(this.goodBuyButton);
                        if(!_loc3_)
                        {
                           §§push(LocaUtils.getString("rcl.tooltips.boosterpackstore","rcl.tooltips.boosterpackstore.buyButton.amountType",[this.goodBuyButton.label,_loc1_]));
                        }
                     }
                     if(this._data.boosterpackVo.defaultCostConfig.goodConfig)
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr213);
                        }
                     }
                     §§goto(addr267);
                  }
                  §§goto(addr330);
               }
               §§pop().toolTip = §§pop();
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr147);
               }
            }
            addr193:
            §§pop().enabled = this._data.boosterpackVo.userCanAffordGoodPrice;
            if(_loc4_ || _loc3_)
            {
               §§goto(addr205);
            }
            §§goto(addr213);
         }
         this.skipButton.label = LocaUtils.getString("rcl.booklayer.boosterpackStore","rcl.booklayer.boosterpackStore.button.skip");
         if(!_loc3_)
         {
            §§push(this.goodBuyButton);
            if(_loc4_ || _loc2_)
            {
               §§goto(addr193);
            }
            §§goto(addr222);
         }
         addr334:
      }
      
      private function handleSkip() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            dispatchEvent(new Event(SKIP));
         }
      }
      
      private function handleBuy() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.goodBuyButton.enabled = false;
            if(_loc2_)
            {
               dispatchEvent(new Event(BUY_BOOSTER_GOOD));
            }
         }
      }
      
      public function addRewardData(param1:RewardItemComponentVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.itemList.dataProvider == null)
            {
               if(_loc2_ || Boolean(param1))
               {
               }
               §§goto(addr76);
            }
            §§goto(addr58);
         }
         this.itemList.dataProvider = new ArrayCollection();
         if(_loc2_ || _loc3_)
         {
            addr58:
            param1.showCreationAnimation = true;
            if(!_loc3_)
            {
               param1.orderId = this.itemList.dataProvider.length;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr76);
               }
            }
            §§goto(addr76);
         }
         addr76:
         this.itemList.dataProvider.addItem(param1);
      }
      
      public function adjustLayoutBasedOnRewardAmount(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:TileLayout = null;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(param1 > 3)
            {
            }
            §§goto(addr66);
         }
         _loc2_ = new TileLayout();
         if(!_loc3_)
         {
            _loc2_.requestedColumnCount = 3;
            if(!_loc3_)
            {
               _loc2_.requestedRowCount = 2;
               if(!(_loc3_ && Boolean(this)))
               {
                  this.itemList.layout = _loc2_;
               }
            }
         }
         addr66:
      }
      
      public function showFinishState() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:RewardItemComponentVo = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:int = 0;
         if(_loc6_ || Boolean(_loc1_))
         {
            this.adjustLayoutBasedOnRewardAmount(this._data.rewards.length);
         }
         for each(_loc3_ in this._data.rewards)
         {
            if(!_loc7_)
            {
               _loc3_.showCreationAnimation = false;
               if(_loc7_ && Boolean(_loc3_))
               {
                  continue;
               }
               _loc3_.orderId = _loc2_;
               if(_loc7_)
               {
                  continue;
               }
               _loc1_.addItem(_loc3_);
               if(!(_loc6_ || Boolean(this)))
               {
                  continue;
               }
            }
            _loc2_++;
         }
         if(!_loc7_)
         {
            this.itemList.useVirtualLayout = false;
            if(!_loc7_)
            {
               this.itemList.dataProvider = _loc1_;
               if(_loc6_)
               {
               }
            }
            this.skipButton.label = LocaUtils.getString("rcl.booklayer.boosterpackStore","rcl.booklayer.boosterpackStore.button.back");
         }
      }
      
      private function onAnimationLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.animationLayerStars.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onAnimationLoaded);
            if(!_loc3_)
            {
               this._stars = new BitmapClip(this.animationLayerStars.movieClip.getChildByName("stars") as MovieClip,"stars",24);
               if(_loc2_ || _loc2_)
               {
               }
            }
            if(this._startAnimation)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this.playStarsAnimation();
               }
            }
         }
      }
      
      public function playStarsAnimation() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._startAnimation = true;
            if(!(_loc3_ && Boolean(this)))
            {
               if(!this._stars)
               {
               }
               §§goto(addr152);
            }
         }
         while(true)
         {
            §§push(this.starsAnim);
            if(_loc2_)
            {
               if(§§pop().numChildren <= 0)
               {
                  if(!_loc3_)
                  {
                     §§push(this.starsAnim);
                     if(_loc2_)
                     {
                        break;
                     }
                  }
                  §§goto(addr136);
               }
               else
               {
                  §§push(this.starsAnim);
                  if(_loc2_ || _loc2_)
                  {
                     §§pop().removeChildAt(0);
                     if(!_loc3_)
                     {
                        continue;
                     }
                     addr111:
                     §§push(this.starsAnim);
                  }
               }
               var _loc1_:Boolean;
               this.starsAnim.visible = _loc1_ = true;
               §§pop().includeInLayout = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  addr136:
                  §§push(this._stars);
                  if(!_loc3_)
                  {
                     addr140:
                     §§pop().removeAfterPlay = true;
                     if(!(_loc3_ && _loc1_))
                     {
                        addr149:
                        §§push(this._stars);
                     }
                     §§goto(addr152);
                  }
                  §§pop().playOnce();
               }
               §§goto(addr152);
            }
            break;
         }
         §§pop().addChild(this._stars);
         if(!_loc3_)
         {
            §§push(this._stars);
            if(_loc2_ || _loc2_)
            {
               §§push(-200);
               if(_loc2_ || _loc1_)
               {
                  §§pop().x = §§pop();
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(this._stars);
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(-320);
                     }
                  }
                  addr152:
                  return;
               }
               §§pop().y = §§pop();
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr111);
               }
               §§goto(addr149);
            }
            §§goto(addr140);
         }
         §§goto(addr136);
      }
      
      public function switchItemPackImage() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc1_))
         {
            this.boosterpackImage.visible = this.boosterpackImage.includeInLayout = false;
            if(_loc2_)
            {
            }
            §§goto(addr52);
         }
         this.boosterpackImageOpened.visible = this.boosterpackImageOpened.includeInLayout = true;
         addr52:
      }
      
      private function _BoosterpackSublevelAnimationLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.top = -20;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_Group2_c(),this._BoosterpackSublevelAnimationLayer_HGroup3_c(),this._BoosterpackSublevelAnimationLayer_Group6_c()];
                     if(!_loc3_)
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
      
      private function _BoosterpackSublevelAnimationLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 290;
            if(_loc2_ || _loc2_)
            {
            }
            _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_BriskImageDynaLib1_i(),this._BoosterpackSublevelAnimationLayer_HGroup2_c(),this._BoosterpackSublevelAnimationLayer_BriskImageDynaLib2_c(),this._BoosterpackSublevelAnimationLayer_BriskImageDynaLib3_i(),this._BoosterpackSublevelAnimationLayer_BriskImageDynaLib4_i(),this._BoosterpackSublevelAnimationLayer_BriskMCDynaLib1_c(),this._BoosterpackSublevelAnimationLayer_Group3_c(),this._BoosterpackSublevelAnimationLayer_VGroup1_c()];
            §§goto(addr51);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr51:
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr92);
            }
            _loc1_.document = this;
            §§goto(addr92);
         }
         addr92:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.top = 200;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(_loc2_)
                  {
                     _loc1_.dynaBmpSourceName = "rewardcomponentPriceBg_big";
                     if(!_loc3_)
                     {
                        _loc1_.id = "pricingBg";
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr94);
               }
               §§goto(addr88);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr88);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr78:
            this.pricingBg = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               addr88:
               BindingManager.executeBindings(this,"pricingBg",this.pricingBg);
               §§goto(addr94);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _BoosterpackSublevelAnimationLayer_HGroup2_c() : HGroup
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
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.width = 170;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.height = 38;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
               addr77:
               _loc1_.left = 61;
               if(!_loc2_)
               {
                  §§goto(addr89);
               }
               §§goto(addr101);
            }
         }
         _loc1_.top = 212;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr77);
         }
         addr89:
         _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_LocaLabel1_i()];
         if(_loc3_ || _loc3_)
         {
            addr101:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr109);
         }
         _loc1_.document = this;
         addr109:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.maxDisplayedLines = 2;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.styleName = "boosterpackLabel";
               if(_loc2_)
               {
                  _loc1_.id = "boosterpackLabel";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr84);
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr84);
            }
         }
         this.boosterpackLabel = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"boosterpackLabel",this.boosterpackLabel);
         }
         addr84:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.top = 20;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.dynaBmpSourceName = "sublevel_booster_background_big";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr82);
                  }
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.top = 54;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
               addr108:
               BindingManager.executeBindings(this,"boosterpackImage",this.boosterpackImage);
               §§goto(addr114);
            }
            addr81:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr114:
               return _loc1_;
            }
            this.boosterpackImage = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr108);
         }
         _loc1_.dynaLibName = "gui_popups_largeGoodIcons";
         if(!_loc3_)
         {
            _loc1_.visible = true;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr108);
         }
         _loc1_.includeInLayout = true;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "boosterpackImage";
            if(_loc2_ || _loc3_)
            {
               §§goto(addr81);
            }
         }
         §§goto(addr108);
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 25;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.dynaLibName = "gui_popups_boosterpackBook";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr71:
                  _loc1_.id = "boosterpackImageOpened";
                  if(_loc2_)
                  {
                     addr76:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr103);
                  }
                  _loc1_.document = this;
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr103);
                  }
               }
            }
            _loc1_.visible = false;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.includeInLayout = false;
               if(!_loc3_)
               {
                  §§goto(addr71);
               }
               addr103:
               this.boosterpackImageOpened = _loc1_;
               if(_loc3_ && _loc3_)
               {
               }
               return _loc1_;
            }
            §§goto(addr76);
         }
         BindingManager.executeBindings(this,"boosterpackImageOpened",this.boosterpackImageOpened);
         §§goto(addr76);
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
         }
         _loc1_.width = 110;
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = 13;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr69);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.top = 100;
            if(_loc3_)
            {
               _loc1_.left = 145;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_BriskMCDynaLib2_i()];
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskMCDynaLib2_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.visible = false;
                  if(_loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_)
                     {
                        _loc1_.id = "animationLayerStars";
                        if(!_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                              §§goto(addr89);
                           }
                        }
                     }
                     §§goto(addr78);
                  }
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                     addr78:
                     this.animationLayerStars = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
            }
         }
         BindingManager.executeBindings(this,"animationLayerStars",this.animationLayerStars);
         addr89:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.paddingTop = 290;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr88:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr101);
               }
               _loc1_.document = this;
               addr101:
               return _loc1_;
            }
            addr79:
            _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_Group4_c(),this._BoosterpackSublevelAnimationLayer_Group5_c()];
            if(_loc2_)
            {
            }
            §§goto(addr88);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr79);
            }
         }
         §§goto(addr88);
      }
      
      private function _BoosterpackSublevelAnimationLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 10;
            if(_loc3_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_MultistateButton1_i()];
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr52:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.bottom = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.width = 205;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr85);
               }
               _loc1_.addEventListener("click",this.__skipButton_click);
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            addr90:
            this.skipButton = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"skipButton",this.skipButton);
            }
            §§goto(addr85);
         }
         _loc1_.id = "skipButton";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr85);
            }
            §§goto(addr90);
         }
         addr85:
         _loc1_.document = this;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      public function __skipButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleSkip();
         }
      }
      
      private function _BoosterpackSublevelAnimationLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_MultistateButton2_i()];
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr52);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         addr52:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.bottom = 0;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.width = 205;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.enabled = false;
            if(_loc3_)
            {
            }
            §§goto(addr121);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr67:
            _loc1_.addEventListener("click",this.__goodBuyButton_click);
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "goodBuyButton";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr111:
                  this.goodBuyButton = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     addr121:
                     BindingManager.executeBindings(this,"goodBuyButton",this.goodBuyButton);
                  }
               }
               §§goto(addr127);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr111);
            }
            addr127:
            return _loc1_;
         }
         §§goto(addr121);
      }
      
      public function __goodBuyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.handleBuy();
         }
      }
      
      private function _BoosterpackSublevelAnimationLayer_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 10;
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.width = 45;
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "left";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_BriskImageDynaLib5_c()];
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.dynaBmpSourceName = "blue_line_long";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr68);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_Group7_c()];
                  if(!(_loc3_ && Boolean(this)))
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
            §§goto(addr73);
         }
         _loc1_.document = this;
         addr73:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 10;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr75);
            }
            §§goto(addr65);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._BoosterpackSublevelAnimationLayer_List1_i(),this._BoosterpackSublevelAnimationLayer_UiInfolayerAlignmentLine1_i(),this._BoosterpackSublevelAnimationLayer_UiInfolayerAlignmentLine2_i()];
            if(!_loc2_)
            {
               addr65:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr75);
                  }
               }
            }
            §§goto(addr75);
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.itemRenderer = this._BoosterpackSublevelAnimationLayer_ClassFactory1_c();
            if(_loc3_ || _loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr101);
               }
               addr68:
               _loc1_.setStyle("skinClass",BoosterpackRewardListSkin);
               if(_loc2_)
               {
               }
               §§goto(addr96);
            }
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 326;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr91);
            }
            §§goto(addr68);
         }
         _loc1_.id = "itemList";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr91:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr96:
                     this.itemList = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr101);
               }
            }
            §§goto(addr68);
         }
         addr101:
         BindingManager.executeBindings(this,"itemList",this.itemList);
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = BoosterpackRewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
               _loc1_.top = 150;
               if(!_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                     _loc1_.lineId = 8;
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
               }
               §§goto(addr93);
            }
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr93);
                  }
               }
            }
         }
         this.uiInfolayerAlignmentLine = _loc1_;
         if(!_loc3_)
         {
            addr93:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
            §§goto(addr99);
         }
         addr99:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_UiInfolayerAlignmentLine2_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
               _loc1_.bottom = 150;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                     _loc1_.lineId = 9;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  _loc1_.id = "uiInfolayerAlignmentLine2";
                  if(_loc2_)
                  {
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
                  }
                  this.uiInfolayerAlignmentLine2 = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr99);
         }
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine2",this.uiInfolayerAlignmentLine2);
         addr99:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelAnimationLayer_BriskMCDynaLib3_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "starsAnim";
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
            addr58:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr63);
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr58);
            }
            §§goto(addr63);
         }
         addr63:
         this.starsAnim = _loc1_;
         if(!_loc3_)
         {
            addr68:
            BindingManager.executeBindings(this,"starsAnim",this.starsAnim);
         }
         return _loc1_;
      }
      
      public function ___BoosterpackSublevelAnimationLayer_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onCreationComplete();
         }
      }
      
      private function _BoosterpackSublevelAnimationLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || Boolean(this))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(0);
                     if(_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                        },null,"uiInfolayerAlignmentLine.alignment");
                        if(_loc2_ || _loc2_)
                        {
                           addr136:
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(1);
                                 if(_loc2_ || _loc1_)
                                 {
                                 }
                                 addr140:
                                 §§pop()[§§pop()] = new Binding(this,function():Number
                                 {
                                    return animationLayerStars.y;
                                 },null,"starsAnim.y");
                              }
                              addr139:
                              §§goto(addr140);
                              §§push(3);
                           }
                           §§push(§§pop().§§slot[1]);
                           if(!_loc3_)
                           {
                              §§goto(addr139);
                           }
                        }
                        addr98:
                        §§push(§§newactivation());
                        if(_loc3_ && _loc1_)
                        {
                        }
                        §§goto(addr136);
                     }
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                     },null,"uiInfolayerAlignmentLine2.alignment");
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr98);
                     }
                     addr133:
                     §§push(§§newactivation());
                     if(_loc2_)
                     {
                        §§goto(addr136);
                     }
                     addr148:
                     §§push(§§pop().§§slot[1]);
                  }
                  return §§pop();
               }
            }
            addr147:
            §§goto(addr148);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§push(2);
            if(!_loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():Number
               {
                  return animationLayerStars.x;
               },null,"starsAnim.x");
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr133);
               }
               §§goto(addr147);
            }
            §§goto(addr140);
         }
         §§goto(addr139);
      }
      
      [Bindable(event="propertyChange")]
      public function get animationLayerStars() : BriskMCDynaLib
      {
         return this._2130637772animationLayerStars;
      }
      
      public function set animationLayerStars(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2130637772animationLayerStars;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr68);
         }
         this._2130637772animationLayerStars = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"animationLayerStars",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackImage() : BriskImageDynaLib
      {
         return this._779621070boosterpackImage;
      }
      
      public function set boosterpackImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._779621070boosterpackImage;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._779621070boosterpackImage = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackImage",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackImageOpened() : BriskImageDynaLib
      {
         return this._1463972923boosterpackImageOpened;
      }
      
      public function set boosterpackImageOpened(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1463972923boosterpackImageOpened;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1463972923boosterpackImageOpened = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackImageOpened",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackLabel() : LocaLabel
      {
         return this._777207093boosterpackLabel;
      }
      
      public function set boosterpackLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._777207093boosterpackLabel;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._777207093boosterpackLabel = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackLabel",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get goodBuyButton() : MultistateButton
      {
         return this._1950300443goodBuyButton;
      }
      
      public function set goodBuyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1950300443goodBuyButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodBuyButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1950300443goodBuyButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1177280081itemList = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingBg",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._2121281877pricingBg = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get skipButton() : MultistateButton
      {
         return this._319513199skipButton;
      }
      
      public function set skipButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._319513199skipButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._319513199skipButton = param1;
                  if(!(_loc3_ && Boolean(this)))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"skipButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get starsAnim() : BriskMCDynaLib
      {
         return this._2130779630starsAnim;
      }
      
      public function set starsAnim(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2130779630starsAnim;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"starsAnim",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._2130779630starsAnim = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine2() : UiInfolayerAlignmentLine
      {
         return this._878929322uiInfolayerAlignmentLine2;
      }
      
      public function set uiInfolayerAlignmentLine2(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._878929322uiInfolayerAlignmentLine2;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine2",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._878929322uiInfolayerAlignmentLine2 = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
   }
}

