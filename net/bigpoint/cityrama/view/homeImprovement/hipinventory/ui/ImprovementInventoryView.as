package net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui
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
   import mx.events.ItemClickEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.ResizeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import mx.resources.ResourceManager;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.HScaleThreeComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.StandardInventoryList;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.ImprovementInventoryItemRenderer;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.InventoryRadioButton;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.skins.ImprovementInventorySkinClass;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.vo.ImprovementInventoryItemRendererVo;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.vo.ImprovementInventoryViewVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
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
   
   public class ImprovementInventoryView extends Group implements IBindingClient
   {
      public static const ALL_DESELECTED:String = "ALL_DESELECTED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         ALL_DESELECTED = "ALL_DESELECTED";
      }
      
      private var _1332194002background:HScaleThreeComponent;
      
      private var _1310457130flavourTextLabel:LocaLabel;
      
      private var _1105049158headerTextLabel:LocaLabel;
      
      private var _1808398663improvementItemList:StandardInventoryList;
      
      private var _678297490minimizeToggle:ToggleButton;
      
      private var _1623077105sortingAllButton:InventoryRadioButton;
      
      private var _1551432119sortingButtonGroup:HGroup;
      
      private var _353794723sortingButtons:RadioButtonGroup;
      
      private var _1821219679sortingCommonButton:InventoryRadioButton;
      
      private var _1371491525sortingEpicButton:InventoryRadioButton;
      
      private var _1591903273sortingLegendaryButton:InventoryRadioButton;
      
      private var _1991244568sortingRareButton:InventoryRadioButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dirty:Boolean;
      
      private var _data:ImprovementInventoryViewVo;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ImprovementInventoryView()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc1_)
         {
            §§push(null);
            if(_loc4_ || Boolean(this))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr134:
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[3] = this;
                  if(_loc4_ || Boolean(this))
                  {
                     addr144:
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        addr292:
                        i = 0;
                        addr295:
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
                                    if(!(_loc4_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_ || _loc2_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!(_loc4_ || Boolean(this)))
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(_loc4_)
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(!_loc4_)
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
                        addr291:
                     }
                     addr201:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return ImprovementInventoryView[param1];
                     },bindings,watchers);
                     if(!_loc3_)
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_)
                        {
                        }
                     }
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(!_loc3_)
                     {
                        this.percentWidth = 100;
                        if(_loc4_)
                        {
                           addr251:
                           this.height = 150;
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           §§goto(addr295);
                        }
                        this.top = -4;
                        if(_loc4_)
                        {
                           addr266:
                           this.mxmlContent = [this._ImprovementInventoryView_HScaleThreeComponent1_i(),this._ImprovementInventoryView_VGroup1_c()];
                           if(_loc4_)
                           {
                           }
                           §§goto(addr295);
                        }
                        addr279:
                        this.addEventListener("creationComplete",this.___ImprovementInventoryView_Group1_creationComplete);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§goto(addr291);
                        }
                        §§goto(addr295);
                     }
                  }
                  addr275:
                  this._ImprovementInventoryView_RadioButtonGroup1_i();
                  if(!_loc3_)
                  {
                     §§goto(addr279);
                  }
                  §§goto(addr295);
               }
               §§push(§§newactivation());
               if(!(_loc3_ && Boolean(this)))
               {
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_homeImprovement_hipinventory_ui_ImprovementInventoryViewWatcherSetupUtil");
                  addr162:
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(§§newactivation());
                     if(_loc4_ || _loc1_)
                     {
                        addr189:
                        §§pop().§§slot[5]["init"](null);
                        if(!_loc3_)
                        {
                           §§goto(addr201);
                        }
                        §§goto(addr275);
                     }
                  }
                  §§goto(addr251);
               }
               §§goto(addr292);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc3_ && _loc3_))
                        {
                           super();
                           if(_loc4_ || _loc1_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr189);
                              }
                           }
                           addr131:
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§goto(addr134);
                           }
                           §§goto(addr162);
                        }
                        §§goto(addr201);
                     }
                     §§goto(addr292);
                  }
                  §§goto(addr134);
               }
               §§goto(addr266);
            }
            §§goto(addr144);
         }
         §§pop().§§slot[1] = this._ImprovementInventoryView_bindingsSetup();
         if(!_loc3_)
         {
            §§push(§§newactivation());
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[2] = [];
               if(!(_loc3_ && _loc1_))
               {
                  §§goto(addr131);
               }
               §§goto(addr144);
            }
            §§goto(addr134);
         }
         §§goto(addr292);
      }
      
      private static function getEmptySlotsCount(param1:IList) : int
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ImprovementInventoryItemRendererVo = null;
         if(_loc6_ || Boolean(param1))
         {
            if(param1 == null)
            {
               if(_loc6_ || Boolean(param1))
               {
                  §§push(-1);
                  if(_loc6_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr45);
            }
         }
         addr45:
         var _loc2_:* = §§pop();
         for each(_loc3_ in param1)
         {
            if(!_loc7_)
            {
               if(_loc3_.isEmpty)
               {
                  if(!_loc7_)
                  {
                     _loc2_++;
                  }
               }
            }
         }
         0;
         return _loc2_;
      }
      
      private static function getNonEmptySlotsCount(param1:IList) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            if(param1 == null)
            {
               if(_loc4_ || _loc3_)
               {
                  §§push(-1);
                  if(_loc4_ || _loc3_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr57);
            }
         }
         addr57:
         var _loc2_:* = §§pop();
         int(param1.length);
         return _loc2_ - getEmptySlotsCount(param1);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            ImprovementInventoryView._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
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
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this.headerTextLabel);
            §§push(ResourceManager.getInstance());
            §§push("rcl.booklayer.hipInventory");
            if(_loc3_)
            {
               §§goto(addr40);
            }
            §§push("rcl.booklayer.hipInventory.title.capital");
            if(!(_loc2_ && Boolean(this)))
            {
               addr40:
               §§goto(addr42);
            }
            addr42:
            §§push("");
            if(!_loc2_)
            {
               §§push(§§pop() + §§pop());
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop() + "");
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr109);
         }
         §§push(this.flavourTextLabel);
         §§push(ResourceManager.getInstance());
         §§push("rcl.booklayer.hipInventory");
         if(_loc3_)
         {
            addr79:
            §§push("");
            if(!_loc2_)
            {
               §§push(§§pop() + §§pop());
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(_loc3_ || Boolean(this))
            {
               this.improvementItemList.addEventListener(IndexChangeEvent.CHANGE,this.improvementItemList_changeHandler);
               if(!(_loc2_ && _loc3_))
               {
                  addr109:
                  this.setToolTips();
                  return;
               }
            }
            §§goto(addr40);
         }
         §§push("rcl.booklayer.hipInventory.flavour");
         if(!(_loc2_ && _loc3_))
         {
            §§push(§§pop() + "");
         }
         §§goto(addr79);
      }
      
      private function improvementItemList_changeHandler(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            if(param1.newIndex == -1)
            {
               if(!_loc3_)
               {
                  dispatchEvent(new Event(ALL_DESELECTED,false));
               }
            }
         }
      }
      
      private function setToolTips() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this.sortingAllButton);
            §§push(ResourceManager.getInstance());
            §§push("rcl.tooltips.hipInventory");
            if(!(_loc1_ && Boolean(this)))
            {
               addr45:
               addr47:
               §§push("");
               if(_loc2_ || _loc2_)
               {
                  §§push(§§pop() + §§pop());
               }
               §§pop().toolTip = §§pop().getString(§§pop(),§§pop() + "");
               if(_loc2_ || _loc2_)
               {
                  §§push(this.sortingLegendaryButton);
                  §§push(ResourceManager.getInstance());
                  §§push("rcl.tooltips.hipInventory");
                  if(!(_loc1_ && _loc1_))
                  {
                     addr77:
                     §§push("");
                     if(!_loc1_)
                     {
                        §§push(§§pop() + §§pop());
                     }
                     §§pop().toolTip = §§pop().getString(§§pop(),§§pop());
                     if(_loc2_)
                     {
                        §§push(this.sortingEpicButton);
                        §§push(ResourceManager.getInstance());
                        §§push("rcl.tooltips.hipInventory");
                        if(!_loc1_)
                        {
                           addr109:
                           §§push("");
                           if(_loc2_)
                           {
                              §§push(§§pop() + §§pop());
                           }
                           §§pop().toolTip = §§pop().getString(§§pop(),§§pop());
                           if(_loc2_)
                           {
                           }
                           this.minimizeToggle.toolTip = ResourceManager.getInstance().getString("rcl.tooltips.hipInventory" + "","rcl.tooltips.hipInventory.minimize" + "");
                        }
                        §§push("rcl.tooltips.hipInventory.category.epic");
                        if(!(_loc1_ && _loc1_))
                        {
                           §§push(§§pop() + "");
                        }
                        §§goto(addr109);
                     }
                     addr148:
                     §§push(this.sortingRareButton);
                     §§push(ResourceManager.getInstance());
                     §§push("rcl.tooltips.hipInventory");
                     if(!(_loc1_ && Boolean(this)))
                     {
                        addr181:
                        §§push("");
                        if(!_loc1_)
                        {
                           §§push(§§pop() + §§pop());
                        }
                        §§pop().toolTip = §§pop().getString(§§pop(),§§pop());
                        if(_loc2_)
                        {
                           §§goto(addr109);
                        }
                     }
                     §§push("rcl.tooltips.hipInventory.category.rare");
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push(§§pop() + "");
                     }
                     §§goto(addr181);
                  }
                  §§push("rcl.tooltips.hipInventory.category.legendary");
                  if(!_loc1_)
                  {
                     §§push(§§pop() + "");
                  }
                  §§goto(addr77);
               }
               §§push(this.sortingCommonButton);
               §§push(ResourceManager.getInstance());
               §§push("rcl.tooltips.hipInventory");
               if(!_loc1_)
               {
                  addr137:
                  §§push("");
                  if(_loc2_ || _loc1_)
                  {
                     §§push(§§pop() + §§pop());
                  }
                  §§pop().toolTip = §§pop().getString(§§pop(),§§pop() + "");
                  if(_loc2_ || _loc1_)
                  {
                     §§goto(addr148);
                  }
                  §§goto(addr109);
               }
               §§push("rcl.tooltips.hipInventory.category.common");
               if(_loc2_ || _loc1_)
               {
               }
               §§goto(addr137);
            }
            §§push("rcl.tooltips.hipInventory.category.all");
            if(_loc2_)
            {
               §§goto(addr45);
            }
            §§goto(addr47);
         }
      }
      
      public function set data(param1:ImprovementInventoryViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || _loc3_)
               {
                  this._dirty = true;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr51);
         }
         this._data = param1;
         if(!_loc2_)
         {
            §§goto(addr51);
         }
         addr51:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._dirty)
            {
               if(_loc1_)
               {
               }
               §§goto(addr124);
            }
            §§goto(addr118);
         }
         this._dirty = false;
         if(_loc1_ || _loc2_)
         {
            this.sorting_changeHandler();
            if(_loc1_)
            {
               this.sortingAllButton.amountLabelValue = this._data.getAmountByType(this.sortingAllButton.value.toString()).toString();
               if(_loc2_)
               {
               }
               §§goto(addr67);
            }
            §§goto(addr122);
         }
         this.sortingLegendaryButton.amountLabelValue = this._data.getAmountByType(this.sortingLegendaryButton.value.toString()).toString();
         if(!_loc2_)
         {
            addr67:
            this.sortingEpicButton.amountLabelValue = this._data.getAmountByType(this.sortingEpicButton.value.toString()).toString();
            if(_loc1_ || Boolean(this))
            {
               this.sortingCommonButton.amountLabelValue = this._data.getAmountByType(this.sortingCommonButton.value.toString()).toString();
               if(_loc1_)
               {
                  this.sortingRareButton.amountLabelValue = this._data.getAmountByType(this.sortingRareButton.value.toString()).toString();
                  if(!_loc2_)
                  {
                     addr118:
                     this.ManageEmptyItems();
                     if(!_loc2_)
                     {
                        addr122:
                        super.commitProperties();
                     }
                     §§goto(addr124);
                  }
               }
            }
            §§goto(addr124);
         }
         addr124:
      }
      
      private function sorting_changeHandler(param1:ItemClickEvent = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            dispatchEvent(new Event(ALL_DESELECTED,false));
            if(_loc2_ || _loc2_)
            {
               §§push(this.improvementItemList);
               §§push(this._data);
               if(!_loc3_)
               {
                  §§goto(addr72);
               }
               §§push(ImprovementInventoryViewVo.SORT_ALL);
               if(!_loc3_)
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr72);
            }
         }
         this.ManageEmptyItems();
         addr72:
         if(this.sortingButtons.selectedValue != null)
         {
            §§push(this.sortingButtons.selectedValue.toString());
         }
         §§pop().dataProvider = §§pop().getListAsArrayCollectionByType(§§pop());
         if(_loc3_)
         {
         }
      }
      
      private function minimizeToggle_changeHandler(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            if(!this.minimizeToggle.selected)
            {
               if(_loc4_ || _loc2_)
               {
                  addr199:
                  §§push(this.background);
                  if(_loc4_ || _loc2_)
                  {
                     §§push(0);
                     if(_loc4_ || Boolean(param1))
                     {
                        §§pop().top = §§pop();
                        if(!_loc3_)
                        {
                           if(this.hasEventListener(MouseEvent.ROLL_OUT))
                           {
                              if(!_loc3_)
                              {
                                 this.removeEventListener(MouseEvent.ROLL_OUT,this.mouseOutHandler);
                                 if(_loc3_)
                                 {
                                    addr202:
                                    this.addEventListener(MouseEvent.ROLL_OUT,this.mouseOutHandler);
                                    if(!_loc3_)
                                    {
                                       if(this.hasEventListener(MouseEvent.ROLL_OVER))
                                       {
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr289);
                                       }
                                    }
                                    this.removeEventListener(MouseEvent.ROLL_OVER,this.mouseOverHandler);
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 var _loc2_:*;
                                 this.sortingButtonGroup.includeInLayout = _loc2_ = false;
                                 this.sortingButtonGroup.visible = _loc2_;
                                 §§goto(addr253);
                              }
                              addr151:
                              §§push(this.improvementItemList);
                              if(_loc4_)
                              {
                                 §§push(this.improvementItemList);
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(true);
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop());
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          _loc2_ = §§pop();
                                          if(!_loc3_)
                                          {
                                             §§pop().includeInLayout = §§pop();
                                             if(!_loc3_)
                                             {
                                                §§push(_loc2_);
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      if(!_loc4_)
                                                      {
                                                         addr253:
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            addr285:
                                                            this.improvementItemList.includeInLayout = _loc2_ = false;
                                                            addr288:
                                                            this.improvementItemList.visible = _loc2_;
                                                         }
                                                      }
                                                      §§goto(addr289);
                                                   }
                                                }
                                             }
                                             §§goto(addr288);
                                          }
                                       }
                                    }
                                 }
                              }
                              §§goto(addr285);
                           }
                           this.height = 150;
                           if(!_loc3_)
                           {
                              §§push(this.flavourTextLabel);
                              if(!(_loc3_ && Boolean(param1)))
                              {
                                 §§push(this.flavourTextLabel);
                                 if(!_loc3_)
                                 {
                                    §§push(true);
                                    if(_loc4_ || Boolean(param1))
                                    {
                                       addr242:
                                       §§push(§§pop());
                                       if(_loc4_)
                                       {
                                          _loc2_ = §§pop();
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc4_ || Boolean(param1))
                                             {
                                                §§push(_loc2_);
                                                if(_loc4_ || Boolean(param1))
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      if(_loc4_)
                                                      {
                                                         this.sortingButtonGroup.includeInLayout = _loc2_ = true;
                                                         this.sortingButtonGroup.visible = _loc2_;
                                                         if(!(_loc3_ && _loc3_))
                                                         {
                                                            §§goto(addr151);
                                                         }
                                                      }
                                                      addr289:
                                                      return;
                                                   }
                                                }
                                                addr245:
                                                §§pop().visible = §§pop();
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§goto(addr253);
                                                }
                                             }
                                             addr244:
                                             §§goto(addr245);
                                          }
                                          addr243:
                                          §§goto(addr244);
                                          §§push(_loc2_);
                                       }
                                       §§pop().includeInLayout = §§pop();
                                       §§goto(addr243);
                                    }
                                    addr241:
                                    _loc2_ = §§pop();
                                    §§goto(addr242);
                                 }
                                 addr240:
                                 §§goto(addr241);
                                 §§push(§§pop());
                              }
                              else
                              {
                                 addr237:
                                 §§push(this.flavourTextLabel);
                              }
                              §§goto(addr240);
                              §§push(false);
                           }
                           §§goto(addr285);
                        }
                     }
                     addr235:
                     §§goto(addr237);
                     §§push(this.flavourTextLabel);
                  }
                  §§pop().top = §§pop();
                  if(!_loc3_)
                  {
                     §§goto(addr202);
                  }
                  §§goto(addr235);
               }
            }
            else
            {
               §§push(this.background);
            }
            §§goto(addr199);
            §§push(-110);
         }
         this.height = 40;
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr235);
         }
         §§goto(addr285);
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            if(this.minimizeToggle.selected)
            {
               if(_loc3_)
               {
               }
               addr95:
               this.improvementItemList.visible = this.improvementItemList.includeInLayout = true;
            }
            §§goto(addr106);
         }
         this.background.top = 0;
         if(_loc3_)
         {
            if(this.hasEventListener(MouseEvent.ROLL_OVER))
            {
               if(_loc3_)
               {
               }
               §§goto(addr106);
            }
            addr54:
            this.addEventListener(MouseEvent.ROLL_OUT,this.mouseOutHandler);
            if(!_loc4_)
            {
               §§goto(addr62);
            }
            §§goto(addr95);
         }
         this.removeEventListener(MouseEvent.ROLL_OVER,this.mouseOverHandler);
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr54);
         }
         addr62:
         this.flavourTextLabel.visible = this.flavourTextLabel.includeInLayout = true;
         if(!_loc4_)
         {
            this.sortingButtonGroup.visible = this.sortingButtonGroup.includeInLayout = true;
            if(_loc3_)
            {
            }
         }
         addr106:
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this.background.top = -110;
            if(!_loc4_)
            {
               this.height = 40;
               if(_loc3_)
               {
                  this.flavourTextLabel.visible = this.flavourTextLabel.includeInLayout = false;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  §§goto(addr114);
               }
            }
            §§goto(addr101);
         }
         this.sortingButtonGroup.visible = this.sortingButtonGroup.includeInLayout = false;
         if(!(_loc4_ && _loc3_))
         {
            var _loc2_:Boolean;
            this.improvementItemList.includeInLayout = _loc2_ = false;
            this.improvementItemList.visible = _loc2_;
            if(_loc3_ || _loc2_)
            {
               if(this.hasEventListener(MouseEvent.ROLL_OUT))
               {
                  if(!_loc4_)
                  {
                     addr101:
                     this.removeEventListener(MouseEvent.ROLL_OUT,this.mouseOutHandler);
                     if(_loc4_ && _loc3_)
                     {
                     }
                     §§goto(addr114);
                  }
               }
            }
            §§goto(addr114);
         }
         addr114:
         this.addEventListener(MouseEvent.ROLL_OVER,this.mouseOverHandler);
      }
      
      private function improvementItemList_resizeHandler(param1:ResizeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.ManageEmptyItems();
         }
      }
      
      private function ManageEmptyItems() : void
      {
         var _loc12_:Boolean = true;
         var _loc13_:Boolean = false;
         var _loc9_:* = 0;
         var _loc10_:ImprovementInventoryItemRendererVo = null;
         var _loc11_:* = 0;
         if(!(_loc13_ && _loc1_))
         {
            if(this.improvementItemList.dataProvider == null)
            {
               if(_loc12_ || _loc3_)
               {
                  return;
               }
            }
         }
         §§push(getEmptySlotsCount(this.improvementItemList.dataProvider));
         if(!(_loc13_ && _loc2_))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         §§push(ImprovementInventoryItemRenderer.itemWidth);
         if(!(_loc13_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Number = 82;
         §§push(this.improvementItemList.width - _loc3_);
         if(!(_loc13_ && Boolean(_loc3_)))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         var _loc5_:int = Math.floor(_loc4_ / _loc2_);
         var _loc6_:int = this.improvementItemList.dataProvider.length - _loc1_;
         §§push(_loc5_);
         if(!(_loc13_ && Boolean(this)))
         {
            addr118:
            §§push(_loc6_);
            if(_loc12_ || Boolean(this))
            {
               §§push(int(§§pop() - §§pop() % _loc5_));
            }
            var _loc7_:* = §§pop();
            if(_loc12_ || _loc1_)
            {
               addr132:
               if(§§pop() == _loc5_)
               {
                  if(_loc12_)
                  {
                     §§push(0);
                  }
               }
               §§push(Number(_loc4_ - _loc5_ * _loc2_) / Number(_loc5_));
               if(_loc12_ || _loc2_)
               {
                  §§push(§§pop());
               }
               var _loc8_:* = §§pop();
               if(!_loc13_)
               {
                  (this.improvementItemList.dataGroup.layout as HorizontalLayout).gap = _loc8_;
                  if(_loc13_)
                  {
                  }
                  addr184:
                  _loc9_ = 0;
                  addr185:
                  loop0:
                  while(true)
                  {
                     §§push(_loc9_);
                     if(_loc12_ || Boolean(_loc3_))
                     {
                        §§push(_loc7_);
                        if(!_loc13_)
                        {
                           §§push(_loc1_);
                           if(_loc12_ || Boolean(this))
                           {
                              §§push(§§pop() - §§pop());
                              if(!(_loc13_ && Boolean(_loc3_)))
                              {
                                 if(§§pop() < §§pop())
                                 {
                                    _loc10_ = new ImprovementInventoryItemRendererVo(true);
                                    if(!_loc13_)
                                    {
                                       this.improvementItemList.dataProvider.addItem(_loc10_);
                                       if(_loc12_ || _loc2_)
                                       {
                                          _loc9_++;
                                       }
                                    }
                                    continue;
                                 }
                                 if(!_loc13_)
                                 {
                                    break;
                                 }
                                 while(true)
                                 {
                                    _loc11_++;
                                    if(!_loc13_)
                                    {
                                       while(true)
                                       {
                                          §§push(_loc11_);
                                          if(_loc12_ || _loc2_)
                                          {
                                             while(true)
                                             {
                                                §§push(_loc1_);
                                                if(!_loc13_)
                                                {
                                                   while(true)
                                                   {
                                                      §§push(_loc7_);
                                                   }
                                                   addr332:
                                                }
                                             }
                                             addr329:
                                          }
                                          addr353:
                                          while(true)
                                          {
                                             §§push(§§pop() - 1);
                                             if(!(_loc13_ && _loc1_))
                                             {
                                                loop8:
                                                while(true)
                                                {
                                                   _loc9_ = §§pop();
                                                   if(_loc12_ || _loc1_)
                                                   {
                                                      while(true)
                                                      {
                                                         §§push(_loc9_);
                                                         continue loop8;
                                                      }
                                                      addr369:
                                                   }
                                                   break loop0;
                                                }
                                                addr361:
                                             }
                                             addr370:
                                             while(true)
                                             {
                                                §§push(0);
                                             }
                                          }
                                       }
                                       addr321:
                                    }
                                    break loop0;
                                 }
                                 addr318:
                              }
                              while(true)
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(_loc12_ || _loc1_)
                                    {
                                    }
                                    break loop0;
                                 }
                                 addr350:
                                 while(true)
                                 {
                                    §§push(_loc9_);
                                    if(!_loc13_)
                                    {
                                       §§goto(addr353);
                                    }
                                    §§goto(addr361);
                                 }
                              }
                              addr334:
                           }
                           while(true)
                           {
                              §§goto(addr334);
                           }
                        }
                        while(§§pop() >= §§pop())
                        {
                           §§push(this.improvementItemList);
                           if(_loc13_ && Boolean(_loc3_))
                           {
                           }
                           while(true)
                           {
                              §§pop().dataProvider.removeItemAt(_loc9_);
                              if(_loc12_)
                              {
                                 §§goto(addr318);
                              }
                              break loop0;
                           }
                        }
                        break;
                     }
                     addr265:
                     _loc11_ = §§pop();
                     if(_loc12_)
                     {
                        addr268:
                        §§push(this.improvementItemList);
                        if(_loc12_)
                        {
                           §§push(int(§§pop().dataProvider.length - 1));
                           if(!_loc13_)
                           {
                              _loc9_ = §§pop();
                              if(!(_loc13_ && _loc2_))
                              {
                                 §§goto(addr369);
                              }
                              while(true)
                              {
                                 §§goto(addr313);
                              }
                              addr311:
                           }
                           §§goto(addr329);
                        }
                     }
                     break;
                     while(true)
                     {
                        if((§§pop().dataProvider[_loc9_] as ImprovementInventoryItemRendererVo).isEmpty)
                        {
                           if(!(_loc13_ && Boolean(this)))
                           {
                              §§goto(addr311);
                           }
                           §§goto(addr321);
                        }
                        §§goto(addr350);
                     }
                  }
                  return;
                  addr183:
               }
               §§push(_loc7_);
               if(_loc12_)
               {
                  if(§§pop() > _loc1_)
                  {
                     if(_loc12_ || _loc1_)
                     {
                        §§goto(addr183);
                     }
                     §§goto(addr185);
                  }
                  else
                  {
                     §§push(_loc7_);
                     if(!_loc13_)
                     {
                        §§push(_loc1_);
                        if(_loc12_ || Boolean(_loc3_))
                        {
                           if(§§pop() < §§pop())
                           {
                              if(_loc12_ || Boolean(_loc3_))
                              {
                                 §§push(0);
                                 if(!(_loc13_ && Boolean(this)))
                                 {
                                    §§goto(addr265);
                                 }
                                 §§goto(addr353);
                              }
                              §§goto(addr268);
                           }
                           §§goto(addr185);
                        }
                        §§goto(addr332);
                     }
                  }
                  §§goto(addr370);
               }
               §§goto(addr184);
            }
            _loc7_ = §§pop();
            §§goto(addr132);
         }
         §§goto(addr118);
         §§push(§§pop());
      }
      
      private function _ImprovementInventoryView_RadioButtonGroup1_i() : RadioButtonGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadioButtonGroup = new RadioButtonGroup();
         if(_loc2_)
         {
            _loc1_.addEventListener("itemClick",this.__sortingButtons_itemClick);
            if(!_loc3_)
            {
               _loc1_.initialized(this,"sortingButtons");
               if(_loc3_ && Boolean(this))
               {
               }
            }
            this.sortingButtons = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         BindingManager.executeBindings(this,"sortingButtons",this.sortingButtons);
         addr62:
         return _loc1_;
      }
      
      public function __sortingButtons_itemClick(param1:ItemClickEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.sorting_changeHandler(param1);
         }
      }
      
      private function _ImprovementInventoryView_HScaleThreeComponent1_i() : HScaleThreeComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HScaleThreeComponent = new HScaleThreeComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 150;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.dynaLibName = "gui_ui_inventory";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.dynaBmpSourceNameLeft = "inventory_bg_left";
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.dynaBmpSourceNameMiddle = "inventory_bg_middle";
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  addr82:
                  _loc1_.id = "background";
                  if(_loc3_)
                  {
                     addr87:
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               this.background = _loc1_;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr125);
            }
            _loc1_.dynaBmpSourceNameRight = "inventory_bg_right";
            if(_loc3_ || _loc2_)
            {
               §§goto(addr82);
            }
            §§goto(addr87);
         }
         BindingManager.executeBindings(this,"background",this.background);
         addr125:
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._ImprovementInventoryView_Group2_c(),this._ImprovementInventoryView_LocaLabel2_i(),this._ImprovementInventoryView_HGroup3_c()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 30;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._ImprovementInventoryView_Rect1_c(),this._ImprovementInventoryView_HGroup1_c()];
                  if(_loc3_)
                  {
                  }
                  addr73:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!_loc2_)
         {
            _loc1_.left = 10;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 10;
               if(!_loc2_)
               {
                  _loc1_.top = 5;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr167);
               }
               addr70:
               _loc1_.topLeftRadiusX = 10;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.topLeftRadiusY = 30;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.topRightRadiusX = 10;
                     if(_loc3_ || Boolean(this))
                     {
                        addr107:
                        _loc1_.topRightRadiusY = 30;
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.percentHeight = 100;
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           addr149:
                           _loc1_.fill = this._ImprovementInventoryView_RadialGradient1_c();
                           if(!_loc2_)
                           {
                              addr155:
                              _loc1_.filters = [this._ImprovementInventoryView_DropShadowFilter1_c()];
                              if(_loc3_ || _loc3_)
                              {
                              }
                           }
                        }
                        §§goto(addr167);
                     }
                     _loc1_.minHeight = 24;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr167);
               }
               _loc1_.maxHeight = 24;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr149);
               }
               §§goto(addr155);
            }
            _loc1_.bottomLeftRadiusX = 10;
            if(_loc3_)
            {
               _loc1_.bottomLeftRadiusY = 30;
               if(_loc3_)
               {
               }
               §§goto(addr107);
            }
            §§goto(addr149);
         }
         _loc1_.bottomRightRadiusX = 10;
         if(_loc3_ || _loc3_)
         {
            _loc1_.bottomRightRadiusY = 30;
            if(_loc3_)
            {
               §§goto(addr70);
            }
            addr167:
            _loc1_.initialized(this,null);
            return _loc1_;
         }
         §§goto(addr149);
      }
      
      private function _ImprovementInventoryView_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(!_loc3_)
         {
            _loc1_.entries = [this._ImprovementInventoryView_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc2_)
         {
            _loc1_.color = 165328;
            if(_loc3_)
            {
               _loc1_.ratio = 0.5;
               if(_loc3_)
               {
               }
               §§goto(addr40);
            }
         }
         _loc1_.alpha = 0.45;
         addr40:
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(_loc3_ || _loc2_)
         {
            _loc1_.distance = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.blurX = 3;
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
            §§goto(addr64);
         }
         _loc1_.blurY = 3;
         if(_loc3_ || _loc2_)
         {
            addr64:
            _loc1_.color = 165328;
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         addr69:
         _loc1_.alpha = 0.45;
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.paddingLeft = 18;
               if(!_loc3_)
               {
                  _loc1_.paddingRight = 16;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr66:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               addr76:
               _loc1_.document = this;
            }
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ImprovementInventoryView_BriskImageDynaLib1_c(),this._ImprovementInventoryView_LocaLabel1_i(),this._ImprovementInventoryView_HGroup2_i(),this._ImprovementInventoryView_VGroup2_c()];
         if(_loc2_)
         {
            §§goto(addr66);
         }
         §§goto(addr76);
      }
      
      private function _ImprovementInventoryView_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 35;
            if(_loc3_)
            {
            }
            addr64:
            _loc1_.top = 4;
            if(_loc3_)
            {
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr79);
         }
         _loc1_.width = 38;
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "header_icon_improvements";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr69);
            }
            addr79:
            _loc1_.document = this;
            addr82:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _ImprovementInventoryView_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "StatusBarStylePadding";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr78);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.setStyle("paddingTop",11);
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr95);
            }
            _loc1_.id = "headerTextLabel";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr95);
            }
            addr78:
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               addr95:
               this.headerTextLabel = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr105:
                  BindingManager.executeBindings(this,"headerTextLabel",this.headerTextLabel);
               }
            }
            return _loc1_;
         }
         §§goto(addr105);
      }
      
      private function _ImprovementInventoryView_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.gap = -4;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.mxmlContent = [this._ImprovementInventoryView_InventoryRadioButton1_i(),this._ImprovementInventoryView_InventoryRadioButton2_i(),this._ImprovementInventoryView_InventoryRadioButton3_i(),this._ImprovementInventoryView_InventoryRadioButton4_i(),this._ImprovementInventoryView_InventoryRadioButton5_i()];
         if(!_loc2_)
         {
            _loc1_.id = "sortingButtonGroup";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            this.sortingButtonGroup = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"sortingButtonGroup",this.sortingButtonGroup);
            }
         }
         addr100:
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_InventoryRadioButton1_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "improvementall";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.groupName = "sortingButtons";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr64:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr79);
               }
            }
            this.sortingAllButton = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.id = "sortingAllButton";
         if(!_loc2_)
         {
            §§goto(addr64);
         }
         addr79:
         BindingManager.executeBindings(this,"sortingAllButton",this.sortingAllButton);
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_InventoryRadioButton2_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "improvementlegendary";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.groupName = "sortingButtons";
               if(_loc2_)
               {
                  _loc1_.id = "sortingLegendaryButton";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr63:
                  _loc1_.document = this;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr73:
                     this.sortingLegendaryButton = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr84);
            }
            BindingManager.executeBindings(this,"sortingLegendaryButton",this.sortingLegendaryButton);
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _ImprovementInventoryView_InventoryRadioButton3_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(_loc2_)
         {
            _loc1_.styleName = "improvementepic";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.groupName = "sortingButtons";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr78);
            }
         }
         _loc1_.id = "sortingEpicButton";
         if(!_loc3_)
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
               §§goto(addr78);
            }
         }
         this.sortingEpicButton = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"sortingEpicButton",this.sortingEpicButton);
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_InventoryRadioButton4_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(_loc2_)
         {
            _loc1_.styleName = "improvementrare";
            if(!_loc3_)
            {
               _loc1_.groupName = "sortingButtons";
               if(!_loc3_)
               {
                  _loc1_.id = "sortingRareButton";
                  if(!(_loc3_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr79);
               }
               §§goto(addr73);
            }
         }
         this.sortingRareButton = _loc1_;
         if(_loc2_)
         {
            addr73:
            BindingManager.executeBindings(this,"sortingRareButton",this.sortingRareButton);
            §§goto(addr79);
         }
         addr79:
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_InventoryRadioButton5_i() : InventoryRadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InventoryRadioButton = new InventoryRadioButton();
         if(_loc3_)
         {
            _loc1_.styleName = "improvementcommon";
            if(!_loc2_)
            {
               _loc1_.groupName = "sortingButtons";
               if(_loc3_)
               {
               }
               addr59:
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr69);
         }
         _loc1_.id = "sortingCommonButton";
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr69:
         this.sortingCommonButton = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"sortingCommonButton",this.sortingCommonButton);
         }
         addr80:
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.paddingTop = 10;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._ImprovementInventoryView_ToggleButton1_i()];
               if(_loc3_ || Boolean(this))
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
      
      private function _ImprovementInventoryView_ToggleButton1_i() : ToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc2_ || _loc3_)
         {
            _loc1_.styleName = "inventoryMinimize";
            if(!_loc3_)
            {
               _loc1_.addEventListener("change",this.__minimizeToggle_change);
               if(!_loc3_)
               {
                  _loc1_.id = "minimizeToggle";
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
               addr65:
               this.minimizeToggle = _loc1_;
               if(!_loc3_)
               {
                  addr70:
                  BindingManager.executeBindings(this,"minimizeToggle",this.minimizeToggle);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr65);
         }
         §§goto(addr70);
      }
      
      public function __minimizeToggle_change(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.minimizeToggle_changeHandler(param1);
         }
      }
      
      private function _ImprovementInventoryView_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "improvementInventoryFlavour";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.setStyle("paddingLeft",58);
                  if(_loc2_)
                  {
                     _loc1_.setStyle("paddingTop",2);
                     if(_loc3_)
                     {
                     }
                     addr80:
                     _loc1_.document = this;
                     if(!_loc3_)
                     {
                        addr85:
                        this.flavourTextLabel = _loc1_;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr96);
                     }
                  }
               }
               BindingManager.executeBindings(this,"flavourTextLabel",this.flavourTextLabel);
               §§goto(addr96);
            }
         }
         _loc1_.id = "flavourTextLabel";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr80);
               }
               addr96:
               return _loc1_;
            }
         }
         §§goto(addr85);
      }
      
      private function _ImprovementInventoryView_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.paddingLeft = 9;
               if(_loc2_)
               {
                  _loc1_.paddingRight = 9;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.paddingTop = -5;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._ImprovementInventoryView_Group3_c()];
                        if(_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
               }
               addr68:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            addr76:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._ImprovementInventoryView_StandardInventoryList1_i(),this._ImprovementInventoryView_UiInfolayerAlignmentLine1_i()];
         if(_loc2_)
         {
         }
         §§goto(addr68);
      }
      
      private function _ImprovementInventoryView_StandardInventoryList1_i() : StandardInventoryList
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StandardInventoryList = new StandardInventoryList();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.itemRenderer = this._ImprovementInventoryView_ClassFactory1_c();
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.setStyle("skinClass",ImprovementInventorySkinClass);
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.addEventListener("resize",this.__improvementItemList_resize);
                        if(_loc2_)
                        {
                        }
                     }
                     _loc1_.id = "improvementItemList";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr102:
                  this.improvementItemList = _loc1_;
                  if(!_loc3_)
                  {
                     addr107:
                     BindingManager.executeBindings(this,"improvementItemList",this.improvementItemList);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr107);
               }
               §§goto(addr102);
            }
         }
         return _loc1_;
      }
      
      private function _ImprovementInventoryView_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = ImprovementInventoryItemRenderer;
         }
         return _loc1_;
      }
      
      public function __improvementItemList_resize(param1:ResizeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.improvementItemList_resizeHandler(param1);
         }
      }
      
      private function _ImprovementInventoryView_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_)
         {
            _loc1_.left = 90;
            if(_loc3_)
            {
               _loc1_.top = 90;
               if(_loc3_)
               {
               }
            }
            _loc1_.right = 90;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.lineId = 0;
               if(_loc3_)
               {
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_)
               {
                  §§goto(addr84);
               }
            }
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr79);
                  }
               }
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         addr84:
         this.uiInfolayerAlignmentLine = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      public function ___ImprovementInventoryView_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      private function _ImprovementInventoryView_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               addr120:
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc3_ || _loc1_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Object
                        {
                           return ImprovementInventoryViewVo.SORT_ALL;
                        },null,"sortingButtons.selectedValue");
                        if(!_loc2_)
                        {
                           addr181:
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              addr128:
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_ || _loc1_)
                              {
                                 §§push(1);
                                 if(_loc3_)
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():Object
                                    {
                                       return ImprovementInventoryViewVo.SORT_ALL;
                                    },null,"sortingAllButton.value");
                                    if(_loc3_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc2_ && _loc3_)
                                       {
                                       }
                                    }
                                    addr208:
                                    §§push(§§newactivation());
                                    if(!_loc2_)
                                    {
                                       addr211:
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr224);
                                    }
                                    addr224:
                                    return §§pop();
                                    §§push(§§pop().§§slot[1]);
                                 }
                              }
                              §§push(3);
                              if(!_loc2_)
                              {
                                 addr131:
                                 §§pop()[§§pop()] = new Binding(this,function():Object
                                 {
                                    return ImprovementInventoryViewVo.SORT_EPIC;
                                 },null,"sortingEpicButton.value");
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                              }
                              §§pop()[§§pop()] = new Binding(this,function():Object
                              {
                                 return ImprovementInventoryViewVo.SORT_COMMON;
                              },null,"sortingCommonButton.value");
                              addr192:
                              if(_loc2_)
                              {
                              }
                              §§goto(addr208);
                              §§push(§§newactivation());
                           }
                           §§push(§§pop().§§slot[1]);
                           if(!_loc2_)
                           {
                              addr184:
                              §§push(5);
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr192);
                              }
                           }
                           §§goto(addr224);
                        }
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(4);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Object
                                 {
                                    return ImprovementInventoryViewVo.SORT_RARE;
                                 },null,"sortingRareButton.value");
                                 if(_loc2_ && Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr192);
                           }
                        }
                        §§goto(addr181);
                     }
                     addr215:
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                     },null,"uiInfolayerAlignmentLine.alignment");
                     §§goto(addr192);
                  }
                  §§goto(addr215);
                  §§push(6);
               }
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr128);
               }
               §§goto(addr184);
            }
            §§push(§§newactivation());
            if(!_loc2_)
            {
               §§goto(addr181);
            }
            §§goto(addr211);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§push(2);
            if(_loc3_ || _loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,function():Object
               {
                  return ImprovementInventoryViewVo.SORT_LEGENDARY;
               },null,"sortingLegendaryButton.value");
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc1_)
                  {
                     §§goto(addr120);
                  }
                  §§goto(addr181);
               }
               §§goto(addr208);
            }
            §§goto(addr131);
         }
         §§goto(addr184);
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1332194002background = param1;
         if(!_loc3_)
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
      public function get flavourTextLabel() : LocaLabel
      {
         return this._1310457130flavourTextLabel;
      }
      
      public function set flavourTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1310457130flavourTextLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1310457130flavourTextLabel = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourTextLabel",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get headerTextLabel() : LocaLabel
      {
         return this._1105049158headerTextLabel;
      }
      
      public function set headerTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1105049158headerTextLabel;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1105049158headerTextLabel = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerTextLabel",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementItemList() : StandardInventoryList
      {
         return this._1808398663improvementItemList;
      }
      
      public function set improvementItemList(param1:StandardInventoryList) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1808398663improvementItemList;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1808398663improvementItemList = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementItemList",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get minimizeToggle() : ToggleButton
      {
         return this._678297490minimizeToggle;
      }
      
      public function set minimizeToggle(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._678297490minimizeToggle;
         if(_loc4_)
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
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"minimizeToggle",_loc2_,param1));
                  }
               }
            }
            §§goto(addr51);
         }
         this._678297490minimizeToggle = param1;
         if(!_loc3_)
         {
            §§goto(addr37);
         }
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingAllButton() : InventoryRadioButton
      {
         return this._1623077105sortingAllButton;
      }
      
      public function set sortingAllButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1623077105sortingAllButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1623077105sortingAllButton = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingAllButton",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingButtonGroup() : HGroup
      {
         return this._1551432119sortingButtonGroup;
      }
      
      public function set sortingButtonGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1551432119sortingButtonGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1551432119sortingButtonGroup = param1;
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingButtonGroup",_loc2_,param1));
         addr62:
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
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingButtons",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._353794723sortingButtons = param1;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingCommonButton() : InventoryRadioButton
      {
         return this._1821219679sortingCommonButton;
      }
      
      public function set sortingCommonButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1821219679sortingCommonButton;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1821219679sortingCommonButton = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingCommonButton",_loc2_,param1));
               }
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
      public function get sortingEpicButton() : InventoryRadioButton
      {
         return this._1371491525sortingEpicButton;
      }
      
      public function set sortingEpicButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1371491525sortingEpicButton;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1371491525sortingEpicButton = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingEpicButton",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get sortingLegendaryButton() : InventoryRadioButton
      {
         return this._1591903273sortingLegendaryButton;
      }
      
      public function set sortingLegendaryButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1591903273sortingLegendaryButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1591903273sortingLegendaryButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingLegendaryButton",_loc2_,param1));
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
      public function get sortingRareButton() : InventoryRadioButton
      {
         return this._1991244568sortingRareButton;
      }
      
      public function set sortingRareButton(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1991244568sortingRareButton;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1991244568sortingRareButton = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sortingRareButton",_loc2_,param1));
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
         }
         addr78:
      }
   }
}

