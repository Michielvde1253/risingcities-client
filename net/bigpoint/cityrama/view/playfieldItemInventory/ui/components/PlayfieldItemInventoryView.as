package net.bigpoint.cityrama.view.playfieldItemInventory.ui.components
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
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.ItemClickEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.ResizeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.inventory.PlayfieldItemInventoryViewProxy;
   import net.bigpoint.cityrama.model.inventory.vo.PlayfieldItemInventoryViewVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.HScaleThreeComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StandardInventoryList;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.ImprovementInventoryItemRenderer;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.InventoryRadioButton;
   import net.bigpoint.cityrama.view.playfieldItemInventory.ui.skins.PlayfieldItemInventoryListSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.RadioButtonGroup;
   import spark.components.ToggleButton;
   import spark.components.VGroup;
   import spark.events.IndexChangeEvent;
   import spark.filters.DropShadowFilter;
   import spark.layouts.HorizontalLayout;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class PlayfieldItemInventoryView extends Group implements IBindingClient
   {
      public static const EVENT_ALL_DESELECTED:String = "EVENT_ALL_DESELECTED";
      
      public static const EVENT_MINIMIZED_CHANGED:String = "EVENT_MINIMIZED_CHANGED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         EVENT_ALL_DESELECTED = "EVENT_ALL_DESELECTED";
         if(_loc2_)
         {
            EVENT_MINIMIZED_CHANGED = "EVENT_MINIMIZED_CHANGED";
         }
      }
      
      private var _1332194002background:HScaleThreeComponent;
      
      private var _1310457130flavourTextLabel:LocaLabel;
      
      private var _1105049158headerTextLabel:LocaLabel;
      
      private var _854143319minimiseButton:ToggleButton;
      
      private var _1789086453minimisedLabel:LocaLabel;
      
      private var _1943769783playfieldItemList:StandardInventoryList;
      
      private var _1551432119sortingButtonGroup:HGroup;
      
      private var _353794723sortingButtons:RadioButtonGroup;
      
      private var _62340928sortingCommercialButton:InventoryRadioButton;
      
      private var _930584998sortingDecorationButton:InventoryRadioButton;
      
      private var _752823809sortingEmergencyButton:InventoryRadioButton;
      
      private var _527723058sortingResidentialButton:InventoryRadioButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:PlayfieldItemInventoryViewVo;
      
      private var _isDirty:Boolean;
      
      private var _scrollIndexWaiting:int = -1;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function PlayfieldItemInventoryView()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc3_))
               {
                  addr152:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_playfieldItemInventory_ui_components_PlayfieldItemInventoryViewWatcherSetupUtil");
                  if(_loc4_ || _loc3_)
                  {
                     addr171:
                     §§push(§§newactivation());
                     if(_loc4_ || _loc1_)
                     {
                        addr179:
                        §§pop().§§slot[5]["init"](null);
                        if(!_loc3_)
                        {
                           addr191:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return PlayfieldItemInventoryView[param1];
                           },bindings,watchers);
                           if(!_loc3_)
                           {
                              addr202:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(!_loc3_)
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(!_loc3_)
                                 {
                                    addr236:
                                    this.percentWidth = 100;
                                    if(_loc4_)
                                    {
                                    }
                                    addr265:
                                    this._PlayfieldItemInventoryView_RadioButtonGroup1_i();
                                    if(!_loc3_)
                                    {
                                       addr269:
                                       this.addEventListener("creationComplete",this.___PlayfieldItemInventoryView_Group1_creationComplete);
                                       if(_loc4_ || _loc3_)
                                       {
                                       }
                                       addr285:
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
                                                      if(_loc3_)
                                                      {
                                                         continue loop0;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!_loc4_)
                                                      {
                                                         continue loop1;
                                                      }
                                                      §§push(§§pop().§§slot[4]);
                                                      if(_loc3_ && Boolean(this))
                                                      {
                                                         break;
                                                      }
                                                      §§push(uint(§§pop() + 1));
                                                      if(_loc3_ && _loc3_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(_loc3_)
                                                      {
                                                         continue;
                                                      }
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(_loc4_ || _loc2_)
                                                      {
                                                         continue loop0;
                                                      }
                                                   }
                                                   return;
                                                }
                                             }
                                          }
                                       }
                                    }
                                 }
                              }
                           }
                        }
                        §§push(§§newactivation());
                     }
                     §§pop().§§slot[4] = 0;
                     §§goto(addr285);
                  }
                  this.height = 150;
                  if(!(_loc3_ && _loc1_))
                  {
                     addr251:
                     this.top = -4;
                     if(_loc4_)
                     {
                     }
                     §§goto(addr265);
                  }
               }
               addr256:
               this.mxmlContent = [this._PlayfieldItemInventoryView_HScaleThreeComponent1_i(),this._PlayfieldItemInventoryView_VGroup1_c()];
               if(_loc4_)
               {
                  §§goto(addr265);
               }
               §§goto(addr269);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc3_ && _loc2_))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ || _loc2_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc3_ && _loc1_))
                        {
                           super();
                           if(!_loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_)
                              {
                              }
                           }
                           §§goto(addr236);
                        }
                        §§goto(addr202);
                     }
                     §§push(§§newactivation());
                     if(_loc4_ || _loc1_)
                     {
                        §§pop().§§slot[1] = this._PlayfieldItemInventoryView_bindingsSetup();
                        if(!(_loc3_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                           }
                           §§goto(addr179);
                        }
                        §§goto(addr269);
                     }
                  }
                  §§goto(addr171);
               }
               §§goto(addr251);
            }
            §§goto(addr256);
         }
         §§pop().§§slot[2] = [];
         if(!_loc3_)
         {
            §§push(§§newactivation());
            if(!_loc3_)
            {
               §§pop().§§slot[3] = this;
               if(!(_loc3_ && _loc3_))
               {
                  if(_watcherSetupUtil == null)
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(§§newactivation());
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr171);
                     }
                     §§goto(addr269);
                  }
                  §§goto(addr191);
               }
               §§goto(addr269);
            }
            §§goto(addr152);
         }
         §§goto(addr179);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            PlayfieldItemInventoryView._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               §§goto(addr48);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr48:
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
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.headerTextLabel.text = LocaUtils.getString("rcl.booklayer.inventory","rcl.booklayer.inventory.buildings.title.capital");
            if(!_loc2_)
            {
               this.minimisedLabel.text = LocaUtils.getString("rcl.booklayer.inventory","rcl.booklayer.inventory.minimised");
               if(!(_loc2_ && _loc3_))
               {
                  this.flavourTextLabel.text = LocaUtils.getString("rcl.booklayer.inventory","rcl.booklayer.inventory.flavour");
                  if(_loc2_)
                  {
                  }
               }
               this.playfieldItemList.addEventListener(IndexChangeEvent.CHANGE,this.handleListIndexChanged);
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr78);
            }
         }
         this.setTooltips();
         addr78:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr69);
         }
         §§push(Boolean(this._data));
         if(_loc1_ || Boolean(this))
         {
            if(§§pop())
            {
               if(_loc1_ || _loc1_)
               {
                  §§pop();
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this._isDirty);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(§§pop());
                     }
                  }
                  §§goto(addr69);
               }
            }
         }
         if(§§pop())
         {
            if(_loc1_)
            {
               this._isDirty = false;
               if(_loc1_)
               {
                  §§goto(addr69);
               }
            }
         }
         addr69:
         this.calculateListGap();
         if(_loc1_ || _loc1_)
         {
            this.handleSortingChanged();
            if(!(_loc2_ && _loc2_))
            {
               this.checkPreSelection();
               if(_loc1_)
               {
                  this.sortingResidentialButton.amountLabelValue = this._data.getCategoryAmountLabel(this.sortingResidentialButton.value.toString());
                  if(_loc1_)
                  {
                  }
                  addr158:
                  this.minimize = this._data.minimized;
               }
            }
            this.sortingCommercialButton.amountLabelValue = this._data.getCategoryAmountLabel(this.sortingCommercialButton.value.toString());
            if(_loc1_ || _loc2_)
            {
               this.sortingDecorationButton.amountLabelValue = this._data.getCategoryAmountLabel(this.sortingDecorationButton.value.toString());
               if(_loc1_)
               {
                  this.sortingEmergencyButton.amountLabelValue = this._data.getCategoryAmountLabel(this.sortingEmergencyButton.value.toString());
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr158);
         }
      }
      
      private function checkPreSelection() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this._data.preselectedIndex != -1)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr41);
         }
         this.playfieldItemList.addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleListUpdate);
         addr41:
      }
      
      private function handleListUpdate(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.playfieldItemList);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleListUpdate);
               if(_loc2_)
               {
                  §§push(this.playfieldItemList);
                  if(_loc2_)
                  {
                  }
                  addr79:
                  §§pop().ensureIndexIsVisible(this._data.preselectedIndex);
               }
               §§goto(addr80);
            }
            §§push(this._data);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop().preselectedIndex);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§pop().selectedIndex = §§pop();
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr80:
                  return;
               }
            }
         }
         §§goto(addr79);
         §§push(this.playfieldItemList);
      }
      
      private function handleSortingChanged(param1:ItemClickEvent = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(param1)
            {
               if(_loc3_)
               {
                  dispatchEvent(new Event(EVENT_ALL_DESELECTED,false));
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§push(this.playfieldItemList);
            §§push(this._data);
            if(_loc3_)
            {
               addr87:
               if(this.sortingButtons.selectedValue != null)
               {
                  §§push(this.sortingButtons.selectedValue.toString());
               }
               §§pop().dataProvider = §§pop().getSortedItemList(§§pop());
            }
            §§push(ServerTagConstants.RESIDENTIAL);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop());
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr87);
         }
      }
      
      private function set minimize(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this.minimiseButton)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr41);
         }
         this.minimiseButton.selected = param1;
         if(!_loc2_)
         {
            this.handleMinimiseButton();
         }
         addr41:
      }
      
      private function handleMinimiseButton(param1:Event = null) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(!this.minimiseButton.selected)
            {
               if(_loc4_)
               {
                  §§push(this.background);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§push(0);
                     if(_loc4_ || Boolean(param1))
                     {
                        §§pop().top = §§pop();
                        if(_loc3_)
                        {
                        }
                        addr274:
                        dispatchEvent(new Event(EVENT_MINIMIZED_CHANGED,true));
                        return;
                        addr195:
                     }
                     addr263:
                     var _loc2_:*;
                     this.playfieldItemList.includeInLayout = _loc2_ = false;
                     addr266:
                     this.playfieldItemList.visible = _loc2_;
                     addr249:
                     if(_loc4_ || Boolean(param1))
                     {
                     }
                     §§goto(addr274);
                  }
                  addr199:
                  §§pop().top = §§pop();
                  if(_loc4_ || _loc2_)
                  {
                     addr207:
                     this.height = 40;
                     if(!_loc3_)
                     {
                        addr215:
                        this.minimisedLabel.visible = true;
                        if(!_loc3_)
                        {
                           addr225:
                           this.flavourTextLabel.includeInLayout = _loc2_ = false;
                           addr228:
                           this.flavourTextLabel.visible = _loc2_;
                           if(_loc4_ || _loc2_)
                           {
                              addr236:
                              this.sortingButtonGroup.visible = this.sortingButtonGroup.includeInLayout = false;
                              if(_loc3_)
                              {
                              }
                              §§goto(addr274);
                           }
                        }
                        §§goto(addr274);
                     }
                  }
                  §§goto(addr249);
               }
               this.height = 150;
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(this.minimisedLabel);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(false);
                     if(!_loc3_)
                     {
                        §§pop().visible = §§pop();
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(this.flavourTextLabel);
                           if(!_loc3_)
                           {
                              §§push(this.flavourTextLabel);
                              if(_loc4_)
                              {
                                 §§push(true);
                                 if(_loc4_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc3_)
                                    {
                                       _loc2_ = §§pop();
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(_loc4_ || Boolean(param1))
                                          {
                                             §§push(_loc2_);
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   §§goto(addr195);
                                                }
                                             }
                                          }
                                          §§goto(addr228);
                                       }
                                    }
                                 }
                              }
                           }
                           §§goto(addr225);
                        }
                        else
                        {
                           §§goto(addr207);
                        }
                     }
                  }
                  §§goto(addr215);
               }
               §§goto(addr236);
            }
            else
            {
               §§push(this.background);
            }
            §§goto(addr199);
            §§push(-110);
         }
         this.sortingButtonGroup.includeInLayout = _loc2_ = true;
         this.sortingButtonGroup.visible = _loc2_;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§push(this.playfieldItemList);
            if(_loc4_ || Boolean(param1))
            {
               §§push(this.playfieldItemList);
               if(_loc4_ || _loc2_)
               {
                  §§push(true);
                  if(_loc4_)
                  {
                     §§push(§§pop());
                     if(_loc4_)
                     {
                        _loc2_ = §§pop();
                        if(!(_loc3_ && _loc2_))
                        {
                           §§pop().includeInLayout = §§pop();
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(_loc2_);
                              if(!_loc3_)
                              {
                                 if(_loc4_)
                                 {
                                    §§pop().visible = §§pop();
                                    if(_loc4_)
                                    {
                                       §§goto(addr274);
                                    }
                                    else
                                    {
                                       §§goto(addr225);
                                    }
                                 }
                              }
                           }
                           §§goto(addr266);
                        }
                     }
                  }
               }
            }
            §§goto(addr263);
         }
         §§goto(addr236);
      }
      
      private function setTooltips() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.sortingResidentialButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.category.residential");
            if(!_loc2_)
            {
               this.sortingCommercialButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.category.shops");
               if(_loc1_)
               {
                  this.sortingDecorationButton.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.category.decoration");
                  if(_loc1_)
                  {
                  }
               }
               addr65:
               this.minimiseButton.toolTip = LocaUtils.getString("rcl.tooltips.hipInventory","rcl.tooltips.hipInventory.minimize");
            }
            this.sortingEmergencyButton.toolTip = LocaUtils.getString("rcl.booklayer.inventory","rcl.booklayer.inventory.category.tooltip.emergencyItems");
            if(!_loc2_)
            {
               §§goto(addr65);
            }
         }
      }
      
      private function handleListIndexChanged(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1.newIndex == -1)
            {
               if(_loc2_ || Boolean(this))
               {
                  dispatchEvent(new Event(EVENT_ALL_DESELECTED,false));
               }
            }
         }
      }
      
      public function set data(param1:PlayfieldItemInventoryViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._isDirty = true;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr48);
         }
         this._data = param1;
         if(_loc3_)
         {
            invalidateProperties();
         }
         addr48:
      }
      
      public function set sortCategory(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.sortingButtons.selectedValue = param1;
            if(!_loc3_)
            {
               this.handleSortingChanged();
            }
         }
      }
      
      public function get inventoryMinimized() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this.minimiseButton)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            return false;
         }
         return this.minimiseButton.selected;
      }
      
      public function scrollToIndex(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§goto(addr77);
         }
         §§push(this.playfieldItemList);
         if(_loc3_ || Boolean(this))
         {
            §§pop().addEventListener(FlexEvent.UPDATE_COMPLETE,this.handleListReadyToScroll);
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr75);
         }
         addr77:
         if(param1 != -1)
         {
            if(_loc3_)
            {
               §§push(this.playfieldItemList);
               if(!_loc2_)
               {
                  if(§§pop().currentState == null)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        this._scrollIndexWaiting = param1;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr75:
               §§pop().ensureIndexIsVisible(param1);
            }
            §§goto(addr75);
            §§push(this.playfieldItemList);
         }
      }
      
      public function resetSelection() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.playfieldItemList.selectedIndex = -1;
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr39);
         }
         dispatchEvent(new Event(EVENT_ALL_DESELECTED,false));
         addr39:
      }
      
      private function handleListReadyToScroll(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this.playfieldItemList);
            if(!_loc2_)
            {
               §§pop().removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handleListReadyToScroll);
               if(_loc3_)
               {
                  if(this._scrollIndexWaiting != -1)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr69:
                     this._scrollIndexWaiting = -1;
                  }
               }
               §§goto(addr72);
            }
            §§goto(addr59);
         }
         addr59:
         §§pop().ensureIndexIsVisible(this._scrollIndexWaiting);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr69);
         }
         addr72:
         this.playfieldItemList;
      }
      
      private function calculateListGap() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || _loc2_)
         {
            if(!this.playfieldItemList.dataProvider)
            {
               if(_loc6_ && Boolean(this))
               {
               }
            }
            §§push(ImprovementInventoryItemRenderer.itemWidth);
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(§§pop());
            }
            var _loc1_:* = §§pop();
            var _loc2_:Number = 82;
            §§push(this.playfieldItemList.width - _loc2_);
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(§§pop());
            }
            var _loc3_:* = §§pop();
            var _loc4_:int = Math.floor(_loc3_ / _loc1_);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               (this.playfieldItemList.dataGroup.layout as HorizontalLayout).gap = (_loc3_ - _loc4_ * _loc1_) / _loc4_;
            }
            return;
         }
      }
      
      private function handleMinimisedComponentClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(Boolean(this._data));
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§pop();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr64);
                  }
                  §§goto(addr56);
               }
               addr49:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     addr56:
                     if(!§§pop())
                     {
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           §§goto(addr64);
                        }
                     }
                     addr64:
                     this.minimize = false;
                     return;
                     §§push(param1.target is ToggleButton);
                  }
               }
               §§goto(addr64);
            }
            addr46:
            §§push(§§pop());
            if(!_loc2_)
            {
               §§goto(addr49);
            }
            §§goto(addr56);
         }
         §§push(this.inventoryMinimized);
         if(!_loc2_)
         {
            §§goto(addr46);
         }
         §§goto(addr56);
      }
      
      private function _PlayfieldItemInventoryView_RadioButtonGroup1_i() : RadioButtonGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadioButtonGroup = new RadioButtonGroup();
         if(!_loc3_)
         {
            _loc1_.addEventListener("itemClick",this.__sortingButtons_itemClick);
            if(_loc2_ || Boolean(this))
            {
               _loc1_.initialized(this,"sortingButtons");
               if(_loc3_)
               {
               }
               §§goto(addr62);
            }
         }
         this.sortingButtons = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"sortingButtons",this.sortingButtons);
         }
         addr62:
         return _loc1_;
      }
      
      public function __sortingButtons_itemClick(param1:ItemClickEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleSortingChanged(param1);
         }
      }
      
      private function _PlayfieldItemInventoryView_HScaleThreeComponent1_i() : HScaleThreeComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HScaleThreeComponent = new HScaleThreeComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr82);
         }
         _loc1_.height = 150;
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceNameLeft = "inventory_bg_left";
               if(_loc2_ && Boolean(this))
               {
               }
               addr77:
               _loc1_.id = "background";
               if(!_loc2_)
               {
                  §§goto(addr82);
               }
               §§goto(addr94);
            }
            _loc1_.dynaBmpSourceNameMiddle = "inventory_bg_middle";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceNameRight = "inventory_bg_right";
               if(_loc3_)
               {
               }
               addr82:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr94:
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr115);
                  }
               }
               this.background = _loc1_;
               if(_loc3_)
               {
                  addr109:
                  BindingManager.executeBindings(this,"background",this.background);
               }
               addr115:
               return _loc1_;
            }
            §§goto(addr77);
         }
         §§goto(addr109);
      }
      
      private function _PlayfieldItemInventoryView_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._PlayfieldItemInventoryView_Group2_c(),this._PlayfieldItemInventoryView_LocaLabel3_i(),this._PlayfieldItemInventoryView_HGroup3_c()];
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr64:
               _loc1_.document = this;
               §§goto(addr67);
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 30;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._PlayfieldItemInventoryView_Rect1_c(),this._PlayfieldItemInventoryView_HGroup1_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            _loc1_.addEventListener("click",this.___PlayfieldItemInventoryView_Group2_click);
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               addr74:
               _loc1_.document = this;
               §§goto(addr77);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_Rect1_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.left = 10;
            if(_loc2_)
            {
               _loc1_.right = 10;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.top = 5;
                  if(!_loc3_)
                  {
                     _loc1_.bottomLeftRadiusX = 10;
                     if(_loc2_)
                     {
                        _loc1_.bottomLeftRadiusY = 30;
                        if(_loc3_)
                        {
                        }
                        addr126:
                        _loc1_.maxHeight = 24;
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           addr143:
                           _loc1_.fill = this._PlayfieldItemInventoryView_RadialGradient1_c();
                           if(_loc2_)
                           {
                           }
                           addr161:
                           _loc1_.initialized(this,null);
                           §§goto(addr165);
                        }
                     }
                  }
                  addr111:
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     _loc1_.minHeight = 24;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§goto(addr126);
                     }
                     addr165:
                     return _loc1_;
                  }
                  §§goto(addr143);
               }
               _loc1_.bottomRightRadiusX = 10;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.bottomRightRadiusY = 30;
                  if(_loc2_)
                  {
                     _loc1_.topLeftRadiusX = 10;
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.topLeftRadiusY = 30;
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr143);
               }
               addr106:
               _loc1_.topRightRadiusY = 30;
               if(!_loc3_)
               {
                  §§goto(addr111);
               }
               §§goto(addr143);
            }
            _loc1_.topRightRadiusX = 10;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr106);
            }
            §§goto(addr126);
         }
         _loc1_.filters = [this._PlayfieldItemInventoryView_DropShadowFilter1_c()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr161);
         }
         §§goto(addr143);
      }
      
      private function _PlayfieldItemInventoryView_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadialGradient = new RadialGradient();
         if(_loc3_ || _loc2_)
         {
            _loc1_.entries = [this._PlayfieldItemInventoryView_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.color = 165328;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.ratio = 0.5;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.alpha = 0.45;
               }
            }
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(_loc2_)
         {
            _loc1_.distance = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr63);
         }
         _loc1_.blurX = 3;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.blurY = 3;
            if(_loc2_ || Boolean(this))
            {
               addr63:
               _loc1_.color = 165328;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr73:
                  _loc1_.alpha = 0.45;
               }
               return _loc1_;
            }
         }
         §§goto(addr73);
      }
      
      private function _PlayfieldItemInventoryView_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.paddingLeft = 18;
               if(_loc3_ && Boolean(this))
               {
               }
               addr70:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr75);
         }
         _loc1_.paddingRight = 16;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._PlayfieldItemInventoryView_BriskImageDynaLib1_c(),this._PlayfieldItemInventoryView_LocaLabel1_i(),this._PlayfieldItemInventoryView_Group3_c(),this._PlayfieldItemInventoryView_LocaLabel2_i(),this._PlayfieldItemInventoryView_HGroup2_i(),this._PlayfieldItemInventoryView_VGroup2_c()];
            if(_loc2_)
            {
               §§goto(addr70);
            }
         }
         addr75:
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.height = 37;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.width = 49;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "icon_puzzle";
               if(_loc2_)
               {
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
            §§goto(addr74);
         }
         _loc1_.top = 4;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "StatusBarStylePadding";
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.setStyle("paddingTop",11);
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr85:
                  BindingManager.executeBindings(this,"headerTextLabel",this.headerTextLabel);
               }
            }
            _loc1_.id = "headerTextLabel";
            if(!_loc2_)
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
                  §§goto(addr85);
               }
               this.headerTextLabel = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr85);
               }
            }
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 18;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr46);
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "elevenWhiteLeft";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.visible = false;
                     if(!_loc2_)
                     {
                        _loc1_.setStyle("paddingTop",13);
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                     addr100:
                     BindingManager.executeBindings(this,"minimisedLabel",this.minimisedLabel);
                  }
                  _loc1_.id = "minimisedLabel";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr100);
               }
               addr90:
               this.minimisedLabel = _loc1_;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr100);
               }
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr90);
            }
            §§goto(addr100);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = -4;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._PlayfieldItemInventoryView_InventoryRadioButton1_i(),this._PlayfieldItemInventoryView_InventoryRadioButton2_i(),this._PlayfieldItemInventoryView_InventoryRadioButton3_i(),this._PlayfieldItemInventoryView_InventoryRadioButton4_i()];
               if(_loc3_)
               {
               }
               addr67:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr72:
                  this.sortingButtonGroup = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr83);
               }
            }
            _loc1_.id = "sortingButtonGroup";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr67);
                  }
                  addr83:
                  return _loc1_;
               }
               §§goto(addr72);
            }
         }
         BindingManager.executeBindings(this,"sortingButtonGroup",this.sortingButtonGroup);
         §§goto(addr72);
      }
      
      private function _PlayfieldItemInventoryView_InventoryRadioButton1_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(_loc3_)
         {
            _loc1_.styleName = "residentials";
            if(_loc2_ && _loc2_)
            {
            }
            addr67:
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr84:
               this.sortingResidentialButton = _loc1_;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr100);
            }
            §§goto(addr94);
         }
         _loc1_.groupName = "sortingButtons";
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "sortingResidentialButton";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr94:
                  BindingManager.executeBindings(this,"sortingResidentialButton",this.sortingResidentialButton);
                  addr100:
                  return _loc1_;
               }
               §§goto(addr84);
            }
            §§goto(addr67);
         }
         §§goto(addr84);
      }
      
      private function _PlayfieldItemInventoryView_InventoryRadioButton2_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "commercials";
            if(!_loc2_)
            {
               _loc1_.groupName = "sortingButtons";
               if(_loc3_)
               {
                  _loc1_.id = "sortingCommercialButton";
                  if(!_loc2_)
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
                  }
                  this.sortingCommercialButton = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"sortingCommercialButton",this.sortingCommercialButton);
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_InventoryRadioButton3_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.styleName = "decorations";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.groupName = "sortingButtons";
               if(_loc2_)
               {
               }
               §§goto(addr51);
            }
            _loc1_.id = "sortingDecorationButton";
            if(!_loc3_)
            {
               addr51:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr89);
                  }
               }
               this.sortingDecorationButton = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"sortingDecorationButton",this.sortingDecorationButton);
         addr89:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_InventoryRadioButton4_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(_loc3_)
         {
            _loc1_.styleName = "emergency";
            if(_loc3_ || _loc3_)
            {
               _loc1_.groupName = "sortingButtons";
               if(_loc3_)
               {
                  _loc1_.id = "sortingEmergencyButton";
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr79);
         }
         this.sortingEmergencyButton = _loc1_;
         if(!_loc2_)
         {
            addr79:
            BindingManager.executeBindings(this,"sortingEmergencyButton",this.sortingEmergencyButton);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.paddingTop = 10;
            if(_loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.mxmlContent = [this._PlayfieldItemInventoryView_ToggleButton1_i()];
         if(_loc2_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr63:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_ToggleButton1_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "inventoryMinimize";
            if(!_loc2_)
            {
               _loc1_.addEventListener("change",this.__minimiseButton_change);
               if(_loc3_)
               {
                  _loc1_.id = "minimiseButton";
                  if(_loc3_)
                  {
                  }
                  addr61:
                  this.minimiseButton = _loc1_;
                  if(_loc3_)
                  {
                     addr66:
                     BindingManager.executeBindings(this,"minimiseButton",this.minimiseButton);
                  }
               }
               addr56:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr61);
               }
               §§goto(addr66);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr56);
               }
            }
            §§goto(addr61);
         }
         return _loc1_;
      }
      
      public function __minimiseButton_change(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleMinimiseButton(param1);
         }
      }
      
      public function ___PlayfieldItemInventoryView_Group2_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.handleMinimisedComponentClick(param1);
         }
      }
      
      private function _PlayfieldItemInventoryView_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "improvementInventoryFlavour";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.maxDisplayedLines = 1;
               if(!_loc3_)
               {
                  _loc1_.setStyle("paddingLeft",58);
                  if(!_loc3_)
                  {
                     _loc1_.setStyle("paddingTop",2);
                     if(!_loc3_)
                     {
                        _loc1_.id = "flavourTextLabel";
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                        §§goto(addr90);
                     }
                  }
                  addr73:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§goto(addr90);
                  }
               }
               BindingManager.executeBindings(this,"flavourTextLabel",this.flavourTextLabel);
               §§goto(addr90);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr73);
            }
            §§goto(addr90);
         }
         addr90:
         this.flavourTextLabel = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.paddingLeft = 9;
               if(_loc2_)
               {
               }
            }
            _loc1_.paddingRight = 9;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingTop = -5;
               if(_loc2_)
               {
               }
               §§goto(addr78);
            }
         }
         _loc1_.mxmlContent = [this._PlayfieldItemInventoryView_Group4_c()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr78:
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && Boolean(this))
               {
               }
               addr73:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._PlayfieldItemInventoryView_StandardInventoryList1_i(),this._PlayfieldItemInventoryView_UiInfolayerAlignmentLine1_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr73);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _PlayfieldItemInventoryView_StandardInventoryList1_i() : StandardInventoryList
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StandardInventoryList = new StandardInventoryList();
         if(_loc3_ || _loc2_)
         {
            _loc1_.itemRenderer = this._PlayfieldItemInventoryView_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.setStyle("skinClass",PlayfieldItemInventoryListSkin);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr109);
               }
               addr103:
               BindingManager.executeBindings(this,"playfieldItemList",this.playfieldItemList);
               §§goto(addr109);
            }
            §§goto(addr76);
         }
         _loc1_.addEventListener("resize",this.__playfieldItemList_resize);
         if(!_loc2_)
         {
            _loc1_.id = "playfieldItemList";
            if(!_loc2_)
            {
               addr76:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr109);
                  }
               }
               this.playfieldItemList = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr103);
               }
               §§goto(addr109);
            }
            addr109:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _PlayfieldItemInventoryView_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.generator = PlayfieldItemInventoryRenderer;
         }
         return _loc1_;
      }
      
      public function __playfieldItemList_resize(param1:ResizeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.calculateListGap();
         }
      }
      
      private function _PlayfieldItemInventoryView_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!_loc2_)
         {
            _loc1_.left = 90;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = 90;
               if(_loc3_)
               {
                  _loc1_.right = 90;
                  if(_loc3_)
                  {
                     _loc1_.lineId = 0;
                     if(_loc2_)
                     {
                     }
                     addr62:
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                        addr89:
                        BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
                     }
                  }
               }
               this.uiInfolayerAlignmentLine = _loc1_;
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr89);
               }
            }
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr62);
            }
            §§goto(addr89);
         }
         return _loc1_;
      }
      
      public function ___PlayfieldItemInventoryView_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _PlayfieldItemInventoryView_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               addr94:
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && Boolean(this)))
               {
                  addr109:
                  §§push(2);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Object
                     {
                        return ServerTagConstants.SHOP;
                     },null,"sortingCommercialButton.value");
                     if(!_loc3_)
                     {
                        §§goto(addr215);
                     }
                     §§goto(addr182);
                  }
                  addr173:
                  §§pop()[§§pop()] = new Binding(this,function():Object
                  {
                     return PlayfieldItemInventoryViewProxy.CATEGORY_EMERGENCY_INVENTORY;
                  },null,"sortingEmergencyButton.value");
                  if(!_loc3_)
                  {
                     addr182:
                     §§push(§§newactivation());
                     if(_loc2_ || _loc1_)
                     {
                        addr197:
                        §§push(§§pop().§§slot[1]);
                        if(!(_loc3_ && _loc1_))
                        {
                           addr205:
                           §§goto(addr206);
                           §§push(5);
                        }
                     }
                     §§goto(addr215);
                  }
                  §§goto(addr206);
               }
               §§push(3);
               if(_loc2_)
               {
                  §§pop()[§§pop()] = new Binding(this,function():Object
                  {
                     return ServerTagConstants.DECORATION;
                  },null,"sortingDecorationButton.value");
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               §§goto(addr206);
            }
            addr154:
            §§push(§§newactivation());
            if(!(_loc3_ && _loc2_))
            {
               addr162:
               §§push(§§pop().§§slot[1]);
               if(!_loc3_)
               {
                  §§goto(addr165);
               }
               §§goto(addr205);
            }
            §§goto(addr197);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc2_))
         {
            §§push(0);
            if(!(_loc3_ && _loc2_))
            {
               §§pop()[§§pop()] = new Binding(this,function():Object
               {
                  return ServerTagConstants.RESIDENTIAL;
               },null,"sortingButtons.selectedValue");
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§newactivation());
                  if(_loc2_ || _loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc2_)
                     {
                        §§push(1);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr173);
                     }
                     §§goto(addr109);
                  }
                  §§goto(addr197);
               }
               §§goto(addr154);
            }
            §§pop()[§§pop()] = new Binding(this,function():Object
            {
               return ServerTagConstants.RESIDENTIAL;
            },null,"sortingResidentialButton.value");
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr94);
               }
               §§goto(addr162);
            }
            §§goto(addr165);
         }
         addr215:
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§push(§§pop().§§slot[1]);
            if(_loc2_ || Boolean(this))
            {
            }
            addr165:
            §§push(4);
            if(_loc2_ || Boolean(this))
            {
            }
            addr206:
            §§pop()[§§pop()] = new Binding(this,function():uint
            {
               return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
            },null,"uiInfolayerAlignmentLine.alignment");
            §§push(§§newactivation());
         }
         return §§pop().§§slot[1];
      }
      
      [Bindable(event="propertyChange")]
      public function get background() : HScaleThreeComponent
      {
         return this._1332194002background;
      }
      
      public function set background(param1:HScaleThreeComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1332194002background;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1332194002background = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourTextLabel() : LocaLabel
      {
         return this._1310457130flavourTextLabel;
      }
      
      public function set flavourTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1310457130flavourTextLabel;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourTextLabel",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1310457130flavourTextLabel = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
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
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this._1105049158headerTextLabel = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerTextLabel",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get minimiseButton() : ToggleButton
      {
         return this._854143319minimiseButton;
      }
      
      public function set minimiseButton(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._854143319minimiseButton;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this._854143319minimiseButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"minimiseButton",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get minimisedLabel() : LocaLabel
      {
         return this._1789086453minimisedLabel;
      }
      
      public function set minimisedLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1789086453minimisedLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1789086453minimisedLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"minimisedLabel",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get playfieldItemList() : StandardInventoryList
      {
         return this._1943769783playfieldItemList;
      }
      
      public function set playfieldItemList(param1:StandardInventoryList) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1943769783playfieldItemList;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1943769783playfieldItemList = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playfieldItemList",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingButtonGroup() : HGroup
      {
         return this._1551432119sortingButtonGroup;
      }
      
      public function set sortingButtonGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1551432119sortingButtonGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1551432119sortingButtonGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingButtonGroup",_loc2_,param1));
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
      public function get sortingButtons() : RadioButtonGroup
      {
         return this._353794723sortingButtons;
      }
      
      public function set sortingButtons(param1:RadioButtonGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._353794723sortingButtons;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._353794723sortingButtons = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingButtons",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingCommercialButton() : InventoryRadioButton
      {
         return this._62340928sortingCommercialButton;
      }
      
      public function set sortingCommercialButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._62340928sortingCommercialButton;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._62340928sortingCommercialButton = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingCommercialButton",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingDecorationButton() : InventoryRadioButton
      {
         return this._930584998sortingDecorationButton;
      }
      
      public function set sortingDecorationButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._930584998sortingDecorationButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._930584998sortingDecorationButton = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingDecorationButton",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingEmergencyButton() : InventoryRadioButton
      {
         return this._752823809sortingEmergencyButton;
      }
      
      public function set sortingEmergencyButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._752823809sortingEmergencyButton;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._752823809sortingEmergencyButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingEmergencyButton",_loc2_,param1));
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
      public function get sortingResidentialButton() : InventoryRadioButton
      {
         return this._527723058sortingResidentialButton;
      }
      
      public function set sortingResidentialButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._527723058sortingResidentialButton;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._527723058sortingResidentialButton = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingResidentialButton",_loc2_,param1));
            }
         }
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
         addr67:
      }
   }
}

