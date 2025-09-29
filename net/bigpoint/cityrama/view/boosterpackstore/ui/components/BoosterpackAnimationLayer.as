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
   import spark.core.SpriteVisualElement;
   
   use namespace mx_internal;
   
   public class BoosterpackAnimationLayer extends Group implements IBindingClient
   {
      public static const START_PACK_SPARKLE:String = "START_PACK_SPARKLE";
      
      public static const SKIP:String = "SKIP";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         START_PACK_SPARKLE = "START_PACK_SPARKLE";
         if(!(_loc2_ && _loc2_))
         {
            SKIP = "SKIP";
         }
      }
      
      private var _1411267059bonusfactorContainer:SpriteVisualElement;
      
      private var _1082992474boosterpackAnim:BriskMCDynaLib;
      
      private var _779621070boosterpackImage:BriskImageDynaLib;
      
      private var _179476490boosterpackImagePartAnim:BriskMCDynaLib;
      
      private var _783569714boosterpackImageParts:BriskImageDynaLib;
      
      private var _777207093boosterpackLabel:LocaLabel;
      
      private var _1177280081itemList:List;
      
      private var _2091119771particleContainer:SpriteVisualElement;
      
      private var _2121281877pricingBg:BriskImageDynaLib;
      
      private var _2104932052rewardParticleContainer:SpriteVisualElement;
      
      private var _319513199skipButton:MultistateButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean = false;
      
      private var _autoStartAnim:Boolean = false;
      
      private var _autoStartPartAnim:Boolean = false;
      
      private var _data:BoosterpackAnimationLayerVo;
      
      private var _laser:BitmapClip;
      
      private var _partAnim:BitmapClip;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function BoosterpackAnimationLayer()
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
            if(_loc3_ || _loc2_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc4_ && _loc2_))
               {
                  addr274:
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(null);
                  }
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
                                 if(_loc4_)
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(!_loc3_)
                                 {
                                    continue loop1;
                                 }
                                 §§push(§§pop().§§slot[4]);
                                 if(_loc3_)
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(_loc4_)
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(_loc4_ && Boolean(this))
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
               addr261:
               this.addEventListener("creationComplete",this.___BoosterpackAnimationLayer_Group1_creationComplete);
               if(_loc3_ || _loc3_)
               {
                  addr273:
                  §§goto(addr274);
                  §§push(§§newactivation());
               }
               §§goto(addr274);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc3_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || Boolean(this))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                           super();
                           if(_loc3_ || _loc2_)
                           {
                           }
                           addr250:
                           this.mxmlContent = [this._BoosterpackAnimationLayer_HGroup1_c(),this._BoosterpackAnimationLayer_BriskMCDynaLib3_i(),this._BoosterpackAnimationLayer_UiInfolayerAlignmentLine1_i()];
                           if(!_loc4_)
                           {
                              §§goto(addr261);
                           }
                           §§goto(addr273);
                        }
                     }
                     mx_internal::_document = this;
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[1] = this._BoosterpackAnimationLayer_bindingsSetup();
                           if(_loc4_)
                           {
                           }
                           §§goto(addr273);
                        }
                        addr133:
                        §§pop().§§slot[3] = this;
                        if(!(_loc4_ && Boolean(this)))
                        {
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!_loc4_)
                                 {
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_boosterpackstore_ui_components_BoosterpackAnimationLayerWatcherSetupUtil");
                                    if(_loc3_)
                                    {
                                    }
                                    §§goto(addr273);
                                 }
                                 addr173:
                                 §§pop().§§slot[5]["init"](null);
                                 if(_loc4_ && _loc1_)
                                 {
                                 }
                              }
                              §§goto(addr261);
                           }
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return BoosterpackAnimationLayer[param1];
                           },bindings,watchers);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc3_ || _loc1_)
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc4_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr261);
                              }
                           }
                           §§goto(addr273);
                        }
                        §§goto(addr250);
                     }
                     §§push(§§newactivation());
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr173);
                     }
                     §§goto(addr274);
                  }
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  §§goto(addr173);
               }
               addr125:
               §§push(§§newactivation());
               if(_loc3_ || _loc1_)
               {
                  §§goto(addr133);
               }
            }
            §§goto(addr274);
         }
         §§pop().§§slot[2] = [];
         if(!_loc4_)
         {
            §§goto(addr125);
         }
         §§goto(addr274);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            BoosterpackAnimationLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:BoosterpackAnimationLayerVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc3_)
               {
                  this._data = param1;
                  if(_loc2_ || _loc2_)
                  {
                     this._isDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc1_))
            {
               if(this._isDirty)
               {
                  if(_loc3_ || _loc1_)
                  {
                     this._isDirty = false;
                     if(!_loc2_)
                     {
                        §§push(this.boosterpackImagePartAnim);
                        if(!(_loc2_ && _loc1_))
                        {
                           var _loc1_:Boolean;
                           this.boosterpackImagePartAnim.includeInLayout = _loc1_ = false;
                           §§pop().visible = _loc1_;
                           if(_loc2_)
                           {
                           }
                           addr175:
                           this.skipButton.label = LocaUtils.getString("rcl.booklayer.boosterpackStore","rcl.booklayer.boosterpackStore.button.skip");
                        }
                        addr74:
                        §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onImagePartAnimLoaded);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr147:
                        §§push(this.boosterpackLabel);
                        §§push(LocaUtils);
                        §§push("rcl.goods.goodname");
                        §§push("rcl.goods.goodname.");
                        if(_loc3_ || _loc1_)
                        {
                           §§push(§§pop() + this._data.boosterpackVo.locaId);
                        }
                        §§pop().text = §§pop().getString(§§pop(),§§pop());
                        if(_loc3_)
                        {
                           §§goto(addr175);
                        }
                     }
                     addr95:
                     §§push(this.boosterpackImagePartAnim);
                     §§push("boosterPartAnim_");
                     if(_loc3_)
                     {
                        §§push(§§pop() + this._data.boosterpackVo.gfxId);
                     }
                     §§pop().dynaMCSourceName = §§pop();
                     if(_loc2_)
                     {
                     }
                  }
                  §§push(this.boosterpackImageParts);
                  §§push("boosterPartImage_");
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(§§pop() + this._data.boosterpackVo.gfxId);
                  }
                  §§pop().dynaBmpSourceName = §§pop();
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(this.boosterpackImage);
                     §§push("large_");
                     if(_loc3_)
                     {
                        §§push(§§pop() + this._data.boosterpackVo.gfxId);
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr147);
                     }
                  }
                  §§goto(addr175);
               }
            }
            §§push(this.boosterpackImagePartAnim);
            if(_loc3_ || _loc1_)
            {
               §§goto(addr74);
            }
            §§goto(addr95);
         }
      }
      
      public function showFinishState() : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:RewardItemComponentVo = null;
         var _loc4_:BoosterpackBonusLabel = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         var _loc2_:int = 0;
         for each(_loc3_ in this._data.rewards)
         {
            if(!_loc7_)
            {
               continue;
            }
            _loc3_.showCreationAnimation = false;
            if(!_loc7_)
            {
               continue;
            }
            _loc3_.orderId = _loc2_;
            if(!(_loc8_ && Boolean(this)))
            {
               _loc1_.addItem(_loc3_);
               if(_loc7_)
               {
                  if(_loc3_.bonusFactor > 1)
                  {
                     if(_loc8_ && Boolean(this))
                     {
                        continue;
                     }
                  }
                  addr108:
                  _loc2_++;
                  continue;
               }
            }
            _loc4_ = new BoosterpackBonusLabel();
            _loc4_.bonusFactor = _loc3_.bonusFactor;
            if(!(_loc8_ && Boolean(_loc1_)))
            {
               _loc4_.index = _loc2_;
               if(_loc7_ || Boolean(_loc2_))
               {
               }
               §§goto(addr108);
            }
            this.bonusfactorContainer.addChild(_loc4_);
            §§goto(addr108);
         }
         if(!(_loc8_ && Boolean(_loc1_)))
         {
            this.itemList.dataProvider = _loc1_;
            if(_loc8_ && Boolean(_loc1_))
            {
            }
            §§goto(addr145);
         }
         this.skipButton.label = LocaUtils.getString("rcl.booklayer.boosterpackStore","rcl.booklayer.boosterpackStore.button.back");
         addr145:
      }
      
      public function addRewardData(param1:RewardItemComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(this.itemList.dataProvider == null)
            {
               if(!_loc2_)
               {
                  this.itemList.dataProvider = new ArrayCollection();
                  if(_loc2_)
                  {
                  }
               }
            }
            param1.showCreationAnimation = true;
            if(!(_loc2_ && _loc3_))
            {
               param1.orderId = this.itemList.dataProvider.length;
               if(_loc2_)
               {
               }
            }
            this.itemList.dataProvider.addItem(param1);
         }
      }
      
      public function stopBoosterPackAnim() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._autoStartAnim = false;
            if(!_loc2_)
            {
               §§push(this.boosterpackAnim);
               if(!(_loc2_ && _loc3_))
               {
                  §§push(Boolean(§§pop().bitmapClip));
                  if(_loc3_ || _loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr68);
                  }
                  §§pop();
                  if(_loc3_)
                  {
                     addr85:
                     §§push(this._laser);
                     if(!_loc2_)
                     {
                        addr68:
                        if(§§pop())
                        {
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                        return;
                        §§push(§§pop());
                     }
                     §§pop().stop();
                     if(_loc3_ || _loc2_)
                     {
                     }
                     §§goto(addr68);
                  }
               }
               addr95:
               §§pop().visible = this.boosterpackAnim.includeInLayout = false;
               §§goto(addr68);
            }
            §§goto(addr95);
            §§push(this.boosterpackAnim);
         }
         §§goto(addr85);
         §§push(this._laser);
      }
      
      public function startBoosterPackAnim() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._autoStartAnim = true;
            if(_loc3_)
            {
            }
            addr23:
            while(true)
            {
               §§push(this.boosterpackAnim);
               if(_loc2_)
               {
                  if(§§pop().numChildren > 0)
                  {
                     §§push(this.boosterpackAnim);
                     if(!_loc3_)
                     {
                        §§pop().removeChildAt(0);
                        if(!_loc3_)
                        {
                           continue;
                        }
                     }
                     break;
                  }
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr124:
                  this._laser.playOnce();
                  return;
                  addr122:
                  §§push(this.boosterpackAnim);
                  if(_loc2_ || _loc3_)
                  {
                     break;
                  }
                  addr70:
                  var _loc1_:Boolean;
                  this.boosterpackAnim.includeInLayout = _loc1_ = true;
                  §§pop().visible = _loc1_;
                  if(!_loc3_)
                  {
                     §§push(this._laser);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop().removeAfterPlay = true;
                        if(_loc2_ || _loc2_)
                        {
                           §§push(this._laser);
                           if(_loc3_ && _loc1_)
                           {
                           }
                        }
                        §§goto(addr124);
                     }
                     §§pop().addEventListener(Event.REMOVED,this.onRemoveLaser);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr124);
                  }
                  §§goto(addr122);
               }
               break;
            }
            §§pop().addChild(this._laser);
            if(!_loc3_)
            {
               §§goto(addr70);
               §§push(this.boosterpackAnim);
            }
            §§goto(addr124);
         }
         if(this._laser)
         {
            §§goto(addr23);
         }
         §§goto(addr124);
      }
      
      private function onRemoveLaser(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onFinishCutPart1Anim();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr26);
         }
         this.startPartAnim();
         addr26:
      }
      
      private function startPartAnim() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._autoStartPartAnim = true;
            if(_loc3_)
            {
            }
            addr70:
            §§push(this._partAnim);
            if(!(_loc2_ && Boolean(this)))
            {
               addr79:
               §§pop().removeAfterPlay = true;
               if(!_loc2_)
               {
                  addr83:
                  §§push(this._partAnim);
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr113);
               }
               addr111:
               addr113:
               §§pop().playOnce();
               return;
               §§push(this._partAnim);
            }
            §§pop().addEventListener(Event.REMOVED,this.onRemovePartAnim);
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr111);
            }
            §§goto(addr113);
         }
         §§push(this._partAnim);
         if(_loc3_)
         {
            if(§§pop())
            {
               if(_loc3_)
               {
                  this.boosterpackImage.visible = false;
                  if(!_loc2_)
                  {
                     §§push(this.boosterpackImagePartAnim);
                     if(!_loc2_)
                     {
                        §§pop().removeChildren();
                        if(!_loc2_)
                        {
                           §§push(this.boosterpackImagePartAnim);
                           if(_loc3_)
                           {
                           }
                           addr59:
                           §§pop().visible = this.boosterpackImagePartAnim.includeInLayout = true;
                           if(!_loc2_)
                           {
                              §§goto(addr70);
                           }
                        }
                        addr57:
                        §§goto(addr59);
                        §§push(this.boosterpackImagePartAnim);
                     }
                     §§pop().addChild(this._partAnim);
                     if(!_loc2_)
                     {
                        §§goto(addr57);
                     }
                     §§goto(addr83);
                  }
                  §§goto(addr111);
               }
            }
            §§goto(addr83);
         }
         §§goto(addr79);
      }
      
      private function onRemovePartAnim(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            this.boosterpackImageParts.visible = true;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr49);
         }
         this.boosterpackImagePartAnim.visible = this.boosterpackImagePartAnim.includeInLayout = false;
         addr49:
      }
      
      private function onFinishCutPart1Anim() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event(START_PACK_SPARKLE));
         }
      }
      
      private function onCreationComplete() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            addr63:
            §§push(this.boosterpackAnim);
            if(_loc3_)
            {
               §§pop().visible = this.boosterpackAnim.includeInLayout = false;
               if(_loc2_)
               {
               }
               addr61:
               §§push(this.boosterpackAnim);
            }
            §§pop().dynaMCSourceName = "testboosterpackAnim";
            §§goto(addr65);
         }
         §§push(this.boosterpackAnim);
         if(_loc3_)
         {
            §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onAlarmLoaded);
            if(_loc3_)
            {
               §§goto(addr61);
            }
            addr65:
            return;
         }
         §§goto(addr63);
      }
      
      private function onAlarmLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.boosterpackAnim.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onAlarmLoaded);
            if(!(_loc3_ && _loc3_))
            {
               this._laser = new BitmapClip(this.boosterpackAnim.movieClip.getChildByName("laser") as MovieClip,"laser",24);
               if(_loc2_ || Boolean(this))
               {
                  if(this._autoStartAnim)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        this.startBoosterPackAnim();
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  else
                  {
                     this.stopBoosterPackAnim();
                  }
               }
            }
         }
      }
      
      private function onImagePartAnimLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.boosterpackImagePartAnim.removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.onImagePartAnimLoaded);
            if(!_loc2_)
            {
               this._partAnim = new BitmapClip(this.boosterpackImagePartAnim.movieClip.getChildByName("booster") as MovieClip,"boosterPartAnim_" + this._data.boosterpackVo.gfxId,12);
               if(_loc3_ || _loc2_)
               {
               }
               addr69:
               this.startPartAnim();
            }
            if(this._autoStartPartAnim)
            {
               if(!_loc2_)
               {
                  §§goto(addr69);
               }
            }
         }
      }
      
      private function handleSkip() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            dispatchEvent(new Event(SKIP));
         }
      }
      
      private function _BoosterpackAnimationLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.top = -20;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.mxmlContent = [this._BoosterpackAnimationLayer_Group2_c(),this._BoosterpackAnimationLayer_Group4_c(),this._BoosterpackAnimationLayer_Group5_c()];
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr70:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr70);
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 290;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._BoosterpackAnimationLayer_BriskImageDynaLib1_i(),this._BoosterpackAnimationLayer_BriskImageDynaLib2_c(),this._BoosterpackAnimationLayer_BriskImageDynaLib3_i(),this._BoosterpackAnimationLayer_BriskMCDynaLib1_c(),this._BoosterpackAnimationLayer_SpriteVisualElement1_i(),this._BoosterpackAnimationLayer_BriskImageDynaLib4_i(),this._BoosterpackAnimationLayer_BriskMCDynaLib2_i(),this._BoosterpackAnimationLayer_BriskImageDynaLib5_c(),this._BoosterpackAnimationLayer_VGroup1_c()];
                  if(_loc3_)
                  {
                  }
               }
               addr81:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr81);
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = 200;
               if(!_loc3_)
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.dynaBmpSourceName = "rewardcomponentPriceBg_big";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr88);
                  }
                  addr83:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     §§goto(addr88);
                  }
                  §§goto(addr93);
               }
            }
            _loc1_.id = "pricingBg";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr83);
            }
         }
         addr88:
         this.pricingBg = _loc1_;
         if(_loc2_)
         {
            addr93:
            BindingManager.executeBindings(this,"pricingBg",this.pricingBg);
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 20;
                  if(!_loc3_)
                  {
                     _loc1_.dynaBmpSourceName = "special_cardboard_big";
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr78:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr78);
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.top = 54;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.dynaLibName = "gui_popups_largeGoodIcons";
                  if(!_loc2_)
                  {
                     _loc1_.visible = true;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.id = "boosterpackImage";
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     addr104:
                     BindingManager.executeBindings(this,"boosterpackImage",this.boosterpackImage);
                  }
                  §§goto(addr110);
               }
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr104);
         }
         addr94:
         this.boosterpackImage = _loc1_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr104);
         }
         addr110:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr91);
         }
         _loc1_.width = 110;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = 13;
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         addr91:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.mouseEnabled = false;
            if(_loc2_)
            {
               _loc1_.mouseChildren = false;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_)
                  {
                     _loc1_.initialized(this,"particleContainer");
                     if(_loc3_)
                     {
                     }
                     §§goto(addr75);
                  }
               }
            }
            this.particleContainer = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr75);
         }
         BindingManager.executeBindings(this,"particleContainer",this.particleContainer);
         addr75:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = 48;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.dynaLibName = "gui_popups_boosterpackBook";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.visible = false;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.id = "boosterpackImageParts";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  addr98:
                  this.boosterpackImageParts = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr109);
               }
            }
            BindingManager.executeBindings(this,"boosterpackImageParts",this.boosterpackImageParts);
            addr109:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_)
         {
         }
         §§goto(addr98);
      }
      
      private function _BoosterpackAnimationLayer_BriskMCDynaLib2_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc3_)
            {
               _loc1_.id = "boosterpackImagePartAnim";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr53:
                  this.boosterpackImagePartAnim = _loc1_;
                  if(!_loc3_)
                  {
                     BindingManager.executeBindings(this,"boosterpackImagePartAnim",this.boosterpackImagePartAnim);
                  }
               }
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr53);
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.top = 40;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.dynaBmpSourceName = "sparkles_shadow";
               if(!_loc3_)
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.paddingTop = 212;
                  if(!_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                        _loc1_.gap = 0;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr97);
                     }
                     _loc1_.mxmlContent = [this._BoosterpackAnimationLayer_HGroup2_c(),this._BoosterpackAnimationLayer_Group3_c(),this._BoosterpackAnimationLayer_MultistateButton1_i()];
                     if(_loc2_ || _loc2_)
                     {
                     }
                     §§goto(addr97);
                  }
               }
               §§goto(addr94);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr94:
               _loc1_.document = this;
               §§goto(addr97);
            }
         }
         addr97:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.width = 170;
                  if(!_loc2_)
                  {
                     _loc1_.height = 38;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  _loc1_.mxmlContent = [this._BoosterpackAnimationLayer_LocaLabel1_i()];
                  if(!(_loc2_ && _loc3_))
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 2;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc3_ && _loc2_)
               {
               }
               addr51:
               _loc1_.id = "boosterpackLabel";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr84);
                  }
                  this.boosterpackLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.styleName = "boosterpackLabel";
            if(_loc2_)
            {
               §§goto(addr51);
            }
         }
         BindingManager.executeBindings(this,"boosterpackLabel",this.boosterpackLabel);
         addr84:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 10;
            if(!_loc2_)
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
      
      private function _BoosterpackAnimationLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.bottom = 0;
            if(!_loc3_)
            {
               _loc1_.width = 205;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr83);
               }
               §§goto(addr66);
            }
            _loc1_.imageNameLeft = "button_icon_arrow_right";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.libNameLeft = "gui_popups_emergencyBook";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            addr66:
            _loc1_.addEventListener("click",this.__skipButton_click);
            if(_loc2_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.id = "skipButton";
         if(!(_loc3_ && Boolean(this)))
         {
            addr83:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  addr100:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr121);
            }
            this.skipButton = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"skipButton",this.skipButton);
            }
            addr121:
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      public function __skipButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleSkip();
         }
      }
      
      private function _BoosterpackAnimationLayer_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.top = 10;
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._BoosterpackAnimationLayer_BriskImageDynaLib6_c()];
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc3_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            _loc1_.dynaBmpSourceName = "blue_line_long";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._BoosterpackAnimationLayer_SpriteVisualElement2_i(),this._BoosterpackAnimationLayer_List1_i(),this._BoosterpackAnimationLayer_SpriteVisualElement3_i()];
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_SpriteVisualElement2_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!_loc2_)
         {
            _loc1_.mouseEnabled = false;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.mouseChildren = false;
         if(!_loc2_)
         {
            _loc1_.includeInLayout = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.initialized(this,"rewardParticleContainer");
               if(_loc3_)
               {
               }
            }
            §§goto(addr75);
         }
         this.rewardParticleContainer = _loc1_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr75);
         }
         addr75:
         BindingManager.executeBindings(this,"rewardParticleContainer",this.rewardParticleContainer);
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.itemRenderer = this._BoosterpackAnimationLayer_ClassFactory1_c();
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr127);
         }
         _loc1_.top = 60;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr121);
                  }
                  addr111:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr121);
               }
               _loc1_.setStyle("skinClass",BoosterpackRewardListSkin);
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr121);
            }
            §§goto(addr116);
         }
         _loc1_.id = "itemList";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr111);
               }
               §§goto(addr121);
            }
            addr116:
            this.itemList = _loc1_;
            if(_loc3_)
            {
               addr121:
               BindingManager.executeBindings(this,"itemList",this.itemList);
            }
            §§goto(addr127);
         }
         addr127:
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.generator = BoosterpackRewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_SpriteVisualElement3_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc2_)
         {
            _loc1_.mouseEnabled = false;
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.mouseChildren = false;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr41);
         }
         addr41:
         _loc1_.includeInLayout = false;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.initialized(this,"bonusfactorContainer");
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         this.bonusfactorContainer = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"bonusfactorContainer",this.bonusfactorContainer);
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_BriskMCDynaLib3_i() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc3_)
            {
               _loc1_.id = "boosterpackAnim";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  addr63:
                  this.boosterpackAnim = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                     BindingManager.executeBindings(this,"boosterpackAnim",this.boosterpackAnim);
                  }
               }
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr63);
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackAnimationLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_)
         {
            _loc1_.left = 312;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr99);
         }
         _loc1_.top = 100;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.right = 60;
            if(_loc3_ || _loc3_)
            {
               _loc1_.lineId = 7;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "uiInfolayerAlignmentLine";
                  if(_loc3_)
                  {
                  }
                  addr89:
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr104);
               }
            }
            §§goto(addr99);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr89);
            }
            §§goto(addr99);
         }
         addr99:
         this.uiInfolayerAlignmentLine = _loc1_;
         if(!_loc2_)
         {
            addr104:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         }
         return _loc1_;
      }
      
      public function ___BoosterpackAnimationLayer_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.onCreationComplete();
         }
      }
      
      private function _BoosterpackAnimationLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc3_))
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     addr113:
                     §§push(0);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return boosterpackImage.x;
                        },null,"boosterpackAnim.x");
                        if(!_loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_ || _loc1_)
                              {
                                 §§push(1);
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():Number
                                    {
                                       return boosterpackImage.y;
                                    },null,"boosterpackAnim.y");
                                    if(_loc2_)
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        addr120:
                        §§push(§§newactivation());
                     }
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                     },null,"uiInfolayerAlignmentLine.alignment");
                     §§goto(addr120);
                  }
                  §§goto(addr122);
               }
               addr121:
               addr122:
               return §§pop();
               §§push(§§pop().§§slot[1]);
            }
            §§push(§§newactivation());
            if(_loc3_)
            {
            }
            §§goto(addr121);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§goto(addr113);
            §§push(2);
         }
         §§goto(addr122);
      }
      
      [Bindable(event="propertyChange")]
      public function get bonusfactorContainer() : SpriteVisualElement
      {
         return this._1411267059bonusfactorContainer;
      }
      
      public function set bonusfactorContainer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1411267059bonusfactorContainer;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr63);
         }
         this._1411267059bonusfactorContainer = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bonusfactorContainer",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackAnim() : BriskMCDynaLib
      {
         return this._1082992474boosterpackAnim;
      }
      
      public function set boosterpackAnim(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1082992474boosterpackAnim;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1082992474boosterpackAnim = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackAnim",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackImage() : BriskImageDynaLib
      {
         return this._779621070boosterpackImage;
      }
      
      public function set boosterpackImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._779621070boosterpackImage;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._779621070boosterpackImage = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackImage",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackImagePartAnim() : BriskMCDynaLib
      {
         return this._179476490boosterpackImagePartAnim;
      }
      
      public function set boosterpackImagePartAnim(param1:BriskMCDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._179476490boosterpackImagePartAnim;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._179476490boosterpackImagePartAnim = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackImagePartAnim",_loc2_,param1));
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
      public function get boosterpackImageParts() : BriskImageDynaLib
      {
         return this._783569714boosterpackImageParts;
      }
      
      public function set boosterpackImageParts(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._783569714boosterpackImageParts;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._783569714boosterpackImageParts = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackImageParts",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackLabel() : LocaLabel
      {
         return this._777207093boosterpackLabel;
      }
      
      public function set boosterpackLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._777207093boosterpackLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._777207093boosterpackLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackLabel",_loc2_,param1));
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1177280081itemList = param1;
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
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get particleContainer() : SpriteVisualElement
      {
         return this._2091119771particleContainer;
      }
      
      public function set particleContainer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2091119771particleContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2091119771particleContainer = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"particleContainer",_loc2_,param1));
            }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2121281877pricingBg;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2121281877pricingBg = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingBg",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardParticleContainer() : SpriteVisualElement
      {
         return this._2104932052rewardParticleContainer;
      }
      
      public function set rewardParticleContainer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2104932052rewardParticleContainer;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2104932052rewardParticleContainer = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardParticleContainer",_loc2_,param1));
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
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._319513199skipButton = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"skipButton",_loc2_,param1));
         addr73:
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
         addr62:
      }
   }
}

