package net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.skins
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
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.CustomHScrollBar;
   import net.bigpoint.cityrama.view.common.components.NonScrollingDataGroup;
   import net.bigpoint.cityrama.view.miniLayer.components.skins.ItemviewHbarSkin;
   import spark.components.List;
   import spark.layouts.TileLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class ImprovementStoreRewardSkinClass extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:NonScrollingDataGroup;
      
      private var _1684366319hscrollerBar:CustomHScrollBar;
      
      private var _1167261832tileLayout:TileLayout;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function ImprovementStoreRewardSkinClass()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(_loc4_ || _loc2_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     §§push(null);
                     if(_loc3_)
                     {
                     }
                     addr62:
                     §§pop().§§slot[5] = §§pop();
                     if(!(_loc3_ && _loc1_))
                     {
                        this.mx_internal::_bindings = [];
                        if(!(_loc3_ && _loc2_))
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc4_ || _loc2_)
                           {
                           }
                           addr169:
                           §§push(§§newactivation());
                           if(_loc4_ || Boolean(this))
                           {
                           }
                           addr310:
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
                                    while(§§pop() < §§pop().§§slot[1].length)
                                    {
                                       Binding(bindings[i]).execute();
                                       if(_loc3_ && _loc1_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(_loc4_ || _loc1_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(!_loc3_)
                                             {
                                                §§push(§§newactivation());
                                                if(!(_loc3_ && _loc1_))
                                                {
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(_loc3_)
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
                        }
                        addr133:
                        §§push(§§newactivation());
                        if(_loc4_ || _loc1_)
                        {
                           §§pop().§§slot[2] = [];
                           if(!_loc3_)
                           {
                              §§push(§§newactivation());
                              if(_loc4_ || _loc1_)
                              {
                                 §§pop().§§slot[3] = this;
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(!_loc3_)
                                       {
                                          §§goto(addr169);
                                       }
                                    }
                                    addr211:
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return ImprovementStoreRewardSkinClass[param1];
                                    },bindings,watchers);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    addr266:
                                    this.mxmlContent = [this._ImprovementStoreRewardSkinClass_NonScrollingDataGroup1_i(),this._ImprovementStoreRewardSkinClass_CustomHScrollBar1_i()];
                                    if(!_loc3_)
                                    {
                                       addr275:
                                       this.currentState = "normal";
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                    }
                                    states = [new State({
                                       "name":"normal",
                                       "overrides":[]
                                    }),new State({
                                       "name":"disabled",
                                       "overrides":[]
                                    })];
                                    if(_loc4_ || _loc1_)
                                    {
                                       addr309:
                                       §§push(§§newactivation());
                                    }
                                 }
                                 §§goto(addr169);
                              }
                              addr194:
                              §§pop().§§slot[5]["init"](null);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§goto(addr211);
                              }
                              §§goto(addr266);
                           }
                           addr244:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_ || _loc2_)
                           {
                              §§goto(addr211);
                           }
                           §§goto(addr309);
                        }
                        §§goto(addr310);
                     }
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc3_)
                     {
                        addr96:
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                           super();
                           if(_loc4_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_)
                              {
                              }
                           }
                           addr191:
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              §§goto(addr194);
                           }
                           §§goto(addr169);
                        }
                        §§goto(addr275);
                     }
                     §§goto(addr211);
                  }
                  addr122:
                  §§pop().§§slot[1] = this._ImprovementStoreRewardSkinClass_bindingsSetup();
                  if(_loc4_ || _loc1_)
                  {
                     §§goto(addr133);
                  }
                  §§goto(addr191);
               }
               §§push(§§newactivation());
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr122);
               }
               §§goto(addr194);
            }
            §§pop().§§slot[3] = §§pop();
            if(!(_loc3_ && _loc2_))
            {
               §§push(§§newactivation());
               if(_loc4_ || _loc2_)
               {
                  §§goto(addr62);
                  §§push(null);
               }
            }
            §§goto(addr96);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_homeImprovement_improvementStore_ui_components_skins_ImprovementStoreRewardSkinClassWatcherSetupUtil");
         if(_loc4_)
         {
            §§goto(addr191);
         }
         §§goto(addr244);
      }
      
      public static function calculateRequestColumnCount(param1:int) : int
      {
         var _loc2_:int = Math.floor(param1 / 6);
         return _loc2_ * 3 + Math.min(param1 - _loc2_ * 6,3);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            ImprovementStoreRewardSkinClass._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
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
      
      private function handleUpdateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this.hscrollerBar);
            if(_loc2_)
            {
               §§pop().scrollpositionChanged();
               if(_loc2_ || Boolean(this))
               {
                  §§push(this.hscrollerBar);
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§pop().decrementButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.leftArrow"));
                  addr45:
                  if(!_loc3_)
                  {
                     addr65:
                     §§push(this.hscrollerBar);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        addr74:
                        if(!§§pop().incrementButton.toolTip)
                        {
                           if(_loc3_ && _loc2_)
                           {
                           }
                        }
                        addr111:
                        this.setRequestedColumn();
                     }
                     §§pop().incrementButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.rightArrow"));
                     if(_loc2_ || _loc3_)
                     {
                        §§goto(addr111);
                     }
                  }
               }
               return;
            }
            if(!§§pop().decrementButton.toolTip)
            {
               if(_loc2_)
               {
                  §§push(this.hscrollerBar);
                  if(!_loc3_)
                  {
                     §§goto(addr45);
                  }
                  §§goto(addr74);
               }
            }
         }
         §§goto(addr65);
         §§push(this.hscrollerBar);
      }
      
      private function setRequestedColumn() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:int = int(this.dataGroup.numElements);
         if(_loc2_ || Boolean(this))
         {
            this.tileLayout.requestedColumnCount = calculateRequestColumnCount(_loc1_);
         }
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            §§push(this.hscrollerBar);
            if(_loc4_ || Boolean(this))
            {
               §§push(§§pop());
               if(_loc4_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(!(_loc5_ && Boolean(param1)))
                  {
                     if(§§pop())
                     {
                        if(_loc4_)
                        {
                           §§pop();
                           if(_loc4_)
                           {
                              §§push(this.hscrollerBar);
                              if(!_loc5_)
                              {
                                 §§push(§§pop().incrementButton);
                                 if(_loc5_)
                                 {
                                 }
                              }
                           }
                           addr118:
                           super.setCurrentState(param1,param2);
                        }
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                     }
                  }
                  addr86:
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        addr89:
                        §§push(this.hscrollerBar);
                     }
                  }
                  §§goto(addr118);
               }
               §§pop();
               if(_loc4_ || Boolean(param1))
               {
                  §§push(this.hscrollerBar);
                  if(!(_loc5_ && param2))
                  {
                     §§goto(addr86);
                     §§push(Boolean(§§pop().decrementButton));
                  }
               }
               §§goto(addr89);
            }
            var _loc3_:*;
            this.hscrollerBar.decrementButton.enabled = _loc3_ = param1 == "normal";
            §§pop().incrementButton.enabled = _loc3_;
            if(_loc4_ || _loc3_)
            {
               §§goto(addr118);
            }
         }
      }
      
      private function _ImprovementStoreRewardSkinClass_NonScrollingDataGroup1_i() : NonScrollingDataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:NonScrollingDataGroup = new NonScrollingDataGroup();
         if(_loc3_)
         {
            _loc1_.left = 41;
            if(_loc3_)
            {
               _loc1_.right = 41;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
                  addr97:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr113);
               }
               §§goto(addr107);
            }
            §§goto(addr102);
         }
         _loc1_.focusEnabled = false;
         if(!_loc2_)
         {
            _loc1_.layout = this._ImprovementStoreRewardSkinClass_TileLayout1_i();
            if(!_loc2_)
            {
               _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "dataGroup";
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr102);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr97);
               }
               §§goto(addr107);
            }
            addr102:
            this.dataGroup = _loc1_;
            if(_loc3_)
            {
               addr107:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
               §§goto(addr113);
            }
            addr113:
            return _loc1_;
         }
         §§goto(addr97);
      }
      
      private function _ImprovementStoreRewardSkinClass_TileLayout1_i() : TileLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TileLayout = new TileLayout();
         if(!_loc2_)
         {
            _loc1_.orientation = "rows";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.requestedRowCount = 2;
               if(_loc3_)
               {
                  _loc1_.requestedColumnCount = 3;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr67:
                  _loc1_.clipAndEnableScrolling = true;
                  if(_loc3_)
                  {
                     _loc1_.useVirtualLayout = true;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr105);
               }
            }
            this.tileLayout = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               BindingManager.executeBindings(this,"tileLayout",this.tileLayout);
            }
            addr105:
            return _loc1_;
         }
         _loc1_.horizontalGap = 3;
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalGap = 4;
            if(_loc3_)
            {
               §§goto(addr67);
            }
         }
         §§goto(addr67);
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.handleUpdateComplete(param1);
         }
      }
      
      private function _ImprovementStoreRewardSkinClass_CustomHScrollBar1_i() : CustomHScrollBar
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CustomHScrollBar = new CustomHScrollBar();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.setStyle("skinClass",ItemviewHbarSkin);
                  if(_loc3_)
                  {
                     _loc1_.id = "hscrollerBar";
                     if(_loc2_)
                     {
                     }
                     addr80:
                     BindingManager.executeBindings(this,"hscrollerBar",this.hscrollerBar);
                  }
               }
               §§goto(addr86);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr80);
               }
            }
         }
         this.hscrollerBar = _loc1_;
         if(_loc3_)
         {
            §§goto(addr80);
         }
         addr86:
         return _loc1_;
      }
      
      private function _ImprovementStoreRewardSkinClass_bindingsSetup() : Array
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Array = [];
         if(!_loc3_)
         {
            _loc1_[0] = new Binding(this,null,null,"hscrollerBar.viewport","dataGroup");
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : NonScrollingDataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:NonScrollingDataGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr73);
         }
         this._385593099dataGroup = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hscrollerBar() : CustomHScrollBar
      {
         return this._1684366319hscrollerBar;
      }
      
      public function set hscrollerBar(param1:CustomHScrollBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684366319hscrollerBar;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hscrollerBar",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._1684366319hscrollerBar = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get tileLayout() : TileLayout
      {
         return this._1167261832tileLayout;
      }
      
      public function set tileLayout(param1:TileLayout) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1167261832tileLayout;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1167261832tileLayout = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tileLayout",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._213507019hostComponent = param1;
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

