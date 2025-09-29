package net.bigpoint.cityrama.view.hud.ui.skins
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
   import net.bigpoint.cityrama.view.hud.ui.components.ListItemRenderer;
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
   
   public class DropDownListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _433014735dropDown:Group;
      
      private var _98629247group:VGroup;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _137111012openButton:Button;
      
      private var _106851532popUp:PopUpAnchor;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:DropDownList;
      
      public function DropDownListSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var _DropDownListSkin_PopUpAnchor1_factory:DeferredInstanceFromFunction;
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
               if(_loc3_ || _loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr51:
                     §§pop().§§slot[6] = §§pop();
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           if(!_loc4_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc4_)
                              {
                              }
                              addr352:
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
                                             if(_loc4_ && Boolean(this))
                                             {
                                                continue loop0;
                                             }
                                             §§push(§§newactivation());
                                             if(_loc4_ && _loc1_)
                                             {
                                                continue loop1;
                                             }
                                             §§push(§§pop().§§slot[5]);
                                             if(_loc4_)
                                             {
                                                break;
                                             }
                                             §§push(uint(§§pop() + 1));
                                             if(!_loc3_)
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(!_loc3_)
                                             {
                                                continue;
                                             }
                                             §§pop().§§slot[5] = §§pop();
                                             if(_loc3_)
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
                           this.mx_internal::_bindingsBeginWithWord = {};
                           if(_loc4_)
                           {
                           }
                           addr148:
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc3_ || _loc2_)
                              {
                                 addr158:
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§pop().§§slot[6] = getDefinitionByName("_net_bigpoint_cityrama_view_hud_ui_skins_DropDownListSkinWatcherSetupUtil");
                                    if(!(_loc4_ && _loc2_))
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          addr176:
                                          §§pop().§§slot[6]["init"](null);
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                    }
                                    §§goto(addr352);
                                 }
                                 addr349:
                                 §§pop().§§slot[5] = 0;
                                 §§goto(addr352);
                              }
                           }
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return DropDownListSkin[param1];
                           },bindings,watchers);
                           if(_loc3_ || Boolean(this))
                           {
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc4_)
                              {
                              }
                              addr250:
                              this.mxmlContent = [this._DropDownListSkin_HGroup3_c(),this._DropDownListSkin_Group2_c()];
                              if(!_loc4_)
                              {
                                 this.currentState = "normal";
                                 if(_loc3_ || _loc2_)
                                 {
                                 }
                              }
                              addr348:
                              §§goto(addr349);
                              §§push(§§newactivation());
                           }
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
                                 "itemsFactory":_DropDownListSkin_PopUpAnchor1_factory,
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
                           if(!(_loc4_ && _loc2_))
                           {
                              §§goto(addr348);
                           }
                           §§goto(addr352);
                        }
                        addr269:
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                        }
                        §§goto(addr349);
                     }
                     super();
                     if(_loc3_ || _loc3_)
                     {
                        mx_internal::_document = this;
                        if(_loc3_ || _loc1_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc1_)
                           {
                           }
                           addr138:
                           §§pop().§§slot[3] = this;
                           if(!(_loc4_ && _loc2_))
                           {
                              §§goto(addr148);
                           }
                        }
                        §§goto(addr158);
                     }
                     §§goto(addr348);
                  }
                  addr272:
                  §§pop().§§slot[4] = new DeferredInstanceFromFunction(this._DropDownListSkin_PopUpAnchor1_i,this._DropDownListSkin_PopUpAnchor1_r);
                  if(!_loc4_)
                  {
                     §§goto(addr148);
                  }
                  §§goto(addr348);
               }
               mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
               if(!(_loc4_ && _loc2_))
               {
                  §§goto(addr250);
               }
               §§goto(addr269);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc3_)
            {
               addr120:
               §§push(§§newactivation());
               if(!_loc4_)
               {
                  §§goto(addr51);
                  §§push(null);
               }
               §§pop().§§slot[2] = [];
               if(_loc3_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr138);
                  }
                  §§goto(addr176);
               }
               §§goto(addr250);
            }
            §§goto(addr158);
         }
         §§pop().§§slot[1] = this._DropDownListSkin_bindingsSetup();
         if(_loc3_ || _loc2_)
         {
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§goto(addr120);
            }
            §§goto(addr272);
         }
         §§goto(addr250);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            DropDownListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr50);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               return;
            }
         }
         else
         {
            §§goto(addr50);
         }
         addr50:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function _DropDownListSkin_PopUpAnchor1_i() : PopUpAnchor
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PopUpAnchor = new PopUpAnchor();
         if(_loc2_ || _loc3_)
         {
            _loc1_.left = 10;
            if(_loc2_)
            {
               _loc1_.right = 20;
               if(_loc2_)
               {
                  _loc1_.top = 0;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr77:
                  _loc1_.id = "popUp";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr97);
                        }
                     }
                  }
               }
               _loc1_.bottom = 0;
               if(!_loc3_)
               {
                  _loc1_.popUpPosition = "above";
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.popUpWidthMatchesAnchorWidth = true;
                     if(!_loc3_)
                     {
                        _loc1_.popUp = this._DropDownListSkin_Group1_i();
                        if(_loc2_)
                        {
                           §§goto(addr77);
                        }
                     }
                  }
                  §§goto(addr97);
               }
            }
            §§goto(addr124);
         }
         this.popUp = _loc1_;
         if(_loc2_ || _loc2_)
         {
            addr124:
            BindingManager.executeBindings(this,"popUp",this.popUp);
            §§goto(addr97);
         }
         addr97:
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _DropDownListSkin_PopUpAnchor1_r() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:*;
         this.popUp = _loc1_ = null;
         §§push(_loc1_);
         if(!(_loc3_ && _loc2_))
         {
            this.dropDown = _loc1_ = null;
         }
         §§push(_loc1_);
         if(_loc2_ || _loc2_)
         {
            this.group = _loc1_ = null;
         }
         §§push(_loc1_);
         if(!(_loc3_ && _loc3_))
         {
            this.dataGroup = _loc1_ = null;
         }
         _loc1_;
      }
      
      private function _DropDownListSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._DropDownListSkin_VGroup1_i(),this._DropDownListSkin_DataGroup1_i()];
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "dropDown";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr88);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr88);
            }
            §§goto(addr82);
         }
         this.dropDown = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            addr82:
            BindingManager.executeBindings(this,"dropDown",this.dropDown);
            §§goto(addr88);
         }
         addr88:
         return _loc1_;
      }
      
      private function _DropDownListSkin_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.top = -5;
               if(_loc2_ && _loc2_)
               {
               }
            }
            addr78:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr99);
               }
               §§goto(addr93);
            }
            §§goto(addr88);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._DropDownListSkin_HGroup1_c(),this._DropDownListSkin_HGroup2_c()];
               if(_loc3_)
               {
                  _loc1_.id = "group";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr88:
                  this.group = _loc1_;
                  if(_loc3_)
                  {
                     addr93:
                     BindingManager.executeBindings(this,"group",this.group);
                     §§goto(addr99);
                  }
                  addr99:
                  return _loc1_;
               }
            }
            §§goto(addr78);
         }
         §§goto(addr93);
      }
      
      private function _DropDownListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.gap = 0;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._DropDownListSkin_BriskImageDynaLib1_c(),this._DropDownListSkin_BriskImageDynaLib2_c(),this._DropDownListSkin_BriskImageDynaLib3_c()];
                     if(_loc3_)
                     {
                     }
                     §§goto(addr83);
                  }
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_left";
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_middle";
               if(_loc3_ || _loc2_)
               {
               }
               addr64:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr77);
            }
            _loc1_.document = this;
            addr77:
            return _loc1_;
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         §§goto(addr64);
      }
      
      private function _DropDownListSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_right";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc2_)
            {
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     addr79:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr79);
      }
      
      private function _DropDownListSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._DropDownListSkin_BriskImageDynaLib4_c(),this._DropDownListSkin_BriskImageDynaLib5_c(),this._DropDownListSkin_BriskImageDynaLib6_c()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr72);
            }
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downleft";
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_down";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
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
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downright";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr66);
               }
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _DropDownListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.bottom = 6;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr74);
            }
            _loc1_.itemRenderer = this._DropDownListSkin_ClassFactory1_c();
            if(_loc3_ || _loc3_)
            {
               _loc1_.focusEnabled = false;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.layout = this._DropDownListSkin_VerticalLayout1_c();
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr74);
                  }
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr79);
         }
         addr74:
         _loc1_.id = "dataGroup";
         if(!_loc2_)
         {
            addr79:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            this.dataGroup = _loc1_;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
         }
         return _loc1_;
      }
      
      private function _DropDownListSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.generator = ListItemRenderer;
         }
         return _loc1_;
      }
      
      private function _DropDownListSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(_loc3_)
         {
            _loc1_.gap = 2;
            if(!_loc2_)
            {
               _loc1_.useVirtualLayout = false;
               if(_loc3_)
               {
               }
            }
            _loc1_.clipAndEnableScrolling = false;
         }
         return _loc1_;
      }
      
      private function _DropDownListSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            _loc1_.mxmlContent = [this._DropDownListSkin_BriskImageDynaLib7_c(),this._DropDownListSkin_BriskImageDynaLib8_c(),this._DropDownListSkin_Button1_i()];
            §§goto(addr66);
         }
         _loc1_.height = 25;
         if(_loc2_)
         {
            _loc1_.left = 10;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr89);
            }
            _loc1_.gap = 0;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr89);
         }
         addr66:
         if(_loc2_ || Boolean(this))
         {
            addr89:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr97);
         }
         _loc1_.document = this;
         addr97:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_left";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr49);
               }
            }
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_middle";
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _DropDownListSkin_Button1_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 25;
            if(!_loc2_)
            {
               _loc1_.height = 25;
               if(_loc3_ || _loc2_)
               {
               }
               addr90:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr100:
                  this.openButton = _loc1_;
                  if(_loc3_)
                  {
                     addr105:
                     BindingManager.executeBindings(this,"openButton",this.openButton);
                  }
               }
               §§goto(addr111);
            }
            _loc1_.right = 0;
            if(!_loc2_)
            {
               _loc1_.focusEnabled = false;
               if(_loc3_)
               {
               }
               addr111:
               return _loc1_;
            }
         }
         _loc1_.setStyle("skinClass",DropListButtonSkin);
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "openButton";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr90);
                  }
                  §§goto(addr105);
               }
            }
            §§goto(addr100);
         }
         §§goto(addr90);
      }
      
      private function _DropDownListSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.height = 30;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
            _loc1_.mxmlContent = [this._DropDownListSkin_HGroup4_c(),this._DropDownListSkin_Group3_c(),this._DropDownListSkin_BriskImageDynaLib11_i()];
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr80:
               _loc1_.document = this;
               §§goto(addr83);
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _DropDownListSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.left = 15;
               if(_loc2_)
               {
                  _loc1_.right = 25;
                  if(_loc3_)
                  {
                  }
                  addr72:
                  _loc1_.document = this;
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr72);
                  }
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._DropDownListSkin_BriskImageDynaLib9_c(),this._DropDownListSkin_BriskImageDynaLib10_c()];
               if(_loc2_)
               {
                  §§goto(addr67);
               }
               §§goto(addr72);
            }
         }
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_left";
               if(_loc3_ && Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_middle";
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _DropDownListSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(_loc3_)
            {
               _loc1_.right = 30;
               if(!_loc2_)
               {
                  _loc1_.height = 22;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._DropDownListSkin_LocaLabel1_i()];
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr74);
            }
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _DropDownListSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.bottom = 0;
               if(_loc2_)
               {
                  _loc1_.styleName = "fontABlack";
                  if(!_loc3_)
                  {
                     _loc1_.maxDisplayedLines = 1;
                     if(!_loc3_)
                     {
                        _loc1_.setStyle("color",16777215);
                        if(_loc2_)
                        {
                           _loc1_.setStyle("textAlign","right");
                           if(!(_loc3_ && Boolean(this)))
                           {
                              _loc1_.setStyle("fontSize",11);
                              if(_loc2_)
                              {
                                 _loc1_.id = "labelDisplay";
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
                              _loc1_.document = this;
                              if(_loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr96:
                  BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
               }
            }
            §§goto(addr102);
         }
         this.labelDisplay = _loc1_;
         if(_loc2_)
         {
            §§goto(addr96);
         }
         addr102:
         return _loc1_;
      }
      
      private function _DropDownListSkin_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.left = 0;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr100);
            }
            _loc1_.id = "icon";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr84:
            this.icon = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               addr94:
               BindingManager.executeBindings(this,"icon",this.icon);
            }
            §§goto(addr100);
         }
         addr100:
         return _loc1_;
      }
      
      private function _DropDownListSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc1_)
                  {
                     §§pop()[0] = new Binding(this,function():Array
                     {
                        var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                        return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                     },null,"labelDisplay.filters");
                  }
                  §§goto(addr61);
               }
            }
            §§push(§§newactivation());
         }
         addr61:
         §§pop().§§slot[1];
         return §§pop();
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
               }
            }
            §§goto(addr62);
         }
         this._385593099dataGroup = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
         addr62:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._433014735dropDown = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dropDown",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._98629247group;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._98629247group = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"group",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._3226745icon = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  addr69:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§goto(addr69);
                  }
               }
            }
         }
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._1184053038labelDisplay = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            §§goto(addr53);
         }
         addr72:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this._137111012openButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"openButton",_loc2_,param1));
               }
            }
         }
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
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._106851532popUp = param1;
                  if(_loc3_)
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

