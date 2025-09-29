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
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.AddItems;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.hud.ui.skins.DropListButtonSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.DropDownAmountListItemRenderer;
   import spark.components.Button;
   import spark.components.DataGroup;
   import spark.components.DropDownList;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.PopUpAnchor;
   import spark.components.VGroup;
   import spark.layouts.VerticalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class DropDownAmountListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1229015684amountLabel:LocaLabel;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _433014735dropDown:Group;
      
      private var _98629247group:VGroup;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _1671708693labelGroup:HGroup;
      
      private var _137111012openButton:Button;
      
      private var _106851532popUp:PopUpAnchor;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:DropDownList;
      
      public function DropDownAmountListSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var _DropDownAmountListSkin_PopUpAnchor1_factory:DeferredInstanceFromFunction;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr131:
                  §§pop().§§slot[2] = [];
                  if(_loc4_)
                  {
                     addr136:
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        addr139:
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
                                 addr172:
                                 §§pop().§§slot[6]["init"](null);
                                 if(_loc4_)
                                 {
                                 }
                                 addr340:
                                 i = 0;
                                 addr343:
                                 loop0:
                                 while(true)
                                 {
                                    §§push(§§newactivation());
                                    loop1:
                                    while(true)
                                    {
                                       §§push(§§pop().§§slot[5]);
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
                                                if(_loc3_ && _loc1_)
                                                {
                                                   continue loop1;
                                                }
                                                §§push(§§pop().§§slot[5]);
                                                if(_loc3_)
                                                {
                                                   break;
                                                }
                                                §§push(uint(§§pop() + 1));
                                                if(_loc3_)
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(_loc3_ && _loc3_)
                                                {
                                                   continue;
                                                }
                                                §§pop().§§slot[5] = §§pop();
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
                                 addr339:
                              }
                              addr273:
                              states = [new State({
                                 "name":"normal",
                                 "overrides":[new SetProperty().initializeFromObject({
                                    "target":"popUp",
                                    "name":"displayPopUp",
                                    "value":false
                                 })]
                              }),new State({
                                 "name":"open",
                                 "overrides":[new AddItems().initializeFromObject({
                                    "destructionPolicy":"auto",
                                    "itemsFactory":_DropDownAmountListSkin_PopUpAnchor1_factory,
                                    "destination":null,
                                    "propertyName":"mxmlContent",
                                    "position":"first"
                                 }),new SetProperty().initializeFromObject({
                                    "target":"popUp",
                                    "name":"displayPopUp",
                                    "value":true
                                 })]
                              }),new State({
                                 "name":"disabled",
                                 "overrides":[]
                              })];
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§goto(addr339);
                              }
                              §§goto(addr343);
                           }
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return DropDownAmountListSkin[param1];
                           },bindings,watchers);
                           addr184:
                           if(!(_loc3_ && _loc3_))
                           {
                              addr207:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc4_)
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc3_)
                                 {
                                 }
                                 addr250:
                                 this.currentState = "normal";
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr343);
                              }
                           }
                           addr255:
                           §§push(§§newactivation());
                           if(_loc4_ || Boolean(this))
                           {
                              §§pop().§§slot[4] = new DeferredInstanceFromFunction(this._DropDownAmountListSkin_PopUpAnchor1_i,this._DropDownAmountListSkin_PopUpAnchor1_r);
                              if(!_loc3_)
                              {
                                 §§goto(addr273);
                              }
                              §§goto(addr343);
                           }
                           §§goto(addr340);
                        }
                        addr241:
                        this.mxmlContent = [this._DropDownAmountListSkin_HGroup3_c(),this._DropDownAmountListSkin_Group2_c()];
                        if(!_loc3_)
                        {
                           §§goto(addr250);
                        }
                        §§goto(addr273);
                     }
                     §§pop().§§slot[6] = getDefinitionByName("_net_bigpoint_cityrama_view_residentialBook_ui_skins_DropDownAmountListSkinWatcherSetupUtil");
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     §§goto(addr241);
                  }
                  §§push(§§newactivation());
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr172);
               }
               addr109:
               §§push(§§newactivation());
               if(!(_loc3_ && _loc2_))
               {
                  §§pop().§§slot[1] = this._DropDownAmountListSkin_bindingsSetup();
                  if(_loc4_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr131);
                     }
                     §§goto(addr172);
                  }
                  §§goto(addr255);
               }
               §§goto(addr139);
            }
            addr44:
            §§pop().§§slot[3] = §§pop();
            if(_loc4_)
            {
               §§push(§§newactivation());
               if(_loc4_ || Boolean(this))
               {
                  addr57:
                  §§pop().§§slot[6] = null;
                  if(_loc4_ || _loc2_)
                  {
                     this.mx_internal::_bindings = [];
                     if(_loc3_)
                     {
                     }
                  }
                  this.mx_internal::_watchers = [];
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                        }
                        §§goto(addr172);
                     }
                     §§goto(addr136);
                  }
                  super();
                  if(!_loc3_)
                  {
                     mx_internal::_document = this;
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr109);
                     }
                     §§goto(addr255);
                  }
                  §§goto(addr184);
               }
               §§goto(addr139);
            }
            §§goto(addr207);
         }
         §§push(null);
         if(_loc4_ || _loc2_)
         {
            §§goto(addr44);
         }
         §§goto(addr57);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && DropDownAmountListSkin))
         {
            DropDownAmountListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr61);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr61:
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
      
      private function _DropDownAmountListSkin_PopUpAnchor1_i() : PopUpAnchor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PopUpAnchor = new PopUpAnchor();
         if(_loc3_)
         {
            _loc1_.left = 11;
            if(!_loc2_)
            {
               _loc1_.right = 20;
               if(_loc2_ && _loc3_)
               {
               }
               addr83:
               _loc1_.id = "popUp";
               if(_loc3_ || _loc3_)
               {
                  addr93:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr120);
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr120);
            }
            BindingManager.executeBindings(this,"popUp",this.popUp);
            §§goto(addr120);
         }
         _loc1_.top = -2;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.popUpPosition = "below";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.popUpWidthMatchesAnchorWidth = true;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.popUp = this._DropDownAmountListSkin_Group1_i();
                     if(_loc3_)
                     {
                        §§goto(addr83);
                     }
                  }
               }
               addr120:
               this.popUp = _loc1_;
               if(_loc3_)
               {
               }
               return _loc1_;
            }
         }
         §§goto(addr93);
      }
      
      private function _DropDownAmountListSkin_PopUpAnchor1_r() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:*;
         this.popUp = _loc1_ = null;
         §§push(_loc1_);
         if(_loc2_ || _loc2_)
         {
            this.dropDown = _loc1_ = null;
         }
         §§push(_loc1_);
         if(!(_loc3_ && _loc2_))
         {
            this.group = _loc1_ = null;
         }
         §§push(_loc1_);
         if(!_loc3_)
         {
            this.dataGroup = _loc1_ = null;
         }
         _loc1_;
      }
      
      private function _DropDownAmountListSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.depth = -10;
               if(_loc2_ || _loc3_)
               {
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
            addr77:
            this.dropDown = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"dropDown",this.dropDown);
            }
            §§goto(addr88);
         }
         _loc1_.mxmlContent = [this._DropDownAmountListSkin_VGroup1_i(),this._DropDownAmountListSkin_DataGroup1_i()];
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "dropDown";
            if(!_loc3_)
            {
               §§goto(addr67);
            }
            addr88:
            return _loc1_;
         }
         §§goto(addr77);
      }
      
      private function _DropDownAmountListSkin_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.top = -7;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._DropDownAmountListSkin_HGroup1_c(),this._DropDownAmountListSkin_HGroup2_c()];
                        if(_loc3_)
                        {
                        }
                        addr102:
                        BindingManager.executeBindings(this,"group",this.group);
                     }
                  }
                  addr92:
                  this.group = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr102);
                  }
               }
               addr87:
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr92);
               }
               §§goto(addr102);
            }
            §§goto(addr108);
         }
         _loc1_.id = "group";
         if(!(_loc3_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr87);
               }
               §§goto(addr102);
            }
            §§goto(addr92);
         }
         addr108:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.gap = 0;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr79);
         }
         _loc1_.mxmlContent = [this._DropDownAmountListSkin_BriskImageDynaLib1_c(),this._DropDownAmountListSkin_BriskImageDynaLib2_c(),this._DropDownAmountListSkin_BriskImageDynaLib3_c()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr79:
                  _loc1_.document = this;
                  §§goto(addr82);
               }
            }
         }
         addr82:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_left";
               if(_loc2_ || _loc2_)
               {
               }
               addr68:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_middle";
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     _loc1_.percentWidth = 100;
                     if(!(_loc2_ && Boolean(this)))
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
            }
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_right";
               if(_loc3_)
               {
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
               }
            }
            addr69:
            _loc1_.document = this;
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._DropDownAmountListSkin_BriskImageDynaLib4_c(),this._DropDownAmountListSkin_BriskImageDynaLib5_c(),this._DropDownAmountListSkin_BriskImageDynaLib6_c()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downleft";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_down";
               if(_loc2_)
               {
               }
               §§goto(addr53);
            }
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               §§goto(addr53);
            }
         }
         _loc1_.document = this;
         addr53:
         if(!_loc1_.document)
         {
            if(_loc3_ && Boolean(this))
            {
            }
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downright";
               if(_loc2_)
               {
               }
               addr46:
               _loc1_.document = this;
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr46);
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.bottom = 6;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.itemRenderer = this._DropDownAmountListSkin_ClassFactory1_c();
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr68:
                  _loc1_.id = "dataGroup";
                  if(_loc2_)
                  {
                     addr73:
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           addr78:
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                           BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
                        }
                     }
                  }
               }
               _loc1_.focusEnabled = false;
               if(!_loc3_)
               {
                  _loc1_.layout = this._DropDownAmountListSkin_VerticalLayout1_c();
                  if(_loc2_)
                  {
                     §§goto(addr68);
                  }
                  §§goto(addr73);
               }
               §§goto(addr78);
            }
            §§goto(addr111);
         }
         this.dataGroup = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr78);
         }
         addr111:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = DropDownAmountListItemRenderer;
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(!_loc3_)
         {
            _loc1_.gap = 2;
            if(_loc2_)
            {
               _loc1_.useVirtualLayout = false;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.clipAndEnableScrolling = false;
               }
            }
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 25;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.left = 10;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_)
                     {
                     }
                     _loc1_.mxmlContent = [this._DropDownAmountListSkin_BriskImageDynaLib7_c(),this._DropDownAmountListSkin_BriskImageDynaLib8_c(),this._DropDownAmountListSkin_Button1_i()];
                     addr77:
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               _loc1_.gap = 0;
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr77);
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbar_left";
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr61:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_middle";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               addr74:
               _loc1_.document = this;
               §§goto(addr77);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_Button1_i() : Button
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Button = new Button();
         if(_loc2_)
         {
            _loc1_.width = 25;
            if(!_loc3_)
            {
               _loc1_.height = 25;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.right = 0;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr89:
                  this.openButton = _loc1_;
                  if(!(_loc3_ && _loc3_))
                  {
                     addr99:
                     BindingManager.executeBindings(this,"openButton",this.openButton);
                  }
                  §§goto(addr105);
               }
               _loc1_.focusEnabled = false;
               if(_loc2_)
               {
               }
            }
            addr67:
            _loc1_.id = "openButton";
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
                     addr105:
                     return _loc1_;
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr99);
         }
         _loc1_.setStyle("skinClass",DropListButtonSkin);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr67);
         }
         §§goto(addr89);
      }
      
      private function _DropDownAmountListSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
            }
            addr68:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr76);
         }
         _loc1_.height = 30;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._DropDownAmountListSkin_HGroup4_c(),this._DropDownAmountListSkin_HGroup5_i()];
            if(_loc2_)
            {
            }
            addr76:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _DropDownAmountListSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.gap = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 15;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.right = 25;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               §§goto(addr82);
            }
         }
         _loc1_.mxmlContent = [this._DropDownAmountListSkin_BriskImageDynaLib9_c(),this._DropDownAmountListSkin_BriskImageDynaLib10_c()];
         if(!_loc3_)
         {
            addr82:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "sorting_bar_left";
               if(_loc2_)
               {
               }
               §§goto(addr67);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.dynaBmpSourceName = "sorting_bar_middle";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               §§goto(addr54);
            }
            §§goto(addr64);
         }
         addr54:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               addr64:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_HGroup5_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
            _loc1_.height = 30;
            if(_loc3_)
            {
            }
            §§goto(addr91);
         }
         _loc1_.paddingLeft = 18;
         if(_loc3_ || Boolean(this))
         {
            addr67:
            _loc1_.paddingRight = 28;
            if(!(_loc2_ && _loc3_))
            {
               addr77:
               _loc1_.mxmlContent = [this._DropDownAmountListSkin_LocaLabel1_i(),this._DropDownAmountListSkin_LocaLabel2_i()];
               if(_loc3_ || Boolean(this))
               {
                  addr91:
                  _loc1_.id = "labelGroup";
                  if(_loc2_)
                  {
                  }
                  addr113:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr118:
                     this.labelGroup = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"labelGroup",this.labelGroup);
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr113);
                  }
               }
               §§goto(addr118);
            }
            return _loc1_;
         }
         §§goto(addr77);
      }
      
      private function _DropDownAmountListSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.bottom = 0;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.styleName = "elevenWhiteLeft";
                  if(_loc2_)
                  {
                     _loc1_.maxDisplayedLines = 1;
                     if(_loc2_)
                     {
                        _loc1_.id = "labelDisplay";
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr94);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr88);
            }
         }
         this.labelDisplay = _loc1_;
         if(!_loc3_)
         {
            addr88:
            BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(!_loc3_)
            {
               _loc1_.styleName = "elevenWhiteRight";
               if(!_loc3_)
               {
                  _loc1_.id = "amountLabel";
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
                           addr63:
                           BindingManager.executeBindings(this,"amountLabel",this.amountLabel);
                        }
                     }
                  }
               }
               this.amountLabel = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr63);
               }
            }
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || _loc1_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§push(0);
                     if(_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Array
                        {
                           var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                           return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                        },null,"labelDisplay.filters");
                        if(_loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr74:
                     §§pop()[§§pop()] = new Binding(this,function():Array
                     {
                        var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                        return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                     },null,"amountLabel.filters");
                  }
                  addr73:
                  §§goto(addr74);
                  §§push(1);
               }
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && _loc1_))
               {
                  §§goto(addr73);
               }
               §§goto(addr83);
            }
            §§push(§§newactivation());
         }
         addr83:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get amountLabel() : LocaLabel
      {
         return this._1229015684amountLabel;
      }
      
      public function set amountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1229015684amountLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1229015684amountLabel = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get dropDown() : Group
      {
         return this._433014735dropDown;
      }
      
      public function set dropDown(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._433014735dropDown;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dropDown",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._433014735dropDown = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get group() : VGroup
      {
         return this._98629247group;
      }
      
      public function set group(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._98629247group;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._98629247group = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"group",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelGroup() : HGroup
      {
         return this._1671708693labelGroup;
      }
      
      public function set labelGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1671708693labelGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1671708693labelGroup = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get openButton() : Button
      {
         return this._137111012openButton;
      }
      
      public function set openButton(param1:Button) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._137111012openButton;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._137111012openButton = param1;
                  if(_loc3_ || Boolean(param1))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"openButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get popUp() : PopUpAnchor
      {
         return this._106851532popUp;
      }
      
      public function set popUp(param1:PopUpAnchor) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._106851532popUp;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._106851532popUp = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"popUp",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : DropDownList
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:DropDownList) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr42);
                  }
               }
            }
         }
      }
   }
}

