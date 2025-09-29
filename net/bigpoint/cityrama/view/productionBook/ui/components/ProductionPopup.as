package net.bigpoint.cityrama.view.productionBook.ui.components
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.detailViews.vo.GoodRequireVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.ProductionNeedVo;
   import net.bigpoint.cityrama.model.detailViews.vo.SimpleItemVo;
   import net.bigpoint.cityrama.model.good.vo.ProductionGoodObjectVo;
   import net.bigpoint.cityrama.model.residentialBook.vo.UpgradeProgressVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.PostitHeaderComponent;
   import net.bigpoint.cityrama.view.common.components.PriceComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.common.components.UpgradeProgressComponent;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.productionBook.ui.skins.NeedsListSkin;
   import net.bigpoint.cityrama.view.productionBook.ui.skins.OutputListSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ResidentialHeaderComponent;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class ProductionPopup extends PaperPopupWindow implements IBindingClient
   {
      public static const START_PRODUCTION:String = "startProduction";
      
      public static const STOP_PRODUCTION:String = "stopProduction";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         START_PRODUCTION = "startProduction";
         if(_loc1_)
         {
            STOP_PRODUCTION = "stopProduction";
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr54);
         }
      }
      
      public static const INSTANT_PRODUCTION:String = "instantProduction";
      
      if(!_loc2_)
      {
         §§goto(addr54);
      }
      addr54:
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "closeButton":false,
         "controlBarGroup":false,
         "contentGroup":false,
         "backButton":false,
         "tabBar":false,
         "sideMenu":false,
         "titleDisplay":false
      };
      
      private var _1384168581blockedIcon:BriskImageDynaLib;
      
      private var _1322365109boostButton:MultistateButton;
      
      private var _988528383centerCardboard:BriskImageDynaLib;
      
      private var _1651530246centerImage:BriskImageDynaLib;
      
      private var _94849606costs:PriceComponent;
      
      private var _1897254003costsHeader:PostitHeaderComponent;
      
      private var _724131529currencyFeatureButton:DynamicImageButton;
      
      private var _1768900535effectFeatureButton:DynamicImageButton;
      
      private var _713468034effectHeader:ResidentialHeaderComponent;
      
      private var _911984155effectsComponent:StickyNoteComponent;
      
      private var _1678527680effectsList:List;
      
      private var _1840699177energyGroup:HGroup;
      
      private var _1464688417energyIcon:BriskImageDynaLib;
      
      private var _1836601012energyLabel:LocaLabel;
      
      private var _1415215337evaluationHeader:ResidentialHeaderComponent;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1708165014harvestOutcomeHeader:LocaLabel;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _2135689121itemLabel:LocaLabel;
      
      private var _899936824moodGroup:HGroup;
      
      private var _306079728moodIcon:BriskImageDynaLib;
      
      private var _895838659moodLabel:LocaLabel;
      
      private var _1632688734neededGoodsGroup:Group;
      
      private var _1093736667needsList:List;
      
      private var _1531914933productionButton:MultistateButton;
      
      private var _1352315404productionTimer:TimerBarComponent;
      
      private var _758791194quadrillePaperGroup:Group;
      
      private var _677746547requiredResourcesHeader:ResidentialHeaderComponent;
      
      private var _75450170scrollLeftButton:DynamicImageButton;
      
      private var _1993162593scrollRightButton:DynamicImageButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var _1087758604upgradeFeatureButton:DynamicImageButton;
      
      private var _2007548268upgradeProgressComponent:UpgradeProgressComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ProductionDetailViewVo;
      
      private var _isDirtyData:Boolean = false;
      
      private var _instantFinishData:Object;
      
      private var _instantFinishDataDirty:Boolean = false;
      
      private var _currentGoodIndex:int = 0;
      
      private var _productionRunning:Boolean;
      
      private var _unhover:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ProductionPopup()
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
            if(!_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               addr165:
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
               }
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
                  addr173:
                  §§pop().§§slot[5]["init"](null);
                  if(!_loc4_)
                  {
                     addr185:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return ProductionPopup[param1];
                     },bindings,watchers);
                     if(!_loc4_)
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(!_loc4_)
                        {
                           addr213:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc3_ || Boolean(this))
                           {
                              addr235:
                              this.styleName = "production";
                              if(!_loc4_)
                              {
                                 this.showBackButton = false;
                                 addr255:
                                 if(_loc3_)
                                 {
                                    this.width = 785;
                                    if(_loc4_)
                                    {
                                    }
                                    addr275:
                                    §§push(§§newactivation());
                                 }
                                 this.mxmlContentFactory = new DeferredInstanceFromFunction(this._ProductionPopup_Array1_c);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              addr279:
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
                                       while(§§pop() < §§pop().§§slot[1].length)
                                       {
                                          Binding(bindings[i]).execute();
                                          if(_loc4_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(_loc3_ || _loc3_)
                                          {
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
                                             if(_loc3_ || _loc2_)
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(_loc4_ && _loc2_)
                                                {
                                                   break;
                                                }
                                                continue loop0;
                                             }
                                             continue;
                                          }
                                          continue loop1;
                                       }
                                       return;
                                    }
                                 }
                              }
                           }
                        }
                        addr250:
                        this.height = 430;
                        if(!_loc4_)
                        {
                           §§goto(addr255);
                        }
                        §§goto(addr279);
                     }
                  }
                  this.addEventListener("addedToStage",this.___ProductionPopup_PaperPopupWindow1_addedToStage);
                  if(!(_loc4_ && _loc1_))
                  {
                     §§goto(addr275);
                  }
                  §§goto(addr279);
               }
               §§pop().§§slot[4] = 0;
               §§goto(addr279);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && _loc2_))
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc2_))
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc4_ && _loc3_))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc4_)
                        {
                           super();
                           if(_loc4_)
                           {
                           }
                           §§goto(addr250);
                        }
                        §§goto(addr213);
                     }
                     addr93:
                     §§push(§§newactivation());
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§pop().§§slot[1] = this._ProductionPopup_bindingsSetup();
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                           }
                           addr151:
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_productionBook_ui_components_ProductionPopupWatcherSetupUtil");
                           if(!_loc4_)
                           {
                              §§goto(addr165);
                           }
                           §§goto(addr185);
                        }
                     }
                     §§goto(addr165);
                  }
                  addr133:
                  if(_watcherSetupUtil == null)
                  {
                     if(!(_loc4_ && _loc1_))
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || Boolean(this))
                        {
                           §§goto(addr151);
                        }
                        §§goto(addr173);
                     }
                     §§goto(addr250);
                  }
                  §§goto(addr185);
               }
               §§goto(addr235);
            }
            mx_internal::_document = this;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr93);
            }
            §§goto(addr235);
         }
         §§pop().§§slot[2] = [];
         if(!_loc4_)
         {
            §§push(§§newactivation());
            if(_loc3_ || _loc3_)
            {
               §§pop().§§slot[3] = this;
               if(_loc3_)
               {
                  §§goto(addr133);
               }
               §§goto(addr173);
            }
            §§goto(addr151);
         }
         §§goto(addr235);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            ProductionPopup._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleAdded() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.addEventListener(FlexEvent.CREATION_COMPLETE,this.handleCreationComplete);
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            this.removeEventListener(FlexEvent.CREATION_COMPLETE,this.handleCreationComplete);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(this.requiredResourcesHeader);
               if(!_loc3_)
               {
                  §§pop().textLabel.setStyle("fontSize",11);
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(this);
                     §§push(LocaUtils);
                     §§push("rcl.playfielditems.name");
                     §§push("rcl.playfielditems.name.");
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(§§pop() + this._data.localeId);
                     }
                     §§pop().title = §§pop().getString(§§pop(),§§pop());
                     if(_loc4_)
                     {
                     }
                     addr164:
                     this.productionButton.addEventListener(MouseEvent.CLICK,this.productionClick);
                     if(_loc4_)
                     {
                        addr173:
                        this.upgradeFeatureButton.visible = this.upgradeFeatureButton.enabled = false;
                     }
                  }
                  addr107:
                  this.harvestOutcomeHeader.text = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.productionOutcome");
                  if(!_loc3_)
                  {
                     this.effectHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.effects");
                     if(!_loc3_)
                     {
                        this.productionTimer.addEventListener(Event.CLOSE,this.handleClose);
                        if(_loc4_ || _loc2_)
                        {
                           addr139:
                           this.scrollLeftButton.addEventListener(MouseEvent.CLICK,this.handleScrollLeft);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr173);
                        }
                     }
                     this.scrollRightButton.addEventListener(MouseEvent.CLICK,this.handleScrollRight);
                     addr148:
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr164);
               }
               §§pop().text = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.needs");
               addr79:
               if(_loc4_)
               {
                  this.costsHeader.text = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.costs");
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr139);
               }
               §§goto(addr107);
            }
            return;
         }
         this.flavorText.text = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.flavorText");
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr79);
            §§push(this.requiredResourcesHeader);
         }
         §§goto(addr148);
      }
      
      private function onBalanceFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            dispatchEvent(new Event("openBalanceFeature",true,true));
         }
      }
      
      private function onCurrencyFeatureClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event("openCurrencyFeature",true,true));
         }
      }
      
      private function onUpgradeFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event("openUpgradeFeature",true,true));
         }
      }
      
      private function productionClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(this._productionRunning)
            {
               if(!(_loc2_ && _loc2_))
               {
                  dispatchEvent(new Event(STOP_PRODUCTION));
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            else
            {
               dispatchEvent(new Event(START_PRODUCTION));
            }
            §§goto(addr63);
         }
         addr63:
      }
      
      private function handleScrollLeft(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            var _loc2_:* = this;
            §§push(_loc2_._currentGoodIndex);
            if(!_loc5_)
            {
               §§push(§§pop() - 1);
            }
            var _loc3_:* = §§pop();
            if(_loc4_)
            {
               _loc2_._currentGoodIndex = _loc3_;
            }
            if(_loc4_)
            {
               this.displayGood();
               if(_loc5_)
               {
               }
            }
            this.checkNavigationButtons();
         }
      }
      
      private function handleScrollRight(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            var _loc2_:* = this;
            §§push(_loc2_._currentGoodIndex);
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(§§pop() + 1);
            }
            var _loc3_:* = §§pop();
            if(_loc4_)
            {
               _loc2_._currentGoodIndex = _loc3_;
            }
            if(_loc4_ || _loc3_)
            {
               this.displayGood();
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this.checkNavigationButtons();
         addr72:
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            dispatchEvent(param1);
         }
      }
      
      private function handleUpgradeMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._isDirtyData = true;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr47);
         }
         this._unhover = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr47);
         }
         addr47:
         this.displayGood();
      }
      
      private function handleUpgradeMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ProductionGoodObjectVo = this._data.nextProductionDetail.productionOptions[this._currentGoodIndex] as ProductionGoodObjectVo;
         if(!(_loc4_ && Boolean(this)))
         {
            this.setOutputValues(_loc2_);
            if(!(_loc4_ && _loc3_))
            {
               this.setCosts(_loc2_);
               if(!_loc4_)
               {
                  this.setEffects(this._data.nextProductionDetail.energyEffect,this._data.nextProductionDetail.moodEffect);
               }
            }
         }
      }
      
      public function set data(param1:ProductionDetailViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc3_)
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                     this._isDirtyData = true;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr48);
         }
         invalidateProperties();
         addr48:
      }
      
      public function set instantFinishData(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            if(!RandomUtilities.isEqual(this._instantFinishData,param1))
            {
               if(!_loc2_)
               {
                  this._instantFinishData = param1;
                  if(!_loc2_)
                  {
                     this._instantFinishDataDirty = true;
                     if(!_loc2_)
                     {
                        invalidateProperties();
                     }
                  }
               }
            }
         }
      }
      
      public function get data() : ProductionDetailViewVo
      {
         return this._data;
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UpgradeProgressVo = null;
         if(!(_loc2_ && _loc3_))
         {
            super.commitProperties();
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§push(this._isDirtyData);
               if(!(_loc2_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§push(this.upgradeProgressComponent);
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                        addr91:
                        §§push(§§pop().buyButton);
                        if(_loc3_)
                        {
                           §§pop().removeEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
                           addr144:
                           if(_loc3_)
                           {
                              addr103:
                              §§push(this.upgradeProgressComponent.buyButton);
                           }
                           _loc1_ = new UpgradeProgressVo();
                           if(!(_loc2_ && _loc3_))
                           {
                              _loc1_.currentProgress = this._data.harvestCount;
                              if(_loc3_)
                              {
                                 _loc1_.hasEnoughMoney = this._data.hasEnoughDD;
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                                 addr520:
                                 this.displayGood();
                                 if(!_loc2_)
                                 {
                                    addr524:
                                    this.checkNavigationButtons();
                                    if(_loc3_ || _loc2_)
                                    {
                                       addr533:
                                       §§push(this._data);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          addr624:
                                          if(§§pop().nextProductionDetail)
                                          {
                                             if(_loc2_)
                                             {
                                             }
                                             addr590:
                                             §§push(this.upgradeProgressComponent);
                                             if(!_loc2_)
                                             {
                                                addr612:
                                                §§push(§§pop().buyButton);
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
                                                   if(!_loc2_)
                                                   {
                                                      addr609:
                                                      §§push(this.upgradeProgressComponent);
                                                   }
                                                }
                                                §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                                                if(_loc2_ && _loc2_)
                                                {
                                                }
                                             }
                                             addr611:
                                             §§goto(addr612);
                                             §§push(§§pop().buyButton);
                                          }
                                          this.setTooltips();
                                       }
                                       addr548:
                                       if(§§pop().productionFieldObjectVo.upgradeReady)
                                       {
                                          if(_loc3_ || _loc3_)
                                          {
                                             addr558:
                                             §§push(this.upgradeProgressComponent);
                                             if(_loc3_ || Boolean(_loc1_))
                                             {
                                                addr567:
                                                §§pop().addEventListener(MouseEvent.MOUSE_OVER,this.handleUpgradeMouseOver);
                                                if(_loc3_ || Boolean(_loc1_))
                                                {
                                                   addr579:
                                                   §§push(this.upgradeProgressComponent);
                                                   if(!_loc2_)
                                                   {
                                                      addr583:
                                                      §§pop().addEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      §§goto(addr624);
                                                   }
                                                }
                                             }
                                             §§goto(addr611);
                                          }
                                          §§goto(addr609);
                                       }
                                       §§goto(addr590);
                                    }
                                    this._isDirtyData = false;
                                    if(_loc2_ && Boolean(this))
                                    {
                                    }
                                 }
                                 addr546:
                                 §§goto(addr548);
                                 §§push(this._data);
                                 addr424:
                              }
                              _loc1_.neededProgress = this._data.upgradeCountTotal;
                              if(_loc3_)
                              {
                                 _loc1_.price = this._data.upgradePrice;
                                 if(_loc3_ || _loc2_)
                                 {
                                    _loc1_.upgradeCurrentLevel = this._data.upgradeCurrentLevel;
                                    if(_loc3_ || Boolean(this))
                                    {
                                       _loc1_.upgradeMaxLevel = this._data.upgradeMaxLevel;
                                       if(!_loc2_)
                                       {
                                          _loc1_.upgradeNextLevel = this._data.upgradeNextLevel;
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(this.upgradeProgressComponent);
                                             if(!_loc2_)
                                             {
                                                §§pop().data = _loc1_;
                                                if(_loc3_ || Boolean(_loc1_))
                                                {
                                                   §§push(this.upgradeProgressComponent);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(§§pop().buyButton);
                                                      if(_loc3_ || Boolean(_loc1_))
                                                      {
                                                         §§pop().showSparkle = true;
                                                         if(_loc3_ || _loc3_)
                                                         {
                                                         }
                                                         addr300:
                                                         §§push(this._currentGoodIndex >= this._data.productionOptions.length);
                                                         if(!_loc2_)
                                                         {
                                                            addr309:
                                                            if(§§pop())
                                                            {
                                                               if(_loc3_)
                                                               {
                                                                  this._currentGoodIndex = 0;
                                                                  if(_loc2_)
                                                                  {
                                                                  }
                                                                  §§goto(addr624);
                                                               }
                                                               addr488:
                                                               §§push(this.productionButton);
                                                               if(_loc3_ || Boolean(_loc1_))
                                                               {
                                                                  addr498:
                                                                  §§pop().styleName = "abort";
                                                                  if(_loc2_ && _loc3_)
                                                                  {
                                                                  }
                                                                  §§goto(addr609);
                                                               }
                                                               §§pop().toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.button.cancel");
                                                               if(_loc2_ && Boolean(this))
                                                               {
                                                               }
                                                               §§goto(addr624);
                                                            }
                                                            §§push(this._data);
                                                            if(_loc3_)
                                                            {
                                                               if(§§pop().harvestEndTime == 0)
                                                               {
                                                                  if(_loc3_)
                                                                  {
                                                                     this._productionRunning = false;
                                                                     if(_loc2_)
                                                                     {
                                                                     }
                                                                     §§goto(addr488);
                                                                  }
                                                                  §§goto(addr546);
                                                               }
                                                               else
                                                               {
                                                                  this._productionRunning = true;
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§push(this.productionButton);
                                                                     if(_loc3_)
                                                                     {
                                                                        addr434:
                                                                        §§push("gui_popups_paperPopup");
                                                                        if(_loc3_ || _loc2_)
                                                                        {
                                                                           addr442:
                                                                           §§pop().libNameLeft = §§pop();
                                                                           if(_loc3_)
                                                                           {
                                                                              addr445:
                                                                              §§push(this.productionButton);
                                                                              if(!_loc2_)
                                                                              {
                                                                                 addr449:
                                                                                 §§push("button_icon_cancel");
                                                                                 if(!(_loc2_ && Boolean(this)))
                                                                                 {
                                                                                    §§pop().imageNameLeft = §§pop();
                                                                                    if(!(_loc2_ && _loc2_))
                                                                                    {
                                                                                       §§push(this.productionButton);
                                                                                       if(_loc3_ || Boolean(_loc1_))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr609);
                                                                                 }
                                                                              }
                                                                              §§push(LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.stopProduction"));
                                                                              if(_loc3_ || Boolean(_loc1_))
                                                                              {
                                                                                 addr485:
                                                                                 §§pop().label = §§pop();
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    §§goto(addr488);
                                                                                 }
                                                                              }
                                                                              §§goto(addr488);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr498);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr533);
                                                      }
                                                      §§goto(addr612);
                                                   }
                                                   §§goto(addr583);
                                                }
                                                this._currentGoodIndex = this._data.currentProductionIndex;
                                                if(_loc3_ || _loc2_)
                                                {
                                                   §§push(this._currentGoodIndex);
                                                   if(_loc3_ || Boolean(_loc1_))
                                                   {
                                                      §§push(§§pop() == -1);
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc2_)
                                                            {
                                                               §§pop();
                                                               if(!(_loc2_ && _loc2_))
                                                               {
                                                                  §§goto(addr300);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr309);
                                                      }
                                                      §§goto(addr533);
                                                   }
                                                   §§goto(addr300);
                                                }
                                                §§goto(addr579);
                                             }
                                             §§goto(addr567);
                                          }
                                          §§goto(addr524);
                                       }
                                       §§goto(addr520);
                                    }
                                    §§push(this.productionButton);
                                    if(_loc3_)
                                    {
                                       §§push("gui_popups_productionPopup");
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§pop().libNameLeft = §§pop();
                                          if(_loc3_)
                                          {
                                             §§push(this.productionButton);
                                             if(!_loc2_)
                                             {
                                                §§push("button_icon_startproduction");
                                                if(_loc2_ && _loc3_)
                                                {
                                                }
                                                addr398:
                                                §§pop().styleName = §§pop();
                                                if(_loc2_)
                                                {
                                                }
                                                §§goto(addr590);
                                             }
                                             addr377:
                                             §§push(LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.startProduction"));
                                             if(!_loc2_)
                                             {
                                                §§pop().label = §§pop();
                                                if(_loc3_)
                                                {
                                                   §§push(this.productionButton);
                                                   if(_loc3_ || _loc3_)
                                                   {
                                                      §§push("");
                                                      if(!_loc2_)
                                                      {
                                                         §§goto(addr398);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr442);
                                                      }
                                                   }
                                                   §§goto(addr488);
                                                }
                                                §§goto(addr520);
                                             }
                                             §§goto(addr485);
                                          }
                                          §§goto(addr558);
                                       }
                                       §§pop().imageNameLeft = §§pop();
                                       if(!(_loc2_ && Boolean(_loc1_)))
                                       {
                                          §§push(this.productionButton);
                                          if(!_loc2_)
                                          {
                                             §§goto(addr377);
                                          }
                                          §§goto(addr488);
                                       }
                                       §§goto(addr524);
                                    }
                                    else
                                    {
                                       §§goto(addr434);
                                    }
                                 }
                                 §§goto(addr524);
                              }
                              §§goto(addr488);
                              §§push(this.productionButton);
                           }
                           §§push(this.productionButton);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.button.start"));
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§pop().toolTip = §§pop();
                                 if(_loc3_)
                                 {
                                    §§goto(addr424);
                                 }
                                 else
                                 {
                                    §§goto(addr445);
                                 }
                              }
                              §§goto(addr488);
                           }
                           §§goto(addr449);
                        }
                        §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                        if(_loc3_ || _loc3_)
                        {
                           if(this._data)
                           {
                              if(_loc3_ || _loc2_)
                              {
                              }
                              §§goto(addr672);
                           }
                           §§goto(addr524);
                        }
                        this.evaluationHeader.text = LocaUtils.getString("rcl.booklayer.residential","rcl.booklayer.residential.currentUpgrade",[this._data.upgradeCurrentLevel]);
                        if(_loc3_ || _loc2_)
                        {
                           §§goto(addr144);
                        }
                     }
                     §§push(this.upgradeProgressComponent);
                     if(_loc3_)
                     {
                        §§pop().removeEventListener(MouseEvent.MOUSE_OUT,this.handleUpgradeMouseOut);
                        if(!_loc2_)
                        {
                           §§push(this.upgradeProgressComponent);
                           if(_loc3_ || Boolean(this))
                           {
                              §§goto(addr91);
                           }
                        }
                     }
                     §§goto(addr103);
                  }
                  §§push(this._instantFinishDataDirty);
               }
               if(§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr651:
                  this.infoLabel.text = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.boostLabel",[this._instantFinishData.cost[this._currentGoodIndex]]);
                  if(!(_loc2_ && _loc2_))
                  {
                     addr672:
                     §§push(this.boostButton);
                     if(!_loc2_)
                     {
                        §§pop().showPlus = this._instantFinishData.cost[this._currentGoodIndex] > this._instantFinishData.rcStock;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr710);
                     }
                     §§pop().priceToConfirm = this._instantFinishData.cost[this._currentGoodIndex];
                     §§goto(addr710);
                  }
               }
               §§goto(addr710);
            }
            §§goto(addr672);
            §§push(this.boostButton);
         }
         this._instantFinishDataDirty = false;
         if(!_loc2_)
         {
            §§goto(addr651);
         }
         addr710:
      }
      
      private function displayGood() : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:GoodRequireVo = null;
         var _loc5_:ProductionNeedVo = null;
         var _loc6_:* = null;
         var _loc1_:ProductionGoodObjectVo = this._data.productionOptions[this._currentGoodIndex] as ProductionGoodObjectVo;
         if(_loc9_)
         {
            §§push(_loc1_.config);
            if(_loc9_)
            {
               addr154:
               §§push(§§pop().isEventGood);
               if(!(_loc10_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(!(_loc10_ && Boolean(this)))
                     {
                        §§push(this.centerCardboard);
                        if(!_loc10_)
                        {
                           §§push("eventgood_cardboard_big");
                           if(!(_loc10_ && Boolean(_loc1_)))
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(!_loc10_)
                              {
                                 addr203:
                                 §§push(this.centerImage);
                                 if(_loc9_ || Boolean(_loc1_))
                                 {
                                    §§push(this._data);
                                    if(!(_loc10_ && Boolean(this)))
                                    {
                                       §§push(§§pop().currentRunningEventGfxId);
                                       if(_loc9_)
                                       {
                                          §§pop().dynaSWFFileName = §§pop().toString();
                                          if(!_loc10_)
                                          {
                                             addr127:
                                             §§push(this.centerImage);
                                             if(_loc9_)
                                             {
                                                §§push(this._data);
                                             }
                                             §§push("large_");
                                             if(!_loc10_)
                                             {
                                                §§push(_loc1_.gfxId);
                                                if(!(_loc10_ && Boolean(_loc3_)))
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(!(_loc10_ && Boolean(_loc3_)))
                                                   {
                                                      §§pop().dynaBmpSourceName = §§pop();
                                                      if(_loc10_)
                                                      {
                                                         addr186:
                                                         §§push(this.centerImage);
                                                         if(_loc9_)
                                                         {
                                                            §§push("gui_popups_largeGoodIcons");
                                                            if(_loc9_)
                                                            {
                                                               §§pop().dynaLibName = §§pop();
                                                               addr217:
                                                               if(_loc9_ || Boolean(this))
                                                               {
                                                                  addr201:
                                                                  §§push(this.centerImage);
                                                               }
                                                               this.setCosts(_loc1_);
                                                            }
                                                            addr211:
                                                            §§push(_loc1_.gfxId);
                                                         }
                                                      }
                                                   }
                                                }
                                                §§push(§§pop() + §§pop());
                                             }
                                             §§pop().dynaBmpSourceName = §§pop();
                                             if(_loc9_)
                                             {
                                                §§goto(addr217);
                                             }
                                          }
                                          addr220:
                                          var _loc2_:Array = new Array();
                                          for each(_loc3_ in _loc1_.requiredGoods)
                                          {
                                             if(_loc9_ || Boolean(_loc3_))
                                             {
                                                _loc6_ = "";
                                                if(!(_loc10_ && Boolean(_loc1_)))
                                                {
                                                   if(!_loc3_.goodObjectVo.isEventGood)
                                                   {
                                                      if(_loc9_ || Boolean(this))
                                                      {
                                                         §§push(LocaUtils.getString(String("rcl.goods.goodname"),String("rcl.goods.goodname." + _loc3_.goodObjectVo.localeId)));
                                                         if(!_loc10_)
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc10_ && Boolean(_loc1_))
                                                            {
                                                               addr338:
                                                               §§push(§§pop());
                                                            }
                                                         }
                                                         _loc6_ = §§pop();
                                                         if(_loc9_ || Boolean(this))
                                                         {
                                                         }
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(LocaUtils.getString(String("rcl.citysquarequests." + this._data.currentRunningEventLocaleId),String("rcl.citysquarequests." + this._data.currentRunningEventLocaleId + ".goods.goodname." + _loc3_.goodObjectVo.localeId)));
                                                      if(_loc9_)
                                                      {
                                                         §§goto(addr338);
                                                      }
                                                   }
                                                   _loc6_ = §§pop();
                                                   if(_loc9_ || Boolean(_loc3_))
                                                   {
                                                      _loc2_.push(new ProductionNeedVo(this._data.currentRunningEventGfxId.toString(),this._data.currentRunningEventGfxId.toString() + "_gui_popups_smallGoodIcons","small_" + _loc3_.goodObjectVo.gfxId,_loc3_.goodObjectVo.playerStock,_loc3_.requiredAmount,_loc6_));
                                                   }
                                                   continue;
                                                }
                                                addr313:
                                                continue;
                                             }
                                             _loc2_.push(new ProductionNeedVo("gui_popups_smallGoodIcons","gui_popups_smallGoodIcons","small_" + _loc3_.goodObjectVo.gfxId,_loc3_.goodObjectVo.playerStock,_loc3_.requiredAmount,_loc6_));
                                             if(!_loc9_)
                                             {
                                                continue;
                                             }
                                             §§goto(addr313);
                                          }
                                          if(!(_loc10_ && Boolean(this)))
                                          {
                                             if(_loc2_.length == 0)
                                             {
                                                if(_loc10_)
                                                {
                                                   addr407:
                                                   this.needsList.dataProvider = new ArrayCollection(_loc2_);
                                                }
                                             }
                                             else
                                             {
                                                this.neededGoodsGroup.visible = true;
                                                if(!_loc10_)
                                                {
                                                   §§goto(addr407);
                                                }
                                             }
                                             addr413:
                                             var _loc4_:TimerBarComponentVo = new TimerBarComponentVo();
                                             _loc4_.cycleLength = _loc1_.productionTime;
                                             if(!_loc10_)
                                             {
                                                §§push(_loc4_);
                                                §§push(this._data.harvestEndTime);
                                                if(_loc9_)
                                                {
                                                   §§push(§§pop() - _loc4_.cycleLength);
                                                }
                                                §§pop().startTime = §§pop();
                                                if(!_loc10_)
                                                {
                                                   _loc4_.currentTime = this._data.harvestCurrentTime;
                                                   if(!_loc10_)
                                                   {
                                                      _loc4_.targetTime = this._data.harvestEndTime;
                                                      addr638:
                                                      if(!(_loc10_ && Boolean(_loc1_)))
                                                      {
                                                         _loc4_.waitingForStart = this._data.harvestEndTime == 0;
                                                         if(_loc9_)
                                                         {
                                                            §§goto(addr780);
                                                         }
                                                         addr780:
                                                         §§push(this._data.globalUserLevel);
                                                         if(_loc9_ || Boolean(this))
                                                         {
                                                            if(§§pop() < _loc1_.config.userLevelRequired)
                                                            {
                                                               if(_loc9_)
                                                               {
                                                                  _loc4_.userMayStart = false;
                                                                  if(_loc9_)
                                                                  {
                                                                     addr677:
                                                                     §§push(this.blockedIcon);
                                                                     if(!_loc10_)
                                                                     {
                                                                        addr695:
                                                                        §§push(true);
                                                                        if(_loc9_ || Boolean(_loc1_))
                                                                        {
                                                                           §§pop().visible = §§pop();
                                                                           addr706:
                                                                           if(_loc9_ || Boolean(_loc3_))
                                                                           {
                                                                              TweenMax.to(this.centerImage,0,{
                                                                                 "colorMatrixFilter":{"saturation":0},
                                                                                 "colorTransform":{
                                                                                    "tint":14473659,
                                                                                    "tintAmount":0.74
                                                                                 }
                                                                              });
                                                                              addr673:
                                                                              if(!_loc10_)
                                                                              {
                                                                                 §§push(this.itemLabel);
                                                                                 if(_loc9_)
                                                                                 {
                                                                                    §§push(true);
                                                                                    if(!(_loc10_ && Boolean(_loc2_)))
                                                                                    {
                                                                                       §§pop().includeInLayout = §§pop();
                                                                                       if(_loc10_ && Boolean(_loc2_))
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr687:
                                                                                    §§pop().includeInLayout = §§pop();
                                                                                    if(_loc10_ && Boolean(_loc3_))
                                                                                    {
                                                                                    }
                                                                                    addr763:
                                                                                    TweenMax.to(this.centerImage,0,{
                                                                                       "colorMatrixFilter":{"saturation":1},
                                                                                       "colorTransform":{
                                                                                          "tint":14473659,
                                                                                          "tintAmount":0
                                                                                       }
                                                                                    });
                                                                                 }
                                                                                 addr698:
                                                                                 §§pop().visible = false;
                                                                                 addr697:
                                                                                 if(_loc9_ || Boolean(_loc1_))
                                                                                 {
                                                                                 }
                                                                                 addr732:
                                                                                 §§push(this.boostButton);
                                                                                 if(_loc9_ || Boolean(_loc3_))
                                                                                 {
                                                                                    addr755:
                                                                                    §§push(true);
                                                                                    if(_loc9_ || Boolean(_loc3_))
                                                                                    {
                                                                                       addr749:
                                                                                       §§pop().visible = §§pop();
                                                                                       if(_loc9_)
                                                                                       {
                                                                                          addr752:
                                                                                          §§push(this.boostButton);
                                                                                       }
                                                                                    }
                                                                                    §§pop().includeInLayout = §§pop();
                                                                                    if(_loc9_ || Boolean(this))
                                                                                    {
                                                                                       §§goto(addr763);
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr755);
                                                                                 §§push(true);
                                                                              }
                                                                           }
                                                                           §§push(this.productionTimer);
                                                                           if(!_loc10_)
                                                                           {
                                                                              addr710:
                                                                              §§push(true);
                                                                              if(_loc9_ || Boolean(_loc3_))
                                                                              {
                                                                                 addr718:
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 if(_loc9_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr732);
                                                                              }
                                                                              addr724:
                                                                              §§pop().visible = §§pop();
                                                                              if(!(_loc10_ && Boolean(_loc1_)))
                                                                              {
                                                                                 §§goto(addr732);
                                                                              }
                                                                              §§goto(addr752);
                                                                           }
                                                                           §§goto(addr724);
                                                                           §§push(true);
                                                                        }
                                                                        §§goto(addr697);
                                                                        §§push(this.itemLabel);
                                                                     }
                                                                     §§pop().visible = §§pop();
                                                                     if(!_loc10_)
                                                                     {
                                                                        §§push(this.itemLabel);
                                                                        if(!_loc10_)
                                                                        {
                                                                           addr684:
                                                                           §§push(false);
                                                                           if(_loc9_)
                                                                           {
                                                                              §§goto(addr687);
                                                                           }
                                                                        }
                                                                        §§goto(addr698);
                                                                     }
                                                                     §§goto(addr695);
                                                                  }
                                                                  addr653:
                                                                  §§push(this.boostButton);
                                                                  if(!(_loc10_ && Boolean(_loc3_)))
                                                                  {
                                                                     §§push(false);
                                                                     if(_loc9_ || Boolean(_loc2_))
                                                                     {
                                                                        §§pop().includeInLayout = §§pop();
                                                                        if(_loc9_)
                                                                        {
                                                                           §§goto(addr673);
                                                                        }
                                                                     }
                                                                     §§goto(addr755);
                                                                  }
                                                                  §§goto(addr698);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               §§push(this.blockedIcon);
                                                            }
                                                            §§goto(addr677);
                                                            §§push(false);
                                                         }
                                                         for each(_loc5_ in _loc2_)
                                                         {
                                                            if(!_loc5_.available)
                                                            {
                                                               if(_loc9_ || Boolean(_loc2_))
                                                               {
                                                                  _loc4_.userMayStart = false;
                                                               }
                                                               break;
                                                            }
                                                         }
                                                         if(!(_loc10_ && Boolean(_loc2_)))
                                                         {
                                                            §§push(_loc4_.userMayStart);
                                                            if(_loc9_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc9_ || Boolean(_loc1_))
                                                                  {
                                                                     §§push(this._productionRunning);
                                                                     if(_loc10_)
                                                                     {
                                                                     }
                                                                     addr849:
                                                                     if(!§§pop())
                                                                     {
                                                                        if(!_loc10_)
                                                                        {
                                                                           this.productionTimer.data = _loc4_;
                                                                           §§goto(addr994);
                                                                        }
                                                                     }
                                                                     this._unhover = false;
                                                                     if(_loc10_)
                                                                     {
                                                                     }
                                                                     §§goto(addr966);
                                                                  }
                                                                  this.setOutputValues(_loc1_);
                                                                  if(!_loc10_)
                                                                  {
                                                                     §§goto(addr994);
                                                                  }
                                                                  §§goto(addr966);
                                                               }
                                                               addr847:
                                                               §§goto(addr849);
                                                               §§push(this._unhover);
                                                            }
                                                            if(!§§pop())
                                                            {
                                                               if(_loc9_)
                                                               {
                                                                  _loc4_.userMayStart = this.costs.affordable;
                                                                  if(_loc10_ && Boolean(_loc2_))
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr966);
                                                            }
                                                            §§goto(addr847);
                                                         }
                                                         this.infoLabel.text = LocaUtils.getString("rcl.productionlayer","rcl.productionlayer.boostLabel",[this._instantFinishData.cost[this._currentGoodIndex]]);
                                                         if(!(_loc10_ && Boolean(_loc2_)))
                                                         {
                                                            §§push(this.boostButton);
                                                            if(!_loc10_)
                                                            {
                                                               §§goto(addr953);
                                                            }
                                                            §§goto(addr968);
                                                         }
                                                         addr994:
                                                         if(_loc9_)
                                                         {
                                                            §§push(this.boostButton);
                                                            if(!_loc10_)
                                                            {
                                                               §§push(this.productionButton);
                                                               if(!_loc10_)
                                                               {
                                                                  §§push(_loc4_.userMayStart);
                                                                  if(_loc9_ || Boolean(_loc1_))
                                                                  {
                                                                     §§push(!§§pop());
                                                                     if(!(_loc10_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(_loc9_ || Boolean(_loc2_))
                                                                        {
                                                                           if(§§pop())
                                                                           {
                                                                              if(_loc10_ && Boolean(_loc1_))
                                                                              {
                                                                              }
                                                                              addr909:
                                                                              §§push(§§pop());
                                                                              if(_loc9_)
                                                                              {
                                                                              }
                                                                              addr913:
                                                                              §§push(§§pop());
                                                                           }
                                                                        }
                                                                        var _loc7_:* = §§pop();
                                                                        §§pop().enabled = §§pop();
                                                                        §§push(_loc7_);
                                                                        if(_loc9_)
                                                                        {
                                                                           §§pop().enabled = §§pop();
                                                                           if(_loc9_)
                                                                           {
                                                                           }
                                                                        }
                                                                        addr963:
                                                                        §§pop().showPlus = §§pop();
                                                                        if(_loc9_)
                                                                        {
                                                                           this.boostButton.priceToConfirm = this._instantFinishData.cost[this._currentGoodIndex];
                                                                           addr966:
                                                                           addr968:
                                                                           if(_loc10_ && Boolean(_loc1_))
                                                                           {
                                                                           }
                                                                           §§goto(addr1002);
                                                                        }
                                                                     }
                                                                     §§pop();
                                                                  }
                                                                  addr912:
                                                                  §§goto(addr913);
                                                                  §§push(!§§pop());
                                                               }
                                                               §§push(_loc4_.waitingForStart);
                                                               if(_loc9_ || Boolean(this))
                                                               {
                                                                  §§goto(addr909);
                                                               }
                                                               §§goto(addr912);
                                                            }
                                                            addr953:
                                                            §§goto(addr963);
                                                            §§push(this._instantFinishData.cost[this._currentGoodIndex] > this._instantFinishData.rcStock);
                                                         }
                                                         this.setEffects(this._data.energyEffect,this._data.moodEffect);
                                                         addr1002:
                                                         return;
                                                         §§push(0);
                                                      }
                                                      §§push(this.boostButton);
                                                      if(!_loc10_)
                                                      {
                                                         §§push(false);
                                                         if(_loc9_ || Boolean(_loc2_))
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(!_loc10_)
                                                            {
                                                               §§goto(addr653);
                                                            }
                                                            else
                                                            {
                                                               §§goto(addr706);
                                                            }
                                                         }
                                                         §§goto(addr749);
                                                      }
                                                      §§goto(addr698);
                                                   }
                                                   §§push(this.itemLabel);
                                                   if(_loc9_ || Boolean(_loc3_))
                                                   {
                                                      §§push(true);
                                                      if(_loc9_ || Boolean(_loc2_))
                                                      {
                                                         §§pop().visible = §§pop();
                                                         if(!(_loc10_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(this.itemLabel);
                                                            if(!_loc9_)
                                                            {
                                                               §§goto(addr684);
                                                            }
                                                            §§goto(addr698);
                                                         }
                                                         §§goto(addr687);
                                                      }
                                                      §§goto(addr698);
                                                   }
                                                   §§push(StringUtil);
                                                   §§push(LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.requiredLevel"));
                                                   §§push("<font size=\'18\'>");
                                                   if(!(_loc10_ && Boolean(_loc3_)))
                                                   {
                                                      §§push(§§pop() + _loc1_.config.userLevelRequired);
                                                      if(_loc9_ || Boolean(this))
                                                      {
                                                         §§push(§§pop() + "</font>");
                                                      }
                                                   }
                                                   §§pop().text = §§pop().substitute(§§pop(),§§pop());
                                                   if(_loc9_)
                                                   {
                                                      §§push(this.productionTimer);
                                                      if(!_loc10_)
                                                      {
                                                         §§push(false);
                                                         if(!(_loc10_ && Boolean(_loc2_)))
                                                         {
                                                            §§pop().includeInLayout = §§pop();
                                                            if(!(_loc10_ && Boolean(_loc3_)))
                                                            {
                                                               §§push(this.productionTimer);
                                                               if(_loc9_)
                                                               {
                                                                  §§push(false);
                                                                  if(_loc9_)
                                                                  {
                                                                     §§pop().visible = §§pop();
                                                                     if(!_loc10_)
                                                                     {
                                                                        §§goto(addr638);
                                                                     }
                                                                     §§goto(addr687);
                                                                  }
                                                               }
                                                               §§goto(addr710);
                                                            }
                                                            §§goto(addr698);
                                                         }
                                                         §§goto(addr718);
                                                      }
                                                      §§goto(addr706);
                                                   }
                                                }
                                             }
                                             §§goto(addr706);
                                             §§push(this.productionTimer);
                                          }
                                          this.neededGoodsGroup.visible = false;
                                          if(_loc10_ && Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr413);
                                       }
                                       addr101:
                                       §§push(§§pop() + "_gui_popups_largeGoodIcons");
                                       if(!(_loc10_ && Boolean(_loc2_)))
                                       {
                                          §§pop().dynaLibName = §§pop();
                                          if(!(_loc10_ && Boolean(_loc3_)))
                                          {
                                             §§push(this.centerImage);
                                             if(_loc9_ || Boolean(_loc1_))
                                             {
                                                §§goto(addr127);
                                             }
                                             else
                                             {
                                                addr182:
                                                §§pop().dynaSWFFileName = null;
                                                if(!_loc10_)
                                                {
                                                   §§goto(addr186);
                                                }
                                             }
                                             §§goto(addr217);
                                          }
                                          §§goto(addr201);
                                       }
                                       §§goto(addr127);
                                    }
                                    §§goto(addr101);
                                    §§push(§§pop().currentRunningEventGfxId);
                                 }
                                 §§push("large_");
                                 if(!(_loc10_ && Boolean(this)))
                                 {
                                    §§goto(addr211);
                                 }
                                 §§goto(addr127);
                              }
                           }
                           addr165:
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc10_ && Boolean(this))
                           {
                           }
                           §§goto(addr220);
                        }
                        addr164:
                        §§goto(addr165);
                        §§push("ressource_cardboard_big");
                     }
                     §§goto(addr217);
                  }
                  else
                  {
                     §§push(_loc1_.config);
                  }
                  addr162:
                  §§goto(addr164);
                  §§push(this.centerCardboard);
               }
               if(§§pop())
               {
                  if(_loc9_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr186);
               }
               §§goto(addr162);
            }
            §§goto(addr154);
            §§push(§§pop().isConstructionGood);
         }
         §§push(this.centerImage);
         if(!(_loc10_ && Boolean(this)))
         {
            §§goto(addr182);
         }
         §§goto(addr203);
      }
      
      private function checkNavigationButtons() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this._productionRunning)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr218:
                  §§push(this.scrollLeftButton);
                  if(!_loc2_)
                  {
                     §§push(false);
                     if(!_loc2_)
                     {
                        §§pop().enabled = §§pop();
                        if(!_loc2_)
                        {
                           §§push(this.scrollLeftButton);
                           if(_loc3_ || _loc2_)
                           {
                              §§push(false);
                              if(_loc3_)
                              {
                                 §§pop().visible = §§pop();
                                 if(!_loc2_)
                                 {
                                    §§push(this.scrollRightButton);
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§push(false);
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§pop().enabled = §§pop();
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr91);
                                       }
                                       §§goto(addr83);
                                    }
                                    addr75:
                                    §§push(false);
                                    if(!(_loc2_ && _loc3_))
                                    {
                                       addr83:
                                       §§pop().visible = §§pop();
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§goto(addr91);
                                       }
                                       else
                                       {
                                          addr158:
                                          §§push(this.scrollRightButton);
                                       }
                                       §§goto(addr91);
                                    }
                                    §§pop().visible = !§§pop();
                                    if(!_loc2_)
                                    {
                                       addr174:
                                       §§push(this.scrollLeftButton);
                                       if(!_loc2_)
                                       {
                                          §§push(this._currentGoodIndex);
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             §§push(0);
                                             if(_loc3_)
                                             {
                                                §§push(§§pop() <= §§pop());
                                                if(!(_loc2_ && _loc3_))
                                                {
                                                   §§push(!§§pop());
                                                   if(_loc3_ || _loc2_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr230);
                                             }
                                             §§goto(addr221);
                                          }
                                          addr220:
                                          addr221:
                                          §§push(§§pop() <= §§pop());
                                          if(_loc2_ && _loc1_)
                                          {
                                          }
                                          addr230:
                                          §§pop().visible = §§pop();
                                          addr91:
                                          this.boostButton.enabled = this.productionButton.enabled = true;
                                          if(_loc3_ || _loc3_)
                                          {
                                          }
                                          return;
                                          §§push(0);
                                       }
                                    }
                                 }
                                 §§goto(addr91);
                              }
                              §§pop().enabled = §§pop();
                              if(_loc3_)
                              {
                              }
                              §§goto(addr91);
                           }
                        }
                     }
                     §§goto(addr230);
                     §§push(!§§pop());
                  }
                  §§goto(addr220);
                  §§push(this._currentGoodIndex);
               }
               §§push(this.scrollRightButton);
               if(_loc3_)
               {
                  §§goto(addr75);
               }
            }
            else
            {
               §§push(this.scrollRightButton);
               if(_loc3_ || _loc2_)
               {
                  addr162:
                  §§push(this._currentGoodIndex);
                  if(_loc3_)
                  {
                     §§push(this._data);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(§§pop().productionOptions.length - 1);
                        if(_loc3_)
                        {
                           §§push(§§pop() >= §§pop());
                           if(_loc3_ || _loc3_)
                           {
                              §§push(!§§pop());
                              if(!_loc2_)
                              {
                                 §§pop().enabled = §§pop();
                                 if(!_loc2_)
                                 {
                                    §§goto(addr158);
                                 }
                                 §§goto(addr174);
                              }
                           }
                           §§goto(addr75);
                        }
                        addr167:
                        §§push(§§pop() >= §§pop());
                        if(_loc3_)
                        {
                        }
                        §§goto(addr75);
                     }
                     addr164:
                     §§goto(addr167);
                     §§push(§§pop().productionOptions.length - 1);
                  }
                  §§goto(addr164);
                  §§push(this._data);
               }
            }
            §§goto(addr162);
            §§push(this._currentGoodIndex);
         }
         §§goto(addr218);
         §§push(this.scrollLeftButton);
      }
      
      public function get currentGoodIndex() : int
      {
         return this._currentGoodIndex;
      }
      
      private function setEffects(param1:SimpleItemVo, param2:SimpleItemVo) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param1))
         {
            §§push(this.energyIcon);
            if(!_loc5_)
            {
               §§push(param1.imageId);
               if(!_loc5_)
               {
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc5_ && _loc3_)
                  {
                  }
                  addr41:
                  var _loc3_:* = "";
                  if(!_loc5_)
                  {
                     §§push(param1.colorModifier);
                     if(_loc4_)
                     {
                        §§push(0);
                        if(!(_loc5_ && Boolean(param2)))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(_loc4_ || Boolean(param2))
                              {
                                 addr253:
                                 §§push(this.energyLabel);
                                 if(_loc4_)
                                 {
                                    §§push("styleName");
                                    if(_loc4_)
                                    {
                                       §§push("outcomeNeutral");
                                       if(_loc4_ || Boolean(_loc3_))
                                       {
                                          §§pop().setStyle(§§pop(),§§pop());
                                          addr269:
                                          if(!_loc5_)
                                          {
                                             addr149:
                                             §§push(this.energyLabel);
                                          }
                                          §§push(this.moodLabel);
                                          if(_loc4_)
                                          {
                                             addr273:
                                             §§push("styleName");
                                             if(!_loc5_)
                                             {
                                                §§push("outcomePositive");
                                                if(!_loc5_)
                                                {
                                                   addr279:
                                                   §§pop().setStyle(§§pop(),§§pop());
                                                   if(!_loc5_)
                                                   {
                                                      addr282:
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                addr309:
                                                §§push("outcomeNegative");
                                             }
                                             §§pop().setStyle(§§pop(),§§pop());
                                             if(_loc5_ && Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          addr320:
                                          §§pop().text = _loc3_ + LocaUtils.getThousendSeperatedNumber(Math.abs(param2.amount));
                                       }
                                       else
                                       {
                                          addr125:
                                          §§pop().setStyle(§§pop(),§§pop());
                                          if(!_loc5_)
                                          {
                                             §§goto(addr149);
                                          }
                                       }
                                       §§goto(addr329);
                                    }
                                    addr318:
                                    §§goto(addr320);
                                    §§push(this.moodLabel);
                                 }
                                 §§pop().text = _loc3_ + LocaUtils.getThousendSeperatedNumber(Math.abs(param1.amount));
                                 if(_loc4_)
                                 {
                                    §§push(this.moodIcon);
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§push(param2.imageId);
                                       if(_loc4_)
                                       {
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(_loc4_ || Boolean(param2))
                                          {
                                             §§push(this.moodIcon);
                                          }
                                          §§goto(addr329);
                                       }
                                       §§goto(addr194);
                                    }
                                    addr194:
                                    §§pop().dynaLibName = §§pop();
                                    if(_loc4_)
                                    {
                                    }
                                    addr329:
                                    return;
                                    §§push(param2.dynaLibName);
                                 }
                                 §§push("+");
                                 if(_loc4_ || Boolean(param2))
                                 {
                                    addr261:
                                    _loc3_ = §§pop();
                                    if(_loc4_ || Boolean(param2))
                                    {
                                       §§goto(addr269);
                                    }
                                    §§goto(addr329);
                                 }
                                 else
                                 {
                                    addr284:
                                    _loc3_ = §§pop();
                                    if(_loc4_ || Boolean(param2))
                                    {
                                       addr292:
                                       §§push(this.moodLabel);
                                       if(_loc4_ || Boolean(this))
                                       {
                                          §§goto(addr309);
                                          §§push("styleName");
                                       }
                                       §§goto(addr269);
                                    }
                                 }
                                 §§goto(addr318);
                              }
                              else
                              {
                                 addr110:
                                 §§push(this.energyLabel);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push("styleName");
                                    if(_loc4_)
                                    {
                                       §§push("outcomePositive");
                                       if(!_loc5_)
                                       {
                                          §§goto(addr125);
                                       }
                                       §§goto(addr318);
                                    }
                                    addr146:
                                    §§pop().setStyle(§§pop(),§§pop());
                                    if(!_loc5_)
                                    {
                                       §§goto(addr149);
                                    }
                                    §§goto(addr318);
                                 }
                                 else
                                 {
                                    addr144:
                                    §§push("styleName");
                                 }
                              }
                              §§goto(addr146);
                              §§push("outcomeNegative");
                           }
                           else
                           {
                              §§push(param1.colorModifier);
                              if(_loc4_)
                              {
                              }
                           }
                           addr217:
                           §§push(0);
                           if(_loc4_)
                           {
                           }
                           addr250:
                           if(§§pop() > §§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§goto(addr253);
                              }
                              §§goto(addr282);
                           }
                           else
                           {
                              §§push("-");
                           }
                           §§goto(addr284);
                        }
                        if(§§pop() == §§pop())
                        {
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              addr228:
                              §§push(this.moodLabel);
                              if(!_loc5_)
                              {
                                 §§push("styleName");
                                 if(!_loc5_)
                                 {
                                    §§push("outcomeNeutral");
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       §§pop().setStyle(§§pop(),§§pop());
                                       if(_loc5_)
                                       {
                                          §§goto(addr253);
                                       }
                                       §§goto(addr318);
                                    }
                                    §§goto(addr279);
                                 }
                                 §§goto(addr309);
                              }
                              §§goto(addr273);
                           }
                           §§goto(addr292);
                        }
                        else
                        {
                           addr249:
                           §§goto(addr250);
                           §§push(param2.colorModifier);
                           §§push(0);
                        }
                        §§goto(addr284);
                     }
                     §§push(0);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        if(§§pop() > §§pop())
                        {
                           if(_loc4_ || Boolean(this))
                           {
                              §§push("+");
                              if(_loc4_)
                              {
                                 _loc3_ = §§pop();
                                 if(!_loc5_)
                                 {
                                    §§goto(addr110);
                                 }
                              }
                              addr205:
                              _loc3_ = §§pop();
                              if(_loc4_)
                              {
                                 §§push(param2.colorModifier);
                                 if(!(_loc5_ && Boolean(param1)))
                                 {
                                    §§goto(addr217);
                                 }
                                 §§goto(addr249);
                              }
                              §§goto(addr228);
                           }
                           §§goto(addr269);
                        }
                        else
                        {
                           §§push("-");
                           if(!_loc5_)
                           {
                              _loc3_ = §§pop();
                              if(_loc4_ || Boolean(param2))
                              {
                                 §§push(this.energyLabel);
                                 if(_loc4_)
                                 {
                                    §§goto(addr144);
                                 }
                                 §§goto(addr253);
                              }
                              §§goto(addr228);
                           }
                        }
                        §§goto(addr261);
                     }
                     §§goto(addr217);
                  }
                  §§push("");
                  if(_loc4_ || Boolean(_loc3_))
                  {
                     §§goto(addr205);
                  }
                  §§goto(addr261);
               }
               addr40:
               §§pop().dynaLibName = §§pop();
               §§goto(addr41);
            }
            addr38:
            §§goto(addr40);
            §§push(param1.dynaLibName);
         }
         §§goto(addr38);
         §§push(this.energyIcon);
      }
      
      private function setTooltips() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._data.upgradeCountTotal);
         if(!(_loc2_ && _loc2_))
         {
            §§push(§§pop() - this._data.harvestCount);
            if(_loc3_)
            {
            }
            addr31:
            var _loc1_:* = §§pop();
            if(_loc3_ || Boolean(this))
            {
               §§push(this.upgradeProgressComponent);
               if(!_loc2_)
               {
                  §§pop().progressBar.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.upgradeBar",[_loc1_]);
                  §§goto(addr140);
               }
               §§pop().upgradeButton.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.upgradeButton");
               if(_loc3_)
               {
               }
               §§goto(addr108);
            }
            this.scrollLeftButton.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.arrowLeft");
            if(!_loc2_)
            {
               this.scrollRightButton.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.arrowRight");
               if(!_loc2_)
               {
                  this.productionTimer.progressBar.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.timer");
                  if(_loc3_ || _loc1_)
                  {
                     addr108:
                     this.effectFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.aboutCityBalance");
                     if(!(_loc2_ && _loc3_))
                     {
                        this.currencyFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.aboutCurrencies");
                        if(_loc3_)
                        {
                           addr131:
                           this.upgradeFeatureButton.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.aboutUpgrade");
                           if(_loc2_)
                           {
                           }
                           §§goto(addr165);
                        }
                     }
                     §§goto(addr140);
                  }
                  §§goto(addr156);
               }
               addr140:
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this.upgradeProgressComponent);
               }
               this.energyGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.energy");
               if(!_loc2_)
               {
                  addr156:
                  this.moodGroup.toolTip = LocaUtils.getString("rcl.tooltips.residentialBook","rcl.tooltips.residentialBook.effects.mood");
                  if(!_loc2_)
                  {
                     addr165:
                     this.costs.icon.toolTip = LocaUtils.getString("rcl.tooltips.productionBook","rcl.tooltips.productionBook.pPoints");
                  }
               }
               return;
            }
            §§goto(addr131);
         }
         §§goto(addr31);
         §§push(§§pop());
      }
      
      private function setOutputValues(param1:ProductionGoodObjectVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Array = [];
         if(!_loc4_)
         {
            _loc2_.push(param1.productionIncome);
            if(_loc4_)
            {
            }
            §§goto(addr30);
         }
         this.effectsList.dataProvider = new ArrayCollection(_loc2_);
         addr30:
      }
      
      private function setCosts(param1:ProductionGoodObjectVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this.costs);
            if(!(_loc3_ && _loc3_))
            {
               §§pop().priceLabel = Math.abs(param1.productionCostProductionPoints).toString();
               if(_loc2_ || _loc3_)
               {
                  §§push(this.costs);
               }
            }
            §§pop().affordable = this._data.currentProductionPoints >= Math.abs(param1.productionCostProductionPoints);
         }
      }
      
      private function centerCardboard_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,ServerTagConstants.GOOD_NORMAL + "Production",(this._data.productionOptions[this._currentGoodIndex] as ProductionGoodObjectVo).config.id));
         }
      }
      
      private function centerCardboard_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      private function boostButton_rollOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            this.productionTimer.visible = this.productionTimer.includeInLayout = false;
            if(_loc3_)
            {
               this.infoLabel.visible = this.infoLabel.includeInLayout = true;
            }
         }
      }
      
      private function boostButton_rollOutHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc2_)
         {
            var _loc2_:Boolean;
            this.productionTimer.includeInLayout = _loc2_ = true;
            this.productionTimer.visible = _loc2_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr64);
         }
         this.infoLabel.visible = this.infoLabel.includeInLayout = false;
         addr64:
      }
      
      private function boostButton_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(INSTANT_PRODUCTION));
         }
      }
      
      private function _ProductionPopup_Array1_c() : Array
      {
         return [this._ProductionPopup_VGroup1_c()];
      }
      
      private function _ProductionPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 740;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 340;
               if(!_loc2_)
               {
                  _loc1_.bottom = 10;
                  if(!_loc2_)
                  {
                     _loc1_.gap = 5;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ProductionPopup_Group1_c(),this._ProductionPopup_LocaLabel1_i(),this._ProductionPopup_Group2_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr103);
               }
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr100:
               _loc1_.document = this;
               §§goto(addr103);
            }
         }
         addr103:
         return _loc1_;
      }
      
      private function _ProductionPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 700;
            if(_loc3_)
            {
               _loc1_.height = 8;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _ProductionPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = 18;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentWidth = 90;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.height = 32;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.styleName = "flavorText";
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  _loc1_.id = "flavorText";
                  if(_loc3_)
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
               if(_loc3_ || _loc3_)
               {
               }
            }
            this.flavorText = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"flavorText",this.flavorText);
            }
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr70:
            _loc1_.document = this;
            §§goto(addr73);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._ProductionPopup_Group3_c(),this._ProductionPopup_Group5_c(),this._ProductionPopup_VGroup6_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr73:
               return _loc1_;
            }
         }
         §§goto(addr70);
      }
      
      private function _ProductionPopup_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.left = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = 0;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._ProductionPopup_StickyNoteComponent1_c(),this._ProductionPopup_StickyNoteComponent2_c(),this._ProductionPopup_BriskMCDynaLib1_c(),this._ProductionPopup_Group4_i()];
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr72);
         }
         addr72:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 226;
            if(_loc3_)
            {
               _loc1_.top = 60;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.height = 170;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr79);
               }
               _loc1_.tapeLeft = true;
               if(_loc2_)
               {
               }
            }
            addr74:
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               addr79:
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ProductionPopup_Array5_c);
               if(_loc3_)
               {
                  addr87:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               _loc1_.document = this;
               addr95:
               return _loc1_;
            }
            §§goto(addr87);
         }
         _loc1_.tapeRight = true;
         if(!_loc2_)
         {
            §§goto(addr74);
         }
         §§goto(addr87);
      }
      
      private function _ProductionPopup_Array5_c() : Array
      {
         return [this._ProductionPopup_DynamicImageButton1_i(),this._ProductionPopup_VGroup2_c()];
      }
      
      private function _ProductionPopup_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_ || _loc2_)
            {
               _loc1_.right = 8;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.top = 23;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.addEventListener("click",this.__currencyFeatureButton_click);
                     if(_loc2_)
                     {
                        _loc1_.id = "currencyFeatureButton";
                        if(!_loc3_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr95:
                        BindingManager.executeBindings(this,"currencyFeatureButton",this.currencyFeatureButton);
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            this.currencyFeatureButton = _loc1_;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr95);
            }
         }
         return _loc1_;
      }
      
      public function __currencyFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onCurrencyFeatureClick();
         }
      }
      
      private function _ProductionPopup_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 45;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._ProductionPopup_PostitHeaderComponent1_i(),this._ProductionPopup_PriceComponent1_i()];
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr70);
               }
            }
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _ProductionPopup_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "costsHeader";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr79);
               }
            }
            _loc1_.document = this;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr79);
         }
         this.costsHeader = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            BindingManager.executeBindings(this,"costsHeader",this.costsHeader);
         }
         addr79:
         return _loc1_;
      }
      
      private function _ProductionPopup_PriceComponent1_i() : PriceComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PriceComponent = new PriceComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "costs";
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr88);
            }
         }
         this.costs = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"costs",this.costs);
         return _loc1_;
      }
      
      private function _ProductionPopup_StickyNoteComponent2_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_ || _loc3_)
         {
            _loc1_.height = 128;
            if(_loc2_)
            {
               _loc1_.top = -5;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ProductionPopup_Array7_c);
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr79);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr79:
         return _loc1_;
      }
      
      private function _ProductionPopup_Array7_c() : Array
      {
         return [this._ProductionPopup_DynamicImageButton2_i(),this._ProductionPopup_VGroup3_c()];
      }
      
      private function _ProductionPopup_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "featureInfoButton";
            if(_loc2_)
            {
               _loc1_.right = 0;
               if(!_loc3_)
               {
                  _loc1_.top = -12;
                  if(!_loc3_)
                  {
                     _loc1_.addEventListener("click",this.__upgradeFeatureButton_click);
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.id = "upgradeFeatureButton";
                        if(_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                                 _loc1_.document = this;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                  }
                  addr85:
                  BindingManager.executeBindings(this,"upgradeFeatureButton",this.upgradeFeatureButton);
               }
               §§goto(addr91);
            }
         }
         this.upgradeFeatureButton = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr85);
         }
         addr91:
         return _loc1_;
      }
      
      public function __upgradeFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.onUpgradeFeatureClick();
         }
      }
      
      private function _ProductionPopup_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._ProductionPopup_ResidentialHeaderComponent1_i(),this._ProductionPopup_UpgradeProgressComponent1_i()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _ProductionPopup_ResidentialHeaderComponent1_i() : ResidentialHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ResidentialHeaderComponent = new ResidentialHeaderComponent();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.id = "evaluationHeader";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr63:
            this.evaluationHeader = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"evaluationHeader",this.evaluationHeader);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            addr74:
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _ProductionPopup_UpgradeProgressComponent1_i() : UpgradeProgressComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UpgradeProgressComponent = new UpgradeProgressComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "upgradeProgressComponent";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               this.upgradeProgressComponent = _loc1_;
               if(_loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"upgradeProgressComponent",this.upgradeProgressComponent);
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!_loc2_)
               {
                  _loc1_.top = -6;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr79:
                  _loc1_.document = this;
               }
            }
            §§goto(addr82);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ProductionPopup_Group4_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ProductionPopup_BriskImageDynaLib1_c(),this._ProductionPopup_ResidentialHeaderComponent2_i(),this._ProductionPopup_HGroup1_c()];
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "neededGoodsGroup";
               if(_loc2_ || Boolean(this))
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
            }
            this.neededGoodsGroup = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"neededGoodsGroup",this.neededGoodsGroup);
         addr85:
         return _loc1_;
      }
      
      private function _ProductionPopup_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr72);
         }
         _loc1_.dynaBmpSourceName = "quadrillepaper_small";
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = 193;
               if(_loc3_)
               {
               }
               addr69:
               _loc1_.document = this;
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr69);
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _ProductionPopup_ResidentialHeaderComponent2_i() : ResidentialHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ResidentialHeaderComponent = new ResidentialHeaderComponent();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = 210;
               if(_loc3_)
               {
               }
               addr59:
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr74);
            }
            §§goto(addr69);
         }
         _loc1_.id = "requiredResourcesHeader";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
            addr69:
            this.requiredResourcesHeader = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr74);
            }
            addr74:
            BindingManager.executeBindings(this,"requiredResourcesHeader",this.requiredResourcesHeader);
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _ProductionPopup_HGroup1_c() : HGroup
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
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               _loc1_.bottom = -20;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.height = 60;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ProductionPopup_List1_i()];
                     if(_loc3_)
                     {
                        §§goto(addr81);
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!_loc3_)
         {
            _loc1_.itemRenderer = this._ProductionPopup_ClassFactory1_c();
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.setStyle("skinClass",NeedsListSkin);
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "needsList";
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr85:
                  BindingManager.executeBindings(this,"needsList",this.needsList);
                  §§goto(addr91);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            addr91:
            return _loc1_;
         }
         this.needsList = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         §§goto(addr85);
      }
      
      private function _ProductionPopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.generator = ProductionNeedItemRendered;
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 245;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr97);
            }
            addr92:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr97);
               }
            }
            §§goto(addr97);
         }
         _loc1_.horizontalCenter = 10;
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._ProductionPopup_Group6_c(),this._ProductionPopup_VGroup4_c(),this._ProductionPopup_VGroup5_c(),this._ProductionPopup_MultistateButton2_i()];
            if(_loc2_ && _loc3_)
            {
            }
            addr97:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr92);
      }
      
      private function _ProductionPopup_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.left = 12;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._ProductionPopup_StickyNoteComponent3_c(),this._ProductionPopup_HGroup2_c(),this._ProductionPopup_LocaLabel3_i(),this._ProductionPopup_BriskImageDynaLib2_i(),this._ProductionPopup_BriskImageDynaLib3_i(),this._ProductionPopup_UiInfolayerAlignmentLine1_i(),this._ProductionPopup_BriskImageDynaLib4_i(),this._ProductionPopup_BriskMCDynaLib2_c()];
               if(_loc3_ || _loc2_)
               {
               }
               addr75:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr75);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_StickyNoteComponent3_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.width = 210;
            if(_loc3_)
            {
               _loc1_.height = 75;
               if(_loc3_)
               {
                  _loc1_.top = 194;
                  if(_loc3_)
                  {
                  }
                  addr69:
                  _loc1_.document = this;
                  §§goto(addr72);
               }
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr72:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr69);
            }
         }
         §§goto(addr69);
      }
      
      private function _ProductionPopup_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 4;
            if(!_loc2_)
            {
               _loc1_.top = 212;
               if(_loc3_ || Boolean(this))
               {
               }
               addr67:
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ProductionPopup_TimerBarComponent1_i(),this._ProductionPopup_LocaLabel2_i(),this._ProductionPopup_MultistateButton1_i()];
                  addr72:
                  if(_loc3_)
                  {
                  }
                  §§goto(addr100);
               }
               §§goto(addr90);
            }
            _loc1_.left = 15;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.right = 15;
               if(_loc2_)
               {
               }
               addr90:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr100);
                  }
               }
               addr100:
               _loc1_.document = this;
               return _loc1_;
            }
            §§goto(addr72);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            §§goto(addr67);
         }
         §§goto(addr72);
      }
      
      private function _ProductionPopup_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.showBoostButton = false;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "productionTimer";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
            §§goto(addr57);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr57);
            }
            addr57:
            _loc1_.document = this;
            if(_loc3_ || _loc2_)
            {
               addr74:
               this.productionTimer = _loc1_;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr90);
            }
            BindingManager.executeBindings(this,"productionTimer",this.productionTimer);
            addr90:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _ProductionPopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.maxWidth = 137;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_)
                  {
                     _loc1_.styleName = "residentialProgressComment";
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr99:
               BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
            }
            _loc1_.visible = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
               }
            }
            _loc1_.id = "infoLabel";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr99);
               }
               addr94:
               this.infoLabel = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr99);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr94);
            }
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 40;
            if(_loc2_)
            {
               _loc1_.imageNameLeft = "dd_button_icon";
               if(!_loc3_)
               {
                  _loc1_.libNameLeft = "gui_resources_icons";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.useConfirmation = true;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.addEventListener("rollOver",this.__boostButton_rollOver);
                        if(!_loc3_)
                        {
                           _loc1_.addEventListener("rollOut",this.__boostButton_rollOut);
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                        addr119:
                        this.boostButton = _loc1_;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr130);
                     }
                     addr87:
                     _loc1_.id = "boostButton";
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.addEventListener("click",this.__boostButton_click);
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr87);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr130:
                  return _loc1_;
               }
            }
            §§goto(addr119);
         }
         BindingManager.executeBindings(this,"boostButton",this.boostButton);
         §§goto(addr119);
      }
      
      public function __boostButton_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.boostButton_rollOverHandler(param1);
         }
      }
      
      public function __boostButton_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.boostButton_rollOutHandler(param1);
         }
      }
      
      public function __boostButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.boostButton_clickHandler(param1);
         }
      }
      
      private function _ProductionPopup_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = 225;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.styleName = "largeDetailComponentSubtext";
                     if(!_loc2_)
                     {
                        _loc1_.id = "itemLabel";
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        addr94:
                        BindingManager.executeBindings(this,"itemLabel",this.itemLabel);
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr100);
         }
         this.itemLabel = _loc1_;
         if(_loc3_)
         {
            §§goto(addr94);
         }
         addr100:
         return _loc1_;
      }
      
      private function _ProductionPopup_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "ressource_cardboard_big";
               if(_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.top = 17;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.addEventListener("rollOut",this.__centerCardboard_rollOut);
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  addr108:
                  BindingManager.executeBindings(this,"centerCardboard",this.centerCardboard);
               }
               §§goto(addr114);
            }
            _loc1_.addEventListener("rollOver",this.__centerCardboard_rollOver);
            if(_loc3_)
            {
            }
            §§goto(addr76);
         }
         _loc1_.id = "centerCardboard";
         if(_loc3_)
         {
            addr76:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr114);
               }
               §§goto(addr108);
            }
            this.centerCardboard = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr108);
            }
            addr114:
            return _loc1_;
         }
         §§goto(addr108);
      }
      
      public function __centerCardboard_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.centerCardboard_rollOutHandler(param1);
         }
      }
      
      public function __centerCardboard_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.centerCardboard_rollOverHandler(param1);
         }
      }
      
      private function _ProductionPopup_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_largeGoodIcons";
            if(_loc2_)
            {
            }
            addr98:
            this.centerImage = _loc1_;
            if(_loc2_ || _loc2_)
            {
               addr108:
               BindingManager.executeBindings(this,"centerImage",this.centerImage);
            }
            §§goto(addr114);
         }
         _loc1_.mouseEnabled = false;
         if(_loc2_)
         {
            _loc1_.mouseChildren = false;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr108);
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc3_)
         {
            _loc1_.verticalCenter = -20;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr108);
         }
         _loc1_.id = "centerImage";
         if(_loc2_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr114:
               return _loc1_;
            }
            §§goto(addr98);
         }
         §§goto(addr108);
      }
      
      private function _ProductionPopup_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.left = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.top = 70;
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.lineId = 0;
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.id = "uiInfolayerAlignmentLine";
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     addr114:
                     BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
                  }
                  addr104:
                  this.uiInfolayerAlignmentLine = _loc1_;
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr114);
                  }
               }
               return _loc1_;
            }
            addr87:
            _loc1_.document = this;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr104);
            }
            §§goto(addr114);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr87);
            }
            §§goto(addr114);
         }
         §§goto(addr104);
      }
      
      private function _ProductionPopup_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr91);
         }
         _loc1_.dynaBmpSourceName = "architect_icon_blocked";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.visible = false;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.mouseEnabled = false;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr101);
            }
            _loc1_.mouseChildren = false;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = -12;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = -2;
                  if(_loc2_)
                  {
                  }
               }
            }
            addr91:
            _loc1_.id = "blockedIcon";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr101:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr113:
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               this.blockedIcon = _loc1_;
               if(_loc2_)
               {
                  BindingManager.executeBindings(this,"blockedIcon",this.blockedIcon);
               }
            }
            return _loc1_;
         }
         §§goto(addr113);
      }
      
      private function _ProductionPopup_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.top = 11;
                  if(_loc2_)
                  {
                  }
                  addr68:
                  _loc1_.width = 140;
                  if(!_loc3_)
                  {
                     addr73:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr86);
               }
               _loc1_.document = this;
               addr86:
               return _loc1_;
            }
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            §§goto(addr68);
         }
         §§goto(addr73);
      }
      
      private function _ProductionPopup_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "right";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 240;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr84:
               _loc1_.mxmlContent = [this._ProductionPopup_DynamicImageButton3_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr101:
               _loc1_.document = this;
            }
            §§goto(addr104);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 41;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.left = -20;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr101);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _ProductionPopup_DynamicImageButton3_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "listLeft";
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.id = "scrollLeftButton";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr73);
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr63:
            this.scrollLeftButton = _loc1_;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr73);
         }
         addr73:
         BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
         return _loc1_;
      }
      
      private function _ProductionPopup_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_ || _loc3_)
            {
               _loc1_.width = 41;
               if(_loc2_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr85);
         }
         _loc1_.height = 240;
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.right = -8;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._ProductionPopup_DynamicImageButton4_i()];
                  if(_loc2_ || Boolean(this))
                  {
                     addr85:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           §§goto(addr95);
                        }
                     }
                  }
                  §§goto(addr95);
               }
            }
         }
         addr95:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProductionPopup_DynamicImageButton4_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "listRight";
            if(!_loc3_)
            {
               _loc1_.id = "scrollRightButton";
               if(_loc3_)
               {
               }
            }
            addr63:
            BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr69:
               return _loc1_;
            }
         }
         this.scrollRightButton = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr63);
      }
      
      private function _ProductionPopup_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.bottom = 10;
            if(_loc2_)
            {
               _loc1_.width = 205;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.left = 13;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr56);
         }
         _loc1_.id = "productionButton";
         if(_loc2_ || _loc2_)
         {
            addr56:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr88);
            }
            this.productionButton = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"productionButton",this.productionButton);
         return _loc1_;
      }
      
      private function _ProductionPopup_VGroup6_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.gap = -2;
            if(_loc3_)
            {
            }
            §§goto(addr108);
         }
         _loc1_.paddingTop = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "right";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.top = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               _loc1_.right = 0;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._ProductionPopup_Group7_i(),this._ProductionPopup_Group9_c()];
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr108);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr108);
            }
         }
         addr108:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProductionPopup_Group7_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 229;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._ProductionPopup_BriskImageDynaLib5_c(),this._ProductionPopup_LocaLabel4_i(),this._ProductionPopup_BriskImageDynaLib6_c(),this._ProductionPopup_Group8_c(),this._ProductionPopup_BriskMCDynaLib3_c()];
               if(_loc3_ || _loc3_)
               {
                  _loc1_.id = "quadrillePaperGroup";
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
                        }
                     }
                     this.quadrillePaperGroup = _loc1_;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
         }
         BindingManager.executeBindings(this,"quadrillePaperGroup",this.quadrillePaperGroup);
         addr90:
         return _loc1_;
      }
      
      private function _ProductionPopup_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup_new";
            if(_loc2_ && _loc3_)
            {
            }
            addr64:
            _loc1_.document = this;
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "quadrillepaper_newproduktion";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            addr67:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _ProductionPopup_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.styleName = "residentialOutputHeader";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.top = 26;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr68);
            }
            _loc1_.id = "harvestOutcomeHeader";
            if(_loc2_)
            {
               addr68:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               this.harvestOutcomeHeader = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr68);
         }
         addr83:
         BindingManager.executeBindings(this,"harvestOutcomeHeader",this.harvestOutcomeHeader);
         return _loc1_;
      }
      
      private function _ProductionPopup_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_productionPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "head_line_medium";
               if(_loc3_)
               {
                  _loc1_.top = 44;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr59);
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               §§goto(addr59);
            }
         }
         _loc1_.document = this;
         addr59:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 72;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._ProductionPopup_List2_i()];
               if(_loc3_)
               {
               }
               §§goto(addr64);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _ProductionPopup_List2_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_ || _loc2_)
         {
            _loc1_.itemRenderer = this._ProductionPopup_ClassFactory2_c();
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr105:
                  this.effectsList = _loc1_;
                  if(_loc2_)
                  {
                     addr110:
                     BindingManager.executeBindings(this,"effectsList",this.effectsList);
                  }
                  §§goto(addr116);
               }
               _loc1_.left = 20;
               if(_loc2_)
               {
                  _loc1_.right = 20;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr116);
            }
            addr95:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr116:
                  return _loc1_;
               }
               §§goto(addr110);
            }
            §§goto(addr105);
         }
         _loc1_.setStyle("skinClass",OutputListSkin);
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "effectsList";
            if(_loc2_ || _loc2_)
            {
               §§goto(addr95);
            }
         }
         §§goto(addr105);
      }
      
      private function _ProductionPopup_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = OutputItemRendered;
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_BriskMCDynaLib3_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
            }
            addr69:
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr87);
            }
            _loc1_.document = this;
            §§goto(addr87);
         }
         _loc1_.dynaMCSourceName = "stickytape_top";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.top = -3;
            if(!_loc2_)
            {
               _loc1_.width = 145;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr87:
               return _loc1_;
            }
         }
         §§goto(addr69);
      }
      
      private function _ProductionPopup_Group9_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr71);
         }
         _loc1_.mxmlContent = [this._ProductionPopup_HGroup3_c(),this._ProductionPopup_DynamicImageButton5_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _ProductionPopup_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentWidth = 95;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr70);
            }
            §§goto(addr65);
         }
         _loc1_.mxmlContent = [this._ProductionPopup_StickyNoteComponent4_i()];
         if(!_loc3_)
         {
            addr65:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr70);
               }
            }
            §§goto(addr70);
         }
         addr70:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProductionPopup_StickyNoteComponent4_i() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc2_)
         {
            _loc1_.height = 110;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 250;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.tapeLeft = true;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr85);
            }
            _loc1_.tapeRight = true;
            if(_loc3_)
            {
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._ProductionPopup_Array21_c);
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "effectsComponent";
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr85:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr90:
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr123);
                  }
               }
               this.effectsComponent = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr123:
               return _loc1_;
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"effectsComponent",this.effectsComponent);
         §§goto(addr90);
      }
      
      private function _ProductionPopup_Array21_c() : Array
      {
         return [this._ProductionPopup_ResidentialHeaderComponent3_i(),this._ProductionPopup_HGroup4_c()];
      }
      
      private function _ProductionPopup_ResidentialHeaderComponent3_i() : ResidentialHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ResidentialHeaderComponent = new ResidentialHeaderComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = -5;
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "effectHeader";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr78:
               BindingManager.executeBindings(this,"effectHeader",this.effectHeader);
               §§goto(addr84);
            }
            addr63:
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr68);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
            §§goto(addr78);
         }
         addr68:
         this.effectHeader = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         addr84:
         return _loc1_;
      }
      
      private function _ProductionPopup_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.top = 25;
               if(_loc3_ || _loc3_)
               {
               }
               addr83:
               _loc1_.document = this;
            }
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._ProductionPopup_HGroup5_i(),this._ProductionPopup_HGroup6_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr83);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_HGroup5_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 50;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                     addr91:
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           _loc1_.document = this;
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr123);
                     }
                  }
                  addr81:
                  _loc1_.id = "moodGroup";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr91);
                  }
               }
            }
            _loc1_.mxmlContent = [this._ProductionPopup_LocaLabel5_i(),this._ProductionPopup_BriskImageDynaLib7_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr81);
            }
            §§goto(addr123);
         }
         this.moodGroup = _loc1_;
         if(_loc3_)
         {
            §§goto(addr123);
         }
         addr123:
         BindingManager.executeBindings(this,"moodGroup",this.moodGroup);
         return _loc1_;
      }
      
      private function _ProductionPopup_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "moodLabel";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr94);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc3_))
         {
            addr78:
            this.moodLabel = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr88:
               BindingManager.executeBindings(this,"moodLabel",this.moodLabel);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _ProductionPopup_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "layer_sad_icon";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.id = "moodIcon";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               this.moodIcon = _loc1_;
               if(_loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"moodIcon",this.moodIcon);
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_HGroup6_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 50;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr114);
            }
            §§goto(addr98);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._ProductionPopup_LocaLabel6_i(),this._ProductionPopup_BriskImageDynaLib8_i()];
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "energyGroup";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr108);
            }
            addr98:
            this.energyGroup = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr108:
               BindingManager.executeBindings(this,"energyGroup",this.energyGroup);
            }
            §§goto(addr114);
         }
         addr114:
         return _loc1_;
      }
      
      private function _ProductionPopup_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "outcomeNeutral";
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr64);
         }
         _loc1_.id = "energyLabel";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr74);
               }
            }
         }
         addr64:
         this.energyLabel = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            addr74:
            BindingManager.executeBindings(this,"energyLabel",this.energyLabel);
         }
         return _loc1_;
      }
      
      private function _ProductionPopup_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_resources_icons";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "energy_icon";
               if(_loc3_)
               {
               }
               §§goto(addr90);
            }
            addr84:
            BindingManager.executeBindings(this,"energyIcon",this.energyIcon);
            §§goto(addr90);
         }
         _loc1_.id = "energyIcon";
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            this.energyIcon = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            addr90:
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _ProductionPopup_DynamicImageButton5_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "featureInfoButton";
            if(!_loc3_)
            {
               _loc1_.right = 37;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 15;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        addr95:
                        _loc1_.document = this;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
                  this.effectFeatureButton = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               addr110:
               BindingManager.executeBindings(this,"effectFeatureButton",this.effectFeatureButton);
            }
            return _loc1_;
         }
         _loc1_.addEventListener("click",this.__effectFeatureButton_click);
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "effectFeatureButton";
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr78);
            }
            §§goto(addr95);
         }
         §§goto(addr110);
      }
      
      public function __effectFeatureButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.onBalanceFeatureClick();
         }
      }
      
      public function ___ProductionPopup_PaperPopupWindow1_addedToStage(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleAdded();
         }
      }
      
      private function _ProductionPopup_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(0);
                     if(!_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = ServerResConst.RESOURCE_PRODUCTIONPOINTS;
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"costs.currencyType");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc2_ && _loc2_)
                              {
                              }
                              §§goto(addr94);
                           }
                        }
                     }
                     addr85:
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                     },null,"uiInfolayerAlignmentLine.alignment");
                  }
                  §§goto(addr85);
                  §§push(1);
               }
            }
            §§push(§§newactivation());
         }
         addr94:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get blockedIcon() : BriskImageDynaLib
      {
         return this._1384168581blockedIcon;
      }
      
      public function set blockedIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1384168581blockedIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this._1384168581blockedIcon = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blockedIcon",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get boostButton() : MultistateButton
      {
         return this._1322365109boostButton;
      }
      
      public function set boostButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1322365109boostButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boostButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1322365109boostButton = param1;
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
      public function get centerCardboard() : BriskImageDynaLib
      {
         return this._988528383centerCardboard;
      }
      
      public function set centerCardboard(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._988528383centerCardboard;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._988528383centerCardboard = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"centerCardboard",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get centerImage() : BriskImageDynaLib
      {
         return this._1651530246centerImage;
      }
      
      public function set centerImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1651530246centerImage;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"centerImage",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1651530246centerImage = param1;
         if(_loc4_)
         {
            §§goto(addr54);
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get costs() : PriceComponent
      {
         return this._94849606costs;
      }
      
      public function set costs(param1:PriceComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._94849606costs;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._94849606costs = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costs",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get costsHeader() : PostitHeaderComponent
      {
         return this._1897254003costsHeader;
      }
      
      public function set costsHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1897254003costsHeader;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costsHeader",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1897254003costsHeader = param1;
         if(!(_loc3_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get currencyFeatureButton() : DynamicImageButton
      {
         return this._724131529currencyFeatureButton;
      }
      
      public function set currencyFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._724131529currencyFeatureButton;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._724131529currencyFeatureButton = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currencyFeatureButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get effectFeatureButton() : DynamicImageButton
      {
         return this._1768900535effectFeatureButton;
      }
      
      public function set effectFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1768900535effectFeatureButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1768900535effectFeatureButton = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectFeatureButton",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectHeader() : ResidentialHeaderComponent
      {
         return this._713468034effectHeader;
      }
      
      public function set effectHeader(param1:ResidentialHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._713468034effectHeader;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._713468034effectHeader = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectHeader",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get effectsComponent() : StickyNoteComponent
      {
         return this._911984155effectsComponent;
      }
      
      public function set effectsComponent(param1:StickyNoteComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._911984155effectsComponent;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._911984155effectsComponent = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsComponent",_loc2_,param1));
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
      public function get effectsList() : List
      {
         return this._1678527680effectsList;
      }
      
      public function set effectsList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1678527680effectsList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1678527680effectsList = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"effectsList",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get energyGroup() : HGroup
      {
         return this._1840699177energyGroup;
      }
      
      public function set energyGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1840699177energyGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1840699177energyGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get energyIcon() : BriskImageDynaLib
      {
         return this._1464688417energyIcon;
      }
      
      public function set energyIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1464688417energyIcon;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1464688417energyIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyIcon",_loc2_,param1));
                  }
               }
            }
         }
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1836601012energyLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1415215337evaluationHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1415215337evaluationHeader = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"evaluationHeader",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684755691flavorText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
               }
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
      public function get harvestOutcomeHeader() : LocaLabel
      {
         return this._1708165014harvestOutcomeHeader;
      }
      
      public function set harvestOutcomeHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1708165014harvestOutcomeHeader;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1708165014harvestOutcomeHeader = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestOutcomeHeader",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1213523686infoLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1213523686infoLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemLabel() : LocaLabel
      {
         return this._2135689121itemLabel;
      }
      
      public function set itemLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2135689121itemLabel;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._2135689121itemLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemLabel",_loc2_,param1));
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
      public function get moodGroup() : HGroup
      {
         return this._899936824moodGroup;
      }
      
      public function set moodGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._899936824moodGroup;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._899936824moodGroup = param1;
                  if(_loc3_ || Boolean(this))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get moodIcon() : BriskImageDynaLib
      {
         return this._306079728moodIcon;
      }
      
      public function set moodIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._306079728moodIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._306079728moodIcon = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodIcon",_loc2_,param1));
         addr73:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._895838659moodLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moodLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get neededGoodsGroup() : Group
      {
         return this._1632688734neededGoodsGroup;
      }
      
      public function set neededGoodsGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1632688734neededGoodsGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1632688734neededGoodsGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"neededGoodsGroup",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get needsList() : List
      {
         return this._1093736667needsList;
      }
      
      public function set needsList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1093736667needsList;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1093736667needsList = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"needsList",_loc2_,param1));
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
      public function get productionButton() : MultistateButton
      {
         return this._1531914933productionButton;
      }
      
      public function set productionButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1531914933productionButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1531914933productionButton = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"productionButton",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get productionTimer() : TimerBarComponent
      {
         return this._1352315404productionTimer;
      }
      
      public function set productionTimer(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1352315404productionTimer;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1352315404productionTimer = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"productionTimer",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get quadrillePaperGroup() : Group
      {
         return this._758791194quadrillePaperGroup;
      }
      
      public function set quadrillePaperGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._758791194quadrillePaperGroup;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr78);
         }
         this._758791194quadrillePaperGroup = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"quadrillePaperGroup",_loc2_,param1));
               }
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get requiredResourcesHeader() : ResidentialHeaderComponent
      {
         return this._677746547requiredResourcesHeader;
      }
      
      public function set requiredResourcesHeader(param1:ResidentialHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._677746547requiredResourcesHeader;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._677746547requiredResourcesHeader = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"requiredResourcesHeader",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeftButton() : DynamicImageButton
      {
         return this._75450170scrollLeftButton;
      }
      
      public function set scrollLeftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._75450170scrollLeftButton;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._75450170scrollLeftButton = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRightButton() : DynamicImageButton
      {
         return this._1993162593scrollRightButton;
      }
      
      public function set scrollRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1993162593scrollRightButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1993162593scrollRightButton = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr36:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
                  }
               }
            }
            §§goto(addr50);
         }
         this._1218573432uiInfolayerAlignmentLine = param1;
         if(_loc3_)
         {
            §§goto(addr36);
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeFeatureButton() : DynamicImageButton
      {
         return this._1087758604upgradeFeatureButton;
      }
      
      public function set upgradeFeatureButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1087758604upgradeFeatureButton;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeFeatureButton",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._1087758604upgradeFeatureButton = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            addr73:
            return;
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get upgradeProgressComponent() : UpgradeProgressComponent
      {
         return this._2007548268upgradeProgressComponent;
      }
      
      public function set upgradeProgressComponent(param1:UpgradeProgressComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2007548268upgradeProgressComponent;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2007548268upgradeProgressComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"upgradeProgressComponent",_loc2_,param1));
            }
         }
      }
   }
}

