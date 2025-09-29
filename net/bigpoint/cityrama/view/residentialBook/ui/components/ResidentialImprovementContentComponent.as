package net.bigpoint.cityrama.view.residentialBook.ui.components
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
   import mx.collections.IList;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.detailViews.vo.DropDownAmountListItemVo;
   import net.bigpoint.cityrama.model.improvement.vo.ResidentialImprovementViewVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.vo.ImprovementInventoryItemRendererVo;
   import net.bigpoint.cityrama.view.popup.ui.components.FeatureLockedScreen;
   import net.bigpoint.cityrama.view.residentialBook.ResidentialImprovementContentMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.events.IndexChangeEvent;
   
   use namespace mx_internal;
   
   public class ResidentialImprovementContentComponent extends Group implements IBindingClient
   {
      public static const OPEN_IMPROVEMENT_STORE:String = "OPEN_IMPROVEMENT_STORE";
      
      public static const OPEN_FEATURE_SCREEN:String = "OPEN_FEATURE_SCREEN";
      
      public static const SLOT_CLICKED:String = "SLOT_CLICKED";
      
      public static const SORT_FILTER_NONE:String = "SORT_FILTER_NONE";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         OPEN_IMPROVEMENT_STORE = "OPEN_IMPROVEMENT_STORE";
         if(!_loc2_)
         {
            OPEN_FEATURE_SCREEN = "OPEN_FEATURE_SCREEN";
            if(_loc1_)
            {
               SLOT_CLICKED = "SLOT_CLICKED";
               if(_loc1_ || _loc1_)
               {
               }
            }
         }
         SORT_FILTER_NONE = "SORT_FILTER_NONE";
      }
      
      private var _400476409buildingImage:BriskImageDynaLib;
      
      private var _758761919buildingPolaroidGroup:Group;
      
      private var _1534939953emptyFlavourText:LocaLabel;
      
      private var _1905467180featureScreenButton:DynamicImageButton;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _2020599460inventory:ImprovementInventoryLayerComponent;
      
      private var _1637006254inventoryEmptyGroup:VGroup;
      
      private var _55351677inventoryGroup:HGroup;
      
      private var _51253512inventoryLabel:LocaLabel;
      
      private var _836813949inventorySortFilterDropDown:DropDownAmountListComponent;
      
      private var _1493824286inventorySortFilterLabel:LocaLabel;
      
      private var _2016210966lockedScreen:FeatureLockedScreen;
      
      private var _1215755049nameLabel:LocaLabel;
      
      private var _539958732polaroid:BriskImageDynaLib;
      
      private var _109532659slot1:ImprovementSlotComponent;
      
      private var _109532660slot2:ImprovementSlotComponent;
      
      private var _109532661slot3:ImprovementSlotComponent;
      
      private var _1980899187storeButton:MultistateButton;
      
      private var _1364472877uiInfolayerAlignmentLineBottom:UiInfolayerAlignmentLine;
      
      private var _1457442643uiInfolayerAlignmentLineTop:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ResidentialImprovementViewVo;
      
      private var _isDirty:Boolean;
      
      private var _inventoryDirty:Boolean;
      
      private var _currentInventorySortFilter:String = "SORT_FILTER_NONE";
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ResidentialImprovementContentComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc2_)
         {
            §§push(null);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§newactivation());
                  if(_loc4_ || _loc3_)
                  {
                  }
                  §§pop().§§slot[5]["init"](null);
                  addr172:
                  if(_loc4_ || _loc1_)
                  {
                     addr196:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return ResidentialImprovementContentComponent[param1];
                     },bindings,watchers);
                     if(_loc4_)
                     {
                        addr207:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        addr261:
                        this.maxWidth = 755;
                        if(!_loc3_)
                        {
                           this.horizontalCenter = 0;
                           if(!_loc3_)
                           {
                              this.mxmlContent = [this._ResidentialImprovementContentComponent_VGroup1_c(),this._ResidentialImprovementContentComponent_UiInfolayerAlignmentLine1_i(),this._ResidentialImprovementContentComponent_UiInfolayerAlignmentLine2_i(),this._ResidentialImprovementContentComponent_FeatureLockedScreen1_i()];
                              if(_loc3_ && _loc2_)
                              {
                              }
                              addr302:
                              i = 0;
                              addr305:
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
                                          if(_loc3_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§push(§§pop().§§slot[4]);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                §§push(uint(§§pop() + 1));
                                                if(_loc4_)
                                                {
                                                   §§push(§§newactivation());
                                                   if(!(_loc3_ && _loc1_))
                                                   {
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(_loc3_ && _loc2_)
                                                      {
                                                         break;
                                                      }
                                                      continue loop0;
                                                   }
                                                   continue;
                                                }
                                             }
                                             continue loop2;
                                          }
                                          continue loop1;
                                       }
                                       return;
                                    }
                                 }
                              }
                              addr301:
                           }
                        }
                        this.addEventListener("creationComplete",this.___ResidentialImprovementContentComponent_Group1_creationComplete);
                        if(_loc4_ || _loc2_)
                        {
                           §§goto(addr301);
                        }
                        §§goto(addr305);
                     }
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(!(_loc3_ && _loc3_))
                     {
                        addr251:
                        this.percentWidth = 100;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr305);
                  }
                  this.percentHeight = 100;
                  if(!_loc3_)
                  {
                     §§goto(addr261);
                  }
                  §§goto(addr305);
               }
               addr164:
               §§push(§§newactivation());
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr172);
               }
               §§goto(addr302);
            }
            addr52:
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc1_)
                  {
                  }
                  addr81:
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_)
                  {
                     super();
                     if(!_loc3_)
                     {
                        mx_internal::_document = this;
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(§§newactivation());
                           if(_loc4_ || Boolean(this))
                           {
                              §§pop().§§slot[1] = this._ResidentialImprovementContentComponent_bindingsSetup();
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    §§pop().§§slot[2] = [];
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                 }
                              }
                           }
                           §§goto(addr172);
                        }
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§pop().§§slot[3] = this;
                           if(!(_loc3_ && _loc1_))
                           {
                              if(_watcherSetupUtil == null)
                              {
                                 if(_loc4_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc3_ && Boolean(this))
                                    {
                                    }
                                    §§goto(addr302);
                                 }
                              }
                           }
                           §§goto(addr164);
                        }
                        §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_residentialBook_ui_components_ResidentialImprovementContentComponentWatcherSetupUtil");
                        if(_loc4_)
                        {
                           §§goto(addr164);
                        }
                     }
                     §§goto(addr251);
                  }
                  §§goto(addr196);
               }
               §§goto(addr207);
            }
            this.mx_internal::_bindingsByDestination = {};
            if(!_loc3_)
            {
               §§goto(addr81);
            }
            §§goto(addr251);
         }
         §§goto(addr52);
         §§push(null);
      }
      
      private static function modifyInventoryData(param1:IList) : IList
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:ImprovementInventoryItemRendererVo = null;
         var _loc2_:* = param1.length > 0;
         if(_loc4_ || ResidentialImprovementContentComponent)
         {
            §§push(_loc2_);
            if(!(_loc5_ && Boolean(param1)))
            {
               if(§§pop())
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr72:
                  _loc3_ = new ImprovementInventoryItemRendererVo(false,true);
                  if(_loc4_ || Boolean(param1))
                  {
                     param1.addItemAt(_loc3_,0);
                  }
               }
               §§goto(addr96);
            }
            §§goto(addr71);
         }
         §§push((param1.getItemAt(0) as ImprovementInventoryItemRendererVo).isGetMore);
         if(_loc4_ || _loc2_)
         {
            §§push(!§§pop());
            if(_loc5_)
            {
            }
            §§goto(addr71);
         }
         _loc2_ = §§pop();
         if(!_loc5_)
         {
            addr71:
            if(§§pop())
            {
               §§goto(addr72);
            }
            addr96:
            while(param1.length < 8)
            {
               param1.addItem(new ImprovementInventoryItemRendererVo(true));
               if(_loc5_ && ResidentialImprovementContentComponent)
               {
                  break;
               }
            }
            return param1;
            §§push(_loc2_);
         }
         §§goto(addr72);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            ResidentialImprovementContentComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.flavourText.text = LocaUtils.getString("rcl.booklayer.residentialImprovement","rcl.booklayer.residentialImprovement.flavour");
            if(_loc2_)
            {
            }
            addr56:
            §§push(this.storeButton);
            if(_loc1_ || Boolean(this))
            {
               §§push(LocaUtils.getString("rcl.booklayer.residentialImprovement","rcl.booklayer.residentialImprovement.inventoryEmpty.btn.label.capital"));
               if(!(_loc2_ && _loc2_))
               {
                  §§pop().label = §§pop();
                  §§goto(addr121);
               }
               addr92:
               §§pop().toolTip = §§pop();
               if(_loc1_ || Boolean(this))
               {
                  addr100:
                  this.featureScreenButton.toolTip = LocaUtils.getString("rcl.miniLayer.hip","rcl.miniLayer.hip.info.btn.feature.tooltip");
                  if(_loc1_ || _loc2_)
                  {
                  }
                  §§goto(addr121);
               }
               §§goto(addr129);
            }
            §§goto(addr92);
            §§push(LocaUtils.getString("rcl.booklayer.residentialImprovement","rcl.booklayer.residentialImprovement.inventoryEmpty.btn.tooltip"));
         }
         this.inventoryLabel.text = LocaUtils.getString("rcl.booklayer.residentialImprovement","rcl.booklayer.residentialImprovement.inventory.capital");
         if(_loc1_)
         {
            this.inventorySortFilterLabel.text = LocaUtils.getString("rcl.booklayer.residentialImprovement","rcl.booklayer.residentialImprovement.filter.label");
            if(_loc1_)
            {
               this.emptyFlavourText.text = LocaUtils.getString("rcl.booklayer.residentialImprovement","rcl.booklayer.residentialImprovement.inventoryEmpty.flavour");
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr56);
               }
               §§goto(addr121);
            }
            addr121:
            if(_loc1_)
            {
               §§push(this.storeButton);
            }
            this.addEventListener(DropDownAmountListComponent.DROPDOWN_INDEX_CHANGED,this.handleInventorySortFilterChanged);
            if(_loc1_)
            {
               addr129:
               this.addEventListener(ImprovementInventoryLayerComponent.ITEM_SELECTED,this.handleHighlightSlots);
               if(!_loc2_)
               {
                  this.addEventListener(ImprovementInventoryLayerComponent.DESELECT_ALL,this.handleDeHighlightSlots);
               }
            }
            return;
         }
         §§goto(addr100);
      }
      
      private function handleDeHighlightSlots(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.highlightSlots(false);
         }
      }
      
      private function handleHighlightSlots(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            param1.stopPropagation();
            if(_loc3_)
            {
               this.highlightSlots();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:IList = null;
         if(_loc3_)
         {
            super.commitProperties();
            if(_loc3_ || Boolean(this))
            {
               §§push(this._data);
               if(!_loc4_)
               {
                  §§push(§§pop());
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                           addr201:
                           §§pop();
                           if(_loc3_ || Boolean(this))
                           {
                              §§goto(addr219);
                           }
                           this._inventoryDirty = false;
                           §§goto(addr230);
                        }
                        addr70:
                        if(§§pop())
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              this._isDirty = false;
                              if(_loc3_ || _loc2_)
                              {
                                 this.nameLabel.text = this._data.getBuildingName(true);
                                 if(_loc4_ && _loc2_)
                                 {
                                 }
                                 addr177:
                                 this.inventorySortFilterDropDown.dataProvider = this._data.sortFilterData;
                                 if(_loc4_)
                                 {
                                 }
                              }
                              §§goto(addr230);
                           }
                        }
                        §§push(this._data);
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(!_loc4_)
                           {
                              addr192:
                              §§push(§§pop());
                           }
                           §§goto(addr201);
                        }
                     }
                     if(§§pop())
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr201);
                        }
                     }
                     §§goto(addr219);
                  }
                  §§pop();
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§push(this._isDirty);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(§§pop());
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        §§goto(addr192);
                     }
                     §§goto(addr70);
                  }
                  this.slot1.data = this._data.slotData[0];
                  addr130:
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr230);
               }
               _loc1_ = §§pop().inventoryData.getListAsArrayCollectionByType(this._currentInventorySortFilter);
               if(_loc3_)
               {
                  this.inventoryGroup.includeInLayout = this.inventoryGroup.visible = _loc1_.length > 0;
                  if(_loc3_)
                  {
                     this.inventoryEmptyGroup.includeInLayout = this.inventoryEmptyGroup.visible = !this.inventoryGroup.visible;
                     if(_loc4_)
                     {
                     }
                     §§goto(addr219);
                  }
               }
               this.inventory.data = modifyInventoryData(_loc1_);
               §§goto(addr219);
            }
            var _loc2_:*;
            this.buildingImage.toolTip = _loc2_ = this._data.getBuildingName();
            this.polaroid.toolTip = _loc2_;
            if(_loc3_ || Boolean(_loc2_))
            {
               this.buildingImage.briskDynaVo = this._data.buildingGfx;
               if(_loc3_)
               {
                  §§goto(addr130);
               }
               §§goto(addr70);
            }
            addr219:
            §§push(this._inventoryDirty);
            if(_loc3_ || _loc2_)
            {
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc4_ && _loc2_)
               {
               }
               addr230:
               §§push(this._data);
            }
            return;
         }
         this.slot2.data = this._data.slotData[1];
         if(_loc3_)
         {
            this.slot3.data = this._data.slotData[2];
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr177);
            }
         }
         §§goto(addr230);
      }
      
      private function handleInventorySortFilterChanged(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(Boolean(this._data));
            if(_loc2_ || Boolean(param1))
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr44);
            }
            §§pop();
            if(_loc2_ || Boolean(param1))
            {
               addr44:
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     this.highlightSlots(false);
                     if(!(_loc3_ && _loc2_))
                     {
                        this._inventoryDirty = true;
                        if(_loc2_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  addr113:
                  invalidateProperties();
               }
               return;
               §§push(Boolean(param1));
            }
         }
         this._currentInventorySortFilter = (this._data.sortFilterData[param1.newIndex] as DropDownAmountListItemVo).sortType;
         if(!(_loc3_ && _loc3_))
         {
            dispatchEvent(new Event(ImprovementInventoryLayerComponent.DESELECT_ALL,true));
            if(_loc2_)
            {
               §§goto(addr113);
            }
         }
         §§goto(addr44);
      }
      
      private function handleFeatureClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            dispatchEvent(new Event(OPEN_FEATURE_SCREEN,true));
         }
      }
      
      private function handleOpenStore() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            dispatchEvent(new Event(OPEN_IMPROVEMENT_STORE,true));
         }
      }
      
      public function highlightSlots(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(this.slot1);
            if(_loc3_)
            {
               §§push(§§pop().currentSlotState);
               if(_loc3_ || param1)
               {
                  §§push(ImprovementSlotComponent.STATE_SLOT_LOCKED);
                  if(_loc3_)
                  {
                     if(§§pop() != §§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr109);
                     }
                     addr69:
                     §§push(this.slot2);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(§§pop().currentSlotState);
                        if(_loc2_)
                        {
                        }
                        addr95:
                        §§push(ImprovementSlotComponent.STATE_SLOT_LOCKED);
                     }
                     §§pop().highlight = param1;
                     if(!(_loc2_ && param1))
                     {
                        addr107:
                        §§push(this.slot3);
                        if(_loc3_ || _loc3_)
                        {
                           §§goto(addr95);
                           §§push(§§pop().currentSlotState);
                        }
                        §§pop().highlight = param1;
                     }
                     §§goto(addr109);
                  }
                  §§goto(addr97);
               }
               §§push(ImprovementSlotComponent.STATE_SLOT_LOCKED);
               if(_loc3_)
               {
                  if(§§pop() != §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr69);
                        §§push(this.slot2);
                     }
                  }
                  §§goto(addr107);
               }
               addr97:
               if(§§pop() != §§pop())
               {
                  if(!(_loc2_ && param1))
                  {
                     §§goto(addr107);
                     §§push(this.slot3);
                  }
               }
               §§goto(addr109);
            }
            §§goto(addr37);
         }
         addr37:
         §§pop().highlight = param1;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr109:
         this.slot1;
      }
      
      public function set data(param1:ResidentialImprovementViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
               }
               addr51:
               this._data = param1;
               if(!(_loc2_ && Boolean(this)))
               {
                  addr61:
                  if(this._currentInventorySortFilter == SORT_FILTER_NONE)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  addr96:
                  invalidateProperties();
               }
               this._currentInventorySortFilter = (this._data.sortFilterData[0] as DropDownAmountListItemVo).sortType;
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr96);
               }
            }
            return;
         }
         this._isDirty = true;
         if(_loc3_ || Boolean(this))
         {
            this._inventoryDirty = true;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr51);
            }
         }
         §§goto(addr61);
      }
      
      public function locked(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            this.mouseEnabled = this.mouseChildren = false;
            if(!(_loc3_ && _loc3_))
            {
               §§push(this.lockedScreen);
               if(!_loc3_)
               {
                  §§pop().includeInLayout = this.lockedScreen.visible = true;
                  if(_loc4_)
                  {
                  }
               }
               addr68:
               §§pop().textLabel.text = LocaUtils.getString("rcl.booklayer.lockedFeature","rcl.booklayer.lockedFeature.residentialImprovement",[param1]);
            }
            return;
         }
         §§goto(addr68);
         §§push(this.lockedScreen);
      }
      
      public function get currentInventorySortFilter() : String
      {
         return this._currentInventorySortFilter;
      }
      
      private function _ResidentialImprovementContentComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.top = -10;
                  if(_loc2_)
                  {
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr76);
         }
         _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_HGroup1_c(),this._ResidentialImprovementContentComponent_Group4_c(),this._ResidentialImprovementContentComponent_VGroup3_i(),this._ResidentialImprovementContentComponent_HGroup14_i()];
         if(_loc2_ || _loc3_)
         {
            §§goto(addr71);
         }
         addr76:
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 210;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               addr58:
               _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_Group2_i(),this._ResidentialImprovementContentComponent_VGroup2_c()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr75);
               }
               §§goto(addr72);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            addr72:
            _loc1_.document = this;
            addr75:
            return _loc1_;
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
         }
         §§goto(addr58);
      }
      
      private function _ResidentialImprovementContentComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 210;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_BriskImageDynaLib1_i(),this._ResidentialImprovementContentComponent_HGroup2_c(),this._ResidentialImprovementContentComponent_BriskMCDynaLib1_c()];
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "buildingPolaroidGroup";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr115);
                  }
                  addr99:
                  this.buildingPolaroidGroup = _loc1_;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr115);
               }
            }
            BindingManager.executeBindings(this,"buildingPolaroidGroup",this.buildingPolaroidGroup);
            §§goto(addr115);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            addr115:
            return _loc1_;
         }
         §§goto(addr99);
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "building_bg_polaroid_big";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.top = 15;
                  if(_loc3_)
                  {
                     _loc1_.id = "polaroid";
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                     }
                  }
                  addr89:
                  this.polaroid = _loc1_;
                  if(_loc3_ || _loc2_)
                  {
                     addr99:
                     BindingManager.executeBindings(this,"polaroid",this.polaroid);
                  }
               }
               return _loc1_;
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr89);
         }
         §§goto(addr99);
      }
      
      private function _ResidentialImprovementContentComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && _loc3_)
               {
               }
               addr95:
               _loc1_.document = this;
               §§goto(addr98);
            }
            addr51:
            _loc1_.height = 164;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 22;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.left = 7;
                  if(!_loc3_)
                  {
                     addr83:
                     _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_BriskImageDynaLib2_i()];
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr98);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr98:
               return _loc1_;
            }
            §§goto(addr95);
         }
         _loc1_.width = 180;
         if(!_loc3_)
         {
            §§goto(addr51);
         }
         §§goto(addr83);
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "buildingImage";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr73:
                     BindingManager.executeBindings(this,"buildingImage",this.buildingImage);
                  }
               }
            }
            §§goto(addr79);
         }
         this.buildingImage = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr73);
         }
         addr79:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!_loc3_)
               {
                  _loc1_.height = 25;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr78);
               }
               _loc1_.top = 11;
               addr61:
               if(!_loc3_)
               {
                  _loc1_.width = 140;
                  if(!_loc3_)
                  {
                     §§goto(addr78);
                  }
               }
            }
            _loc1_.document = this;
            §§goto(addr78);
         }
         _loc1_.horizontalCenter = -1;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr61);
         }
         addr78:
         if(!_loc1_.document)
         {
            if(_loc3_ && _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 488;
            if(!_loc2_)
            {
               _loc1_.gap = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_Group3_c(),this._ResidentialImprovementContentComponent_HGroup5_c(),this._ResidentialImprovementContentComponent_HGroup6_c()];
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr78);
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
      
      private function _ResidentialImprovementContentComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_HGroup3_c(),this._ResidentialImprovementContentComponent_HGroup4_c()];
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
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
      
      private function _ResidentialImprovementContentComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.width = 480;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.height = 28;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr95:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr103);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_BriskImageDynaLib3_c(),this._ResidentialImprovementContentComponent_BriskImageDynaLib4_c(),this._ResidentialImprovementContentComponent_BriskImageDynaLib5_c()];
               if(!_loc2_)
               {
                  §§goto(addr95);
               }
            }
         }
         addr103:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "headline_left";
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
         addr61:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "headline_middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr66);
               }
               §§goto(addr63);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr63:
               _loc1_.document = this;
               §§goto(addr66);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "headline_right";
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.width = 480;
            if(!_loc2_)
            {
               _loc1_.height = 28;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_LocaLabel1_i()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr69);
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
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.styleName = "progressBarLabel";
                  if(!_loc3_)
                  {
                     _loc1_.id = "nameLabel";
                     if(!(_loc3_ && _loc3_))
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
                  this.nameLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"nameLabel",this.nameLabel);
         addr89:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.width = 480;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.height = 40;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
                  addr59:
                  _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_LocaLabel2_i()];
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr76);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr76:
                  _loc1_.document = this;
                  §§goto(addr79);
               }
            }
            addr79:
            return _loc1_;
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            §§goto(addr59);
         }
         §§goto(addr76);
      }
      
      private function _ResidentialImprovementContentComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 90;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
         }
         _loc1_.styleName = "improvementLayerText";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "flavourText";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr84:
            this.flavourText = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               addr94:
               BindingManager.executeBindings(this,"flavourText",this.flavourText);
            }
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _ResidentialImprovementContentComponent_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.gap = 16;
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_ImprovementSlotComponent1_i(),this._ResidentialImprovementContentComponent_ImprovementSlotComponent2_i(),this._ResidentialImprovementContentComponent_ImprovementSlotComponent3_i()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_ImprovementSlotComponent1_i() : ImprovementSlotComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImprovementSlotComponent = new ImprovementSlotComponent();
         if(!_loc3_)
         {
            _loc1_.id = "slot1";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr58);
               }
            }
            §§goto(addr53);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr53:
            this.slot1 = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         addr58:
         BindingManager.executeBindings(this,"slot1",this.slot1);
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_ImprovementSlotComponent2_i() : ImprovementSlotComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImprovementSlotComponent = new ImprovementSlotComponent();
         if(!_loc2_)
         {
            _loc1_.id = "slot2";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr54);
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr54);
         }
         addr54:
         this.slot2 = _loc1_;
         if(_loc3_ || _loc2_)
         {
            BindingManager.executeBindings(this,"slot2",this.slot2);
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_ImprovementSlotComponent3_i() : ImprovementSlotComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImprovementSlotComponent = new ImprovementSlotComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.id = "slot3";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
               §§goto(addr64);
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            addr64:
            this.slot3 = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         addr69:
         BindingManager.executeBindings(this,"slot3",this.slot3);
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_HGroup7_c(),this._ResidentialImprovementContentComponent_HGroup8_c()];
               if(_loc3_)
               {
               }
               addr68:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr68);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.width = 715;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.height = 28;
                  if(_loc2_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.horizontalCenter = 0;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr94);
            }
            _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_BriskImageDynaLib6_c(),this._ResidentialImprovementContentComponent_BriskImageDynaLib7_c(),this._ResidentialImprovementContentComponent_BriskImageDynaLib8_c()];
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr94);
            }
         }
         _loc1_.document = this;
         addr94:
         if(!_loc1_.document)
         {
            if(_loc3_ && Boolean(_loc1_))
            {
            }
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "headline_left";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "headline_middle";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "headline_right";
         if(_loc2_ || Boolean(_loc1_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_HGroup8_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.width = 715;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.height = 28;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_HGroup9_c(),this._ResidentialImprovementContentComponent_HGroup10_c(),this._ResidentialImprovementContentComponent_DropDownAmountListComponent1_i(),this._ResidentialImprovementContentComponent_Group5_c(),this._ResidentialImprovementContentComponent_HGroup11_c()];
                  §§goto(addr67);
               }
               §§goto(addr62);
            }
         }
         _loc1_.paddingLeft = 25;
         if(_loc3_)
         {
            _loc1_.paddingRight = 5;
            if(!_loc2_)
            {
               addr62:
               _loc1_.gap = 2;
               if(!_loc2_)
               {
                  §§goto(addr67);
               }
               addr67:
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr107);
               }
               _loc1_.document = this;
               §§goto(addr107);
            }
            addr107:
            return _loc1_;
         }
         §§goto(addr67);
      }
      
      private function _ResidentialImprovementContentComponent_HGroup9_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc2_)
            {
               _loc1_.horizontalAlign = "left";
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     _loc1_.percentWidth = 100;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr81:
                  _loc1_.document = this;
               }
            }
            _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_LocaLabel3_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr81);
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "departmentSecurityLabel";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
            §§goto(addr57);
         }
         _loc1_.id = "inventoryLabel";
         if(_loc3_ || Boolean(_loc1_))
         {
            addr57:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr69:
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
            this.inventoryLabel = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr84);
            }
            addr84:
            BindingManager.executeBindings(this,"inventoryLabel",this.inventoryLabel);
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _ResidentialImprovementContentComponent_HGroup10_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "right";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr57:
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_LocaLabel4_i()];
                  addr67:
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr57);
            }
            §§goto(addr67);
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "elevenWhiteRight";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            _loc1_.id = "inventorySortFilterLabel";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr90);
                  }
               }
            }
         }
         this.inventorySortFilterLabel = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"inventorySortFilterLabel",this.inventorySortFilterLabel);
         }
         addr90:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_DropDownAmountListComponent1_i() : DropDownAmountListComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropDownAmountListComponent = new DropDownAmountListComponent();
         if(!_loc2_)
         {
            _loc1_.width = 200;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.labelField = "categoryLabel";
               if(!_loc2_)
               {
                  _loc1_.itemRenderer = this._ResidentialImprovementContentComponent_ClassFactory1_c();
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.prompt = "";
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr75);
            }
            addr63:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr75);
               }
               addr75:
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  addr85:
                  this.inventorySortFilterDropDown = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr96);
               }
               BindingManager.executeBindings(this,"inventorySortFilterDropDown",this.inventorySortFilterDropDown);
               addr96:
               return _loc1_;
            }
            §§goto(addr85);
         }
         _loc1_.id = "inventorySortFilterDropDown";
         if(!_loc2_)
         {
            §§goto(addr63);
         }
         §§goto(addr85);
      }
      
      private function _ResidentialImprovementContentComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = DropDownAmountListItemRenderer;
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 5;
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_HGroup11_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 20;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_DynamicImageButton1_i()];
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr64:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "featureButtonWhite";
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.__featureScreenButton_click);
               if(!_loc2_)
               {
                  _loc1_.id = "featureScreenButton";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     addr81:
                     this.featureScreenButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr92);
                  }
               }
            }
            BindingManager.executeBindings(this,"featureScreenButton",this.featureScreenButton);
            addr92:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_ && _loc2_)
         {
         }
         §§goto(addr81);
      }
      
      public function __featureScreenButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleFeatureClick();
         }
      }
      
      private function _ResidentialImprovementContentComponent_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.width = 715;
                  if(!_loc3_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.visible = false;
                        if(_loc2_)
                        {
                           _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_HGroup12_c(),this._ResidentialImprovementContentComponent_HGroup13_c()];
                           if(_loc3_)
                           {
                           }
                        }
                        _loc1_.id = "inventoryEmptyGroup";
                        if(!_loc3_)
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
                           }
                        }
                     }
                  }
                  addr102:
                  BindingManager.executeBindings(this,"inventoryEmptyGroup",this.inventoryEmptyGroup);
               }
            }
            this.inventoryEmptyGroup = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr102);
            }
         }
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_HGroup12_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.height = 40;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr47);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            addr47:
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_LocaLabel5_i()];
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr91:
                  _loc1_.document = this;
               }
               §§goto(addr94);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr91);
               }
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr91);
      }
      
      private function _ResidentialImprovementContentComponent_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "improvementLayerText";
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr51);
         }
         _loc1_.percentWidth = 85;
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc2_)
            {
               addr51:
               _loc1_.id = "emptyFlavourText";
               if(!(_loc3_ && _loc3_))
               {
                  addr61:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr99);
                     }
                  }
               }
               this.emptyFlavourText = _loc1_;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  BindingManager.executeBindings(this,"emptyFlavourText",this.emptyFlavourText);
               }
               addr99:
               return _loc1_;
            }
         }
         §§goto(addr61);
      }
      
      private function _ResidentialImprovementContentComponent_HGroup13_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr88);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_MultistateButton1_i()];
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  addr85:
                  _loc1_.document = this;
                  §§goto(addr88);
               }
            }
         }
         addr88:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 204;
            if(_loc2_)
            {
            }
            addr91:
            BindingManager.executeBindings(this,"storeButton",this.storeButton);
            §§goto(addr97);
         }
         _loc1_.addEventListener("click",this.__storeButton_click);
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.id = "storeButton";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr97);
               }
               §§goto(addr86);
            }
            §§goto(addr91);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            addr86:
            this.storeButton = _loc1_;
            if(_loc2_)
            {
            }
            addr97:
            return _loc1_;
         }
         §§goto(addr91);
      }
      
      public function __storeButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleOpenStore();
         }
      }
      
      private function _ResidentialImprovementContentComponent_HGroup14_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.height = 100;
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.mxmlContent = [this._ResidentialImprovementContentComponent_ImprovementInventoryLayerComponent1_i()];
                        if(_loc2_)
                        {
                        }
                        §§goto(addr112);
                     }
                  }
                  §§goto(addr106);
               }
            }
            _loc1_.id = "inventoryGroup";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr106);
               }
            }
            §§goto(addr96);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr96:
            this.inventoryGroup = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr106:
               BindingManager.executeBindings(this,"inventoryGroup",this.inventoryGroup);
            }
            §§goto(addr112);
         }
         addr112:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_ImprovementInventoryLayerComponent1_i() : ImprovementInventoryLayerComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ImprovementInventoryLayerComponent = new ImprovementInventoryLayerComponent();
         if(!_loc2_)
         {
            _loc1_.width = 718;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "inventory";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr74);
            }
            addr64:
            this.inventory = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            addr74:
            BindingManager.executeBindings(this,"inventory",this.inventory);
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _ResidentialImprovementContentComponent_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!_loc2_)
         {
            _loc1_.left = 220;
            if(_loc3_)
            {
               _loc1_.top = 173;
               if(_loc3_)
               {
                  _loc1_.right = 60;
                  if(_loc3_)
                  {
                     _loc1_.id = "uiInfolayerAlignmentLineTop";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        addr69:
                        this.uiInfolayerAlignmentLineTop = _loc1_;
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  BindingManager.executeBindings(this,"uiInfolayerAlignmentLineTop",this.uiInfolayerAlignmentLineTop);
               }
            }
            §§goto(addr85);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr85:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_UiInfolayerAlignmentLine2_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!_loc3_)
         {
            _loc1_.left = 50;
            if(_loc2_)
            {
               _loc1_.top = 252;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.right = 50;
            if(_loc2_)
            {
               _loc1_.id = "uiInfolayerAlignmentLineBottom";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                     §§goto(addr89);
                  }
               }
            }
            §§goto(addr83);
         }
         this.uiInfolayerAlignmentLineBottom = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            addr83:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLineBottom",this.uiInfolayerAlignmentLineBottom);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ResidentialImprovementContentComponent_FeatureLockedScreen1_i() : FeatureLockedScreen
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FeatureLockedScreen = new FeatureLockedScreen();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.top = -10;
            if(_loc2_)
            {
               _loc1_.bottom = 0;
               if(_loc2_)
               {
               }
               §§goto(addr61);
            }
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.visible = false;
               if(!_loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr71);
            }
            addr61:
            _loc1_.id = "lockedScreen";
            if(!(_loc3_ && Boolean(this)))
            {
               addr71:
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               this.lockedScreen = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  addr103:
                  BindingManager.executeBindings(this,"lockedScreen",this.lockedScreen);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr71);
         }
         §§goto(addr103);
      }
      
      public function ___ResidentialImprovementContentComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleCreationComplete();
         }
      }
      
      private function _ResidentialImprovementContentComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§push(0);
                     if(_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                        },null,"uiInfolayerAlignmentLineTop.alignment");
                        if(_loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                           }
                           addr139:
                           return §§pop().§§slot[1];
                           addr138:
                        }
                     }
                     addr69:
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return ResidentialImprovementContentMediator.LINE_ID_0;
                     },null,"uiInfolayerAlignmentLineTop.lineId");
                     if(!(_loc3_ && _loc1_))
                     {
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc3_ && _loc1_))
                           {
                              addr130:
                              §§push(2);
                              if(_loc2_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():uint
                                 {
                                    return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                                 },null,"uiInfolayerAlignmentLineBottom.alignment");
                                 if(_loc3_)
                                 {
                                 }
                                 addr137:
                                 §§goto(addr138);
                                 §§push(§§newactivation());
                              }
                              §§pop()[§§pop()] = new Binding(this,function():uint
                              {
                                 return ResidentialImprovementContentMediator.LINE_ID_1;
                              },null,"uiInfolayerAlignmentLineBottom.lineId");
                              §§goto(addr137);
                           }
                           §§goto(addr139);
                        }
                        addr121:
                        §§push(§§pop().§§slot[1]);
                        if(_loc2_ || _loc3_)
                        {
                           §§goto(addr130);
                           §§push(3);
                        }
                        §§goto(addr139);
                     }
                  }
                  addr66:
                  §§push(1);
                  if(_loc2_)
                  {
                     §§goto(addr69);
                  }
                  §§goto(addr130);
               }
            }
            §§push(§§newactivation());
            if(!_loc3_)
            {
               §§goto(addr121);
            }
            §§goto(addr139);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_ || _loc1_)
         {
            §§goto(addr66);
         }
         §§goto(addr130);
      }
      
      [Bindable(event="propertyChange")]
      public function get buildingImage() : BriskImageDynaLib
      {
         return this._400476409buildingImage;
      }
      
      public function set buildingImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._400476409buildingImage;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._400476409buildingImage = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildingImage",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get buildingPolaroidGroup() : Group
      {
         return this._758761919buildingPolaroidGroup;
      }
      
      public function set buildingPolaroidGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._758761919buildingPolaroidGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr43:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildingPolaroidGroup",_loc2_,param1));
            }
            §§goto(addr51);
         }
         this._758761919buildingPolaroidGroup = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr43);
               }
            }
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get emptyFlavourText() : LocaLabel
      {
         return this._1534939953emptyFlavourText;
      }
      
      public function set emptyFlavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1534939953emptyFlavourText;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1534939953emptyFlavourText = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emptyFlavourText",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get featureScreenButton() : DynamicImageButton
      {
         return this._1905467180featureScreenButton;
      }
      
      public function set featureScreenButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1905467180featureScreenButton;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1905467180featureScreenButton = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"featureScreenButton",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr70);
            }
         }
         addr78:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._800887486flavourText = param1;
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventory() : ImprovementInventoryLayerComponent
      {
         return this._2020599460inventory;
      }
      
      public function set inventory(param1:ImprovementInventoryLayerComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2020599460inventory;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._2020599460inventory = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventory",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventoryEmptyGroup() : VGroup
      {
         return this._1637006254inventoryEmptyGroup;
      }
      
      public function set inventoryEmptyGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1637006254inventoryEmptyGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1637006254inventoryEmptyGroup = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventoryEmptyGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventoryGroup() : HGroup
      {
         return this._55351677inventoryGroup;
      }
      
      public function set inventoryGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._55351677inventoryGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventoryGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._55351677inventoryGroup = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            §§goto(addr53);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get inventoryLabel() : LocaLabel
      {
         return this._51253512inventoryLabel;
      }
      
      public function set inventoryLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._51253512inventoryLabel;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventoryLabel",_loc2_,param1));
            }
            §§goto(addr77);
         }
         this._51253512inventoryLabel = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr69);
               }
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventorySortFilterDropDown() : DropDownAmountListComponent
      {
         return this._836813949inventorySortFilterDropDown;
      }
      
      public function set inventorySortFilterDropDown(param1:DropDownAmountListComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._836813949inventorySortFilterDropDown;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._836813949inventorySortFilterDropDown = param1;
                  if(!_loc3_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventorySortFilterDropDown",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventorySortFilterLabel() : LocaLabel
      {
         return this._1493824286inventorySortFilterLabel;
      }
      
      public function set inventorySortFilterLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1493824286inventorySortFilterLabel;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1493824286inventorySortFilterLabel = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventorySortFilterLabel",_loc2_,param1));
         addr62:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._2016210966lockedScreen = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockedScreen",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get nameLabel() : LocaLabel
      {
         return this._1215755049nameLabel;
      }
      
      public function set nameLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1215755049nameLabel;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1215755049nameLabel = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameLabel",_loc2_,param1));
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
      public function get polaroid() : BriskImageDynaLib
      {
         return this._539958732polaroid;
      }
      
      public function set polaroid(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._539958732polaroid;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._539958732polaroid = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroid",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot1() : ImprovementSlotComponent
      {
         return this._109532659slot1;
      }
      
      public function set slot1(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532659slot1;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot1",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._109532659slot1 = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot2() : ImprovementSlotComponent
      {
         return this._109532660slot2;
      }
      
      public function set slot2(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532660slot2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._109532660slot2 = param1;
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
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot2",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get slot3() : ImprovementSlotComponent
      {
         return this._109532661slot3;
      }
      
      public function set slot3(param1:ImprovementSlotComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._109532661slot3;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"slot3",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._109532661slot3 = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get storeButton() : MultistateButton
      {
         return this._1980899187storeButton;
      }
      
      public function set storeButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1980899187storeButton;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"storeButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr77);
         }
         this._1980899187storeButton = param1;
         if(!(_loc4_ && _loc3_))
         {
            §§goto(addr58);
         }
         addr77:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this._1364472877uiInfolayerAlignmentLineBottom = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLineBottom",_loc2_,param1));
         addr67:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLineTop",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1457442643uiInfolayerAlignmentLineTop = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
   }
}

