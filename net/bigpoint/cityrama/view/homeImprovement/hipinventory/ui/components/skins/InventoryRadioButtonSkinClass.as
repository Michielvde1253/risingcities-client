package net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.skins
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components.InventoryRadioButton;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class InventoryRadioButtonSkinClass extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _929834834_InventoryRadioButtonSkinClass_BriskImageDynaLib1:BriskImageDynaLib;
      
      public var _InventoryRadioButtonSkinClass_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _929834836_InventoryRadioButtonSkinClass_BriskImageDynaLib3:BriskImageDynaLib;
      
      private var _385748430_InventoryRadioButtonSkinClass_SetProperty1:SetProperty;
      
      private var _385748431_InventoryRadioButtonSkinClass_SetProperty2:SetProperty;
      
      private var _385748432_InventoryRadioButtonSkinClass_SetProperty3:SetProperty;
      
      private var _385748433_InventoryRadioButtonSkinClass_SetProperty4:SetProperty;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:InventoryRadioButton;
      
      public function InventoryRadioButtonSkinClass()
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
            if(!(_loc3_ && _loc3_))
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || _loc3_)
                  {
                     §§push(null);
                     if(_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(!_loc3_)
                        {
                           addr147:
                           §§push(§§newactivation());
                           if(_loc4_ || _loc3_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_homeImprovement_hipinventory_ui_components_skins_InventoryRadioButtonSkinClassWatcherSetupUtil");
                           if(_loc3_)
                           {
                           }
                           addr466:
                           BindingManager.executeBindings(this,"_InventoryRadioButtonSkinClass_SetProperty2",this._InventoryRadioButtonSkinClass_SetProperty2);
                           if(!(_loc3_ && _loc1_))
                           {
                              addr479:
                              BindingManager.executeBindings(this,"_InventoryRadioButtonSkinClass_SetProperty3",this._InventoryRadioButtonSkinClass_SetProperty3);
                              if(_loc4_ || _loc2_)
                              {
                                 addr493:
                                 i = 0;
                              }
                           }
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
                                          if(!_loc4_)
                                          {
                                             continue loop0;
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc4_)
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
                                          if(_loc3_ && _loc2_)
                                          {
                                             break;
                                          }
                                          §§push(uint(§§pop() + 1));
                                          if(_loc3_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(!(_loc4_ || _loc3_))
                                          {
                                             continue;
                                          }
                                          §§pop().§§slot[4] = §§pop();
                                          if(!_loc3_)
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
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                        }
                        §§goto(addr493);
                     }
                  }
                  addr112:
                  §§pop().§§slot[1] = this._InventoryRadioButtonSkinClass_bindingsSetup();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§pop().§§slot[3] = this;
                              if(_loc4_)
                              {
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(_loc4_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 addr169:
                                 _watcherSetupUtil.setup(this,function(param1:String):*
                                 {
                                    return target[param1];
                                 },function(param1:String):*
                                 {
                                    return InventoryRadioButtonSkinClass[param1];
                                 },bindings,watchers);
                                 if(_loc4_ || _loc2_)
                                 {
                                    mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                    if(_loc4_ || _loc3_)
                                    {
                                    }
                                    addr229:
                                    this.mxmlContent = [this._InventoryRadioButtonSkinClass_Group1_c()];
                                    if(!_loc3_)
                                    {
                                       addr236:
                                       this.currentState = "normal";
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    §§goto(addr466);
                                 }
                                 addr453:
                                 BindingManager.executeBindings(this,"_InventoryRadioButtonSkinClass_SetProperty1",this._InventoryRadioButtonSkinClass_SetProperty1);
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    §§goto(addr466);
                                 }
                                 §§goto(addr493);
                              }
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr229);
                              }
                           }
                        }
                        §§goto(addr479);
                     }
                     §§goto(addr147);
                  }
               }
               var _loc2_:*;
               this._InventoryRadioButtonSkinClass_SetProperty3 = _loc2_ = SetProperty(new SetProperty().initializeFromObject({
                  "isBaseValueDataBound":true,
                  "target":"_InventoryRadioButtonSkinClass_BriskImageDynaLib1",
                  "name":"dynaBmpSourceName",
                  "value":undefined
               }));
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"up",
                  "overrides":[]
               }),new State({
                  "name":"over",
                  "overrides":[this._InventoryRadioButtonSkinClass_SetProperty4 = SetProperty(new SetProperty().initializeFromObject({
                     "isBaseValueDataBound":true,
                     "target":"_InventoryRadioButtonSkinClass_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":undefined
                  }))]
               }),new State({
                  "name":"down",
                  "overrides":[]
               }),new State({
                  "name":"upAndSelected",
                  "stateGroups":["selected"],
                  "overrides":[this._InventoryRadioButtonSkinClass_SetProperty1 = SetProperty(new SetProperty().initializeFromObject({
                     "isBaseValueDataBound":true,
                     "target":"_InventoryRadioButtonSkinClass_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":undefined
                  })),new SetProperty().initializeFromObject({
                     "target":"_InventoryRadioButtonSkinClass_BriskImageDynaLib3",
                     "name":"visible",
                     "value":true
                  })]
               }),new State({
                  "name":"overAndSelected",
                  "stateGroups":["selected"],
                  "overrides":[this._InventoryRadioButtonSkinClass_SetProperty2 = SetProperty(new SetProperty().initializeFromObject({
                     "isBaseValueDataBound":true,
                     "target":"_InventoryRadioButtonSkinClass_BriskImageDynaLib1",
                     "name":"dynaBmpSourceName",
                     "value":undefined
                  })),new SetProperty().initializeFromObject({
                     "target":"_InventoryRadioButtonSkinClass_BriskImageDynaLib3",
                     "name":"visible",
                     "value":true
                  })]
               }),new State({
                  "name":"downAndSelected",
                  "stateGroups":["selected"],
                  "overrides":[_loc2_,new SetProperty().initializeFromObject({
                     "target":"_InventoryRadioButtonSkinClass_BriskImageDynaLib3",
                     "name":"visible",
                     "value":true
                  })]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               }),new State({
                  "name":"disabledAndSelected",
                  "overrides":[]
               })];
               if(!(_loc3_ && _loc3_))
               {
                  BindingManager.executeBindings(this,"_InventoryRadioButtonSkinClass_SetProperty4",this._InventoryRadioButtonSkinClass_SetProperty4);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr453);
                  }
                  §§goto(addr147);
               }
               §§goto(addr479);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
               }
               §§goto(addr169);
            }
            this.mx_internal::_watchers = [];
            if(!_loc3_)
            {
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_ || Boolean(this))
                  {
                     super();
                     if(_loc4_ || _loc1_)
                     {
                        mx_internal::_document = this;
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§goto(addr112);
                           }
                        }
                        §§goto(addr147);
                     }
                     §§goto(addr493);
                  }
                  §§goto(addr236);
               }
               §§goto(addr147);
            }
            §§goto(addr169);
         }
         §§pop().§§slot[5]["init"](null);
         if(_loc4_)
         {
            §§goto(addr169);
         }
         §§goto(addr147);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            InventoryRadioButtonSkinClass._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function _InventoryRadioButtonSkinClass_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._InventoryRadioButtonSkinClass_BriskImageDynaLib1_i(),this._InventoryRadioButtonSkinClass_HGroup1_c()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _InventoryRadioButtonSkinClass_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_)
            {
               _loc1_.id = "_InventoryRadioButtonSkinClass_BriskImageDynaLib1";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr59:
               this._InventoryRadioButtonSkinClass_BriskImageDynaLib1 = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"_InventoryRadioButtonSkinClass_BriskImageDynaLib1",this._InventoryRadioButtonSkinClass_BriskImageDynaLib1);
               }
            }
            §§goto(addr70);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr59);
         }
         addr70:
         return _loc1_;
      }
      
      private function _InventoryRadioButtonSkinClass_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.left = 1;
            if(_loc2_ || _loc2_)
            {
               _loc1_.right = 12;
               if(_loc3_ && _loc3_)
               {
               }
               addr93:
               _loc1_.mxmlContent = [this._InventoryRadioButtonSkinClass_Group2_c(),this._InventoryRadioButtonSkinClass_LocaLabel1_i()];
               if(!_loc3_)
               {
                  addr102:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr107:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.top = -5;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr93);
            }
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
                  §§goto(addr93);
               }
               §§goto(addr107);
            }
            §§goto(addr102);
         }
         return _loc1_;
      }
      
      private function _InventoryRadioButtonSkinClass_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 35;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.height = 32;
               if(_loc3_ && _loc3_)
               {
               }
               addr77:
               _loc1_.document = this;
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._InventoryRadioButtonSkinClass_BriskImageDynaLib2_i(),this._InventoryRadioButtonSkinClass_BriskImageDynaLib3_i()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr77);
               }
            }
         }
         addr80:
         return _loc1_;
      }
      
      private function _InventoryRadioButtonSkinClass_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr40);
         }
         _loc1_.verticalCenter = 0;
         if(!_loc2_)
         {
            addr40:
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               addr57:
               _loc1_.id = "_InventoryRadioButtonSkinClass_BriskImageDynaLib2";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr99);
                  }
               }
            }
            this._InventoryRadioButtonSkinClass_BriskImageDynaLib2 = _loc1_;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr99);
            }
            addr99:
            BindingManager.executeBindings(this,"_InventoryRadioButtonSkinClass_BriskImageDynaLib2",this._InventoryRadioButtonSkinClass_BriskImageDynaLib2);
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      private function _InventoryRadioButtonSkinClass_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_inventory";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "postit_marker";
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_)
                     {
                        _loc1_.width = 28;
                        if(_loc2_)
                        {
                           _loc1_.height = 26;
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr98:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr113);
               }
               §§goto(addr103);
            }
            _loc1_.visible = false;
            if(_loc3_)
            {
            }
            §§goto(addr81);
         }
         _loc1_.id = "_InventoryRadioButtonSkinClass_BriskImageDynaLib3";
         if(!_loc3_)
         {
            addr81:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr98);
            }
            addr103:
            this._InventoryRadioButtonSkinClass_BriskImageDynaLib3 = _loc1_;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr113);
            }
            addr113:
            BindingManager.executeBindings(this,"_InventoryRadioButtonSkinClass_BriskImageDynaLib3",this._InventoryRadioButtonSkinClass_BriskImageDynaLib3);
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _InventoryRadioButtonSkinClass_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "invewntoryCategoryLabel";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr84:
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr94:
                     this.labelDisplay = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
               }
               addr62:
               _loc1_.id = "labelDisplay";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
               §§goto(addr84);
            }
            _loc1_.top = 3;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr62);
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      private function _InventoryRadioButtonSkinClass_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§push(0);
                     if(_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = hostComponent.getStyle("bg_gfx");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"_InventoryRadioButtonSkinClass_BriskImageDynaLib1.dynaBmpSourceName");
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           §§goto(addr195);
                        }
                     }
                     addr158:
                     §§pop()[§§pop()] = new Binding(this,function():*
                     {
                        return hostComponent.getStyle("bg_gfx_over");
                     },null,"_InventoryRadioButtonSkinClass_SetProperty4.value");
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§goto(addr179);
                     }
                  }
                  addr186:
                  §§pop()[5] = new Binding(this,function():String
                  {
                     var _loc1_:* = hostComponent.getStyle("iconSource");
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"_InventoryRadioButtonSkinClass_BriskImageDynaLib2.dynaBmpSourceName");
               }
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(1);
                  if(_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():*
                     {
                        return hostComponent.getStyle("bg_gfx_over");
                     },null,"_InventoryRadioButtonSkinClass_SetProperty1.value");
                     if(!_loc3_)
                     {
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                           }
                           addr155:
                           §§push(4);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr186);
                        }
                     }
                     §§goto(addr179);
                  }
                  §§goto(addr158);
               }
               §§push(2);
               if(!(_loc3_ && _loc1_))
               {
                  §§pop()[§§pop()] = new Binding(this,function():*
                  {
                     return hostComponent.getStyle("bg_gfx_over");
                  },null,"_InventoryRadioButtonSkinClass_SetProperty2.value");
                  if(!(_loc3_ && _loc1_))
                  {
                     §§push(§§newactivation());
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(§§pop().§§slot[1]);
                        if(_loc2_)
                        {
                           §§push(3);
                           if(!_loc3_)
                           {
                              §§pop()[§§pop()] = new Binding(this,function():*
                              {
                                 return hostComponent.getStyle("bg_gfx_over");
                              },null,"_InventoryRadioButtonSkinClass_SetProperty3.value");
                              if(_loc3_)
                              {
                              }
                              addr179:
                              §§push(§§newactivation());
                              if(!_loc3_)
                              {
                                 addr182:
                                 §§push(§§pop().§§slot[1]);
                                 if(_loc2_)
                                 {
                                 }
                              }
                              §§goto(addr195);
                           }
                           §§goto(addr158);
                        }
                        §§goto(addr186);
                     }
                     §§goto(addr182);
                  }
                  §§push(§§newactivation());
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr195);
               }
               §§goto(addr186);
            }
            addr195:
            return §§pop().§§slot[1];
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc1_))
         {
            §§goto(addr155);
         }
         §§goto(addr195);
      }
      
      [Bindable(event="propertyChange")]
      public function get _InventoryRadioButtonSkinClass_BriskImageDynaLib1() : BriskImageDynaLib
      {
         return this._929834834_InventoryRadioButtonSkinClass_BriskImageDynaLib1;
      }
      
      public function set _InventoryRadioButtonSkinClass_BriskImageDynaLib1(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._929834834_InventoryRadioButtonSkinClass_BriskImageDynaLib1;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._929834834_InventoryRadioButtonSkinClass_BriskImageDynaLib1 = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_InventoryRadioButtonSkinClass_BriskImageDynaLib1",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get _InventoryRadioButtonSkinClass_BriskImageDynaLib3() : BriskImageDynaLib
      {
         return this._929834836_InventoryRadioButtonSkinClass_BriskImageDynaLib3;
      }
      
      public function set _InventoryRadioButtonSkinClass_BriskImageDynaLib3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._929834836_InventoryRadioButtonSkinClass_BriskImageDynaLib3;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._929834836_InventoryRadioButtonSkinClass_BriskImageDynaLib3 = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_InventoryRadioButtonSkinClass_BriskImageDynaLib3",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _InventoryRadioButtonSkinClass_SetProperty1() : SetProperty
      {
         return this._385748430_InventoryRadioButtonSkinClass_SetProperty1;
      }
      
      public function set _InventoryRadioButtonSkinClass_SetProperty1(param1:SetProperty) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385748430_InventoryRadioButtonSkinClass_SetProperty1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._385748430_InventoryRadioButtonSkinClass_SetProperty1 = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_InventoryRadioButtonSkinClass_SetProperty1",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get _InventoryRadioButtonSkinClass_SetProperty2() : SetProperty
      {
         return this._385748431_InventoryRadioButtonSkinClass_SetProperty2;
      }
      
      public function set _InventoryRadioButtonSkinClass_SetProperty2(param1:SetProperty) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385748431_InventoryRadioButtonSkinClass_SetProperty2;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._385748431_InventoryRadioButtonSkinClass_SetProperty2 = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_InventoryRadioButtonSkinClass_SetProperty2",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _InventoryRadioButtonSkinClass_SetProperty3() : SetProperty
      {
         return this._385748432_InventoryRadioButtonSkinClass_SetProperty3;
      }
      
      public function set _InventoryRadioButtonSkinClass_SetProperty3(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385748432_InventoryRadioButtonSkinClass_SetProperty3;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._385748432_InventoryRadioButtonSkinClass_SetProperty3 = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_InventoryRadioButtonSkinClass_SetProperty3",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _InventoryRadioButtonSkinClass_SetProperty4() : SetProperty
      {
         return this._385748433_InventoryRadioButtonSkinClass_SetProperty4;
      }
      
      public function set _InventoryRadioButtonSkinClass_SetProperty4(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385748433_InventoryRadioButtonSkinClass_SetProperty4;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._385748433_InventoryRadioButtonSkinClass_SetProperty4 = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_InventoryRadioButtonSkinClass_SetProperty4",_loc2_,param1));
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
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1184053038labelDisplay = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : InventoryRadioButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:InventoryRadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

