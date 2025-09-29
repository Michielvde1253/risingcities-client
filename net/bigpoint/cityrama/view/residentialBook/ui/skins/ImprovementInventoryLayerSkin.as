package net.bigpoint.cityrama.view.residentialBook.ui.skins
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
   import net.bigpoint.cityrama.view.miniLayer.components.skins.ItemviewHbarSkin;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class ImprovementInventoryLayerSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _1684366319hscrollerBar:CustomHScrollBar;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function ImprovementInventoryLayerSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                     if(!(_loc4_ && _loc1_))
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                           }
                           addr130:
                           §§pop().§§slot[2] = [];
                           if(!_loc4_)
                           {
                              addr135:
                              §§push(§§newactivation());
                              if(!(_loc4_ && _loc3_))
                              {
                                 addr143:
                                 §§pop().§§slot[3] = this;
                                 if(_loc3_ || _loc2_)
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(_loc3_ || Boolean(this))
                                       {
                                       }
                                    }
                                    addr205:
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return ImprovementInventoryLayerSkin[param1];
                                    },bindings,watchers);
                                    if(!(_loc4_ && _loc1_))
                                    {
                                       addr221:
                                       mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                       if(_loc3_)
                                       {
                                       }
                                       addr269:
                                       states = [new State({
                                          "name":"normal",
                                          "overrides":[]
                                       }),new State({
                                          "name":"disabled",
                                          "overrides":[]
                                       })];
                                       if(_loc4_)
                                       {
                                       }
                                       addr292:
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
                                                      if(!_loc3_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!_loc3_)
                                                      {
                                                         continue loop1;
                                                      }
                                                      §§push(§§pop().§§slot[4]);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§push(uint(§§pop() + 1));
                                                         if(_loc4_)
                                                         {
                                                            continue loop2;
                                                         }
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!(_loc3_ || _loc2_))
                                                      {
                                                         continue;
                                                      }
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(_loc3_ || _loc1_)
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
                              }
                           }
                           addr288:
                           §§push(§§newactivation());
                        }
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(_loc3_)
                        {
                           addr255:
                           this.mxmlContent = [this._ImprovementInventoryLayerSkin_DataGroup1_i(),this._ImprovementInventoryLayerSkin_CustomHScrollBar1_i()];
                           if(_loc3_)
                           {
                              addr264:
                              this.currentState = "normal";
                              if(_loc4_)
                              {
                              }
                              §§goto(addr288);
                           }
                           §§goto(addr292);
                        }
                        §§goto(addr269);
                     }
                  }
                  addr289:
                  §§pop().§§slot[4] = 0;
                  §§goto(addr269);
               }
               addr163:
               §§push(§§newactivation());
               if(!(_loc4_ && _loc2_))
               {
                  addr178:
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_residentialBook_ui_skins_ImprovementInventoryLayerSkinWatcherSetupUtil");
                  if(!(_loc4_ && _loc1_))
                  {
                     addr190:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                     }
                     §§goto(addr289);
                  }
                  §§goto(addr221);
               }
               §§pop().§§slot[5]["init"](null);
               if(!_loc4_)
               {
                  §§goto(addr205);
               }
               §§goto(addr255);
            }
            addr56:
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc4_ && _loc2_))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc4_ && _loc2_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && _loc3_))
                        {
                           super();
                           if(_loc3_ || _loc3_)
                           {
                              mx_internal::_document = this;
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§pop().§§slot[1] = this._ImprovementInventoryLayerSkin_bindingsSetup();
                                    if(_loc3_)
                                    {
                                    }
                                 }
                                 §§goto(addr143);
                              }
                              §§push(§§newactivation());
                              if(!_loc4_)
                              {
                                 §§goto(addr130);
                              }
                              §§goto(addr178);
                           }
                           §§goto(addr190);
                        }
                        §§goto(addr135);
                     }
                     §§goto(addr163);
                  }
                  §§goto(addr264);
               }
               §§goto(addr205);
            }
            §§goto(addr255);
         }
         §§goto(addr56);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            ImprovementInventoryLayerSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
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
            if(!(_loc3_ && _loc3_))
            {
               §§pop().scrollpositionChanged();
               if(_loc2_ || _loc2_)
               {
                  §§push(this.hscrollerBar);
                  if(!_loc3_)
                  {
                     if(!§§pop().decrementButton.toolTip)
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                     addr82:
                     §§push(this.hscrollerBar);
                     if(!_loc3_)
                     {
                        §§goto(addr86);
                     }
                  }
               }
               §§push(this.hscrollerBar);
               if(_loc2_)
               {
                  §§pop().decrementButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.leftArrow"));
                  if(_loc2_ || Boolean(param1))
                  {
                     §§goto(addr82);
                  }
               }
               §§goto(addr86);
            }
            §§goto(addr93);
         }
         addr93:
         §§pop().incrementButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.rightArrow"));
         addr86:
         if(!§§pop().incrementButton.toolTip)
         {
            if(_loc3_)
            {
            }
         }
         this.hscrollerBar;
      }
      
      private function _ImprovementInventoryLayerSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.left = 41;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.right = 41;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr82);
               }
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(!_loc3_)
                  {
                     _loc1_.layout = this._ImprovementInventoryLayerSkin_HorizontalLayout1_c();
                     if(_loc3_ && _loc2_)
                     {
                     }
                     §§goto(addr121);
                  }
                  §§goto(addr82);
               }
               §§goto(addr94);
            }
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr82:
            _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
            if(!_loc3_)
            {
               _loc1_.id = "dataGroup";
               if(!_loc3_)
               {
                  addr94:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr127);
            }
            this.dataGroup = _loc1_;
            if(!(_loc3_ && _loc2_))
            {
               addr121:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            §§goto(addr127);
         }
         addr127:
         return _loc1_;
      }
      
      private function _ImprovementInventoryLayerSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.useVirtualLayout = true;
            if(_loc2_)
            {
               _loc1_.requestedColumnCount = 8;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.requestedMaxColumnCount = 8;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr81);
               }
               addr78:
               _loc1_.columnWidth = 82;
               §§goto(addr81);
            }
         }
         _loc1_.gap = -3;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.clipAndEnableScrolling = false;
            if(_loc2_ || _loc3_)
            {
            }
            addr81:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleUpdateComplete(param1);
         }
      }
      
      private function _ImprovementInventoryLayerSkin_CustomHScrollBar1_i() : CustomHScrollBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CustomHScrollBar = new CustomHScrollBar();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.top = 0;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr66:
                  _loc1_.setStyle("skinClass",ItemviewHbarSkin);
                  if(_loc2_)
                  {
                     _loc1_.id = "hscrollerBar";
                     if(!(_loc3_ && _loc3_))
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
                  if(_loc2_)
                  {
                  }
                  BindingManager.executeBindings(this,"hscrollerBar",this.hscrollerBar);
               }
               §§goto(addr110);
            }
            _loc1_.showScroller = true;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr66);
         }
         this.hscrollerBar = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr66);
         }
         addr110:
         return _loc1_;
      }
      
      private function _ImprovementInventoryLayerSkin_bindingsSetup() : Array
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Array = [];
         if(!(_loc3_ && _loc3_))
         {
            _loc1_[0] = new Binding(this,null,null,"hscrollerBar.viewport","dataGroup");
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._385593099dataGroup = param1;
                  if(!(_loc4_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hscrollerBar() : CustomHScrollBar
      {
         return this._1684366319hscrollerBar;
      }
      
      public function set hscrollerBar(param1:CustomHScrollBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684366319hscrollerBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1684366319hscrollerBar = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hscrollerBar",_loc2_,param1));
         addr68:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

