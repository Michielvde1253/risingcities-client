package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.skin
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
   import net.bigpoint.cityrama.view.common.components.HeaderComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class AbstractUIInfolayerComponentSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static const briskOuterMiddle:BriskDynaVo;
      
      private static const briskCorner:BriskDynaVo;
      
      private static const briskMiddle:BriskDynaVo;
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || AbstractUIInfolayerComponentSkin)
      {
         briskOuterMiddle = new BriskDynaVo("gui_infolayer_bg","ui_infolayer_outermiddle","gui_popups_paperPopup");
         if(!_loc2_)
         {
            briskCorner = new BriskDynaVo("gui_infolayer_bg","ui_infolayer_corner","gui_popups_paperPopup");
            if(_loc2_ && _loc2_)
            {
            }
            addr71:
            briskMiddle = new BriskDynaVo("gui_infolayer_bg","ui_infolayer_middle","gui_popups_paperPopup");
         }
         §§goto(addr78);
      }
      
      private static const briskIndicator:BriskDynaVo = new BriskDynaVo("gui_infolayer_bg","ui_infolayer_fixpoint","gui_popups_paperPopup");
      
      if(_loc1_ || AbstractUIInfolayerComponentSkin)
      {
         §§goto(addr71);
      }
      addr78:
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib1:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib10:BriskImageDynaLib;
      
      private var _1115019872_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib12:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib13:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib14:BriskImageDynaLib;
      
      private var _1115019868_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib16:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib17:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib2:BriskImageDynaLib;
      
      private var _1626599603_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib4:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib5:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib6:BriskImageDynaLib;
      
      private var _1626599607_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib8:BriskImageDynaLib;
      
      public var _AbstractUIInfolayerComponentSkin_BriskImageDynaLib9:BriskImageDynaLib;
      
      private var _1326573433_AbstractUIInfolayerComponentSkin_HGroup1:HGroup;
      
      private var _1326573431_AbstractUIInfolayerComponentSkin_HGroup3:HGroup;
      
      public var _AbstractUIInfolayerComponentSkin_HGroup4:HGroup;
      
      private var _1786423786_AbstractUIInfolayerComponentSkin_VGroup2:VGroup;
      
      private var _1786423785_AbstractUIInfolayerComponentSkin_VGroup3:VGroup;
      
      private var _1786423784_AbstractUIInfolayerComponentSkin_VGroup4:VGroup;
      
      private var _1290911217backgroundGroup:VGroup;
      
      private var _809612678contentGroup:Group;
      
      private var _1221270899header:HeaderComponent;
      
      private var _1977189542headerIcon:BriskImageDynaLib;
      
      private var _104356713topInformation:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:AbstractUIInfolayerComponent;
      
      public function AbstractUIInfolayerComponentSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc1_))
         {
            §§push(null);
            if(!(_loc4_ && _loc2_))
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                     if(_loc4_ && _loc1_)
                     {
                     }
                     addr61:
                     §§pop().§§slot[5] = §§pop();
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc3_ || _loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           addr251:
                           if(!(_loc4_ && _loc2_))
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc3_ || _loc1_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(!_loc4_)
                                 {
                                    super();
                                    if(!_loc4_)
                                    {
                                       mx_internal::_document = this;
                                       if(_loc4_ && Boolean(this))
                                       {
                                       }
                                       addr278:
                                       this.percentWidth = 100;
                                       if(_loc3_ || _loc1_)
                                       {
                                          this.mxmlContent = [this._AbstractUIInfolayerComponentSkin_VGroup1_i(),this._AbstractUIInfolayerComponentSkin_VGroup4_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib18_i()];
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             this.currentState = "normal";
                                             if(_loc3_ || _loc1_)
                                             {
                                                addr321:
                                                states = [new State({
                                                   "name":"normal",
                                                   "overrides":[]
                                                }),new State({
                                                   "name":"disabled",
                                                   "overrides":[]
                                                }),new State({
                                                   "name":"indicator_top",
                                                   "overrides":[new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_HGroup1",
                                                      "name":"height",
                                                      "value":28
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3",
                                                      "name":"includeInLayout",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3",
                                                      "name":"visible",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_VGroup4",
                                                      "name":"paddingTop",
                                                      "value":25
                                                   })]
                                                }),new State({
                                                   "name":"indicator_bottom",
                                                   "overrides":[new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_HGroup3",
                                                      "name":"height",
                                                      "value":28
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15",
                                                      "name":"includeInLayout",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15",
                                                      "name":"visible",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_VGroup4",
                                                      "name":"paddingBottom",
                                                      "value":25
                                                   })]
                                                }),new State({
                                                   "name":"indicator_right",
                                                   "overrides":[new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_HGroup1",
                                                      "name":"paddingRight",
                                                      "value":13
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_VGroup3",
                                                      "name":"width",
                                                      "value":25
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11",
                                                      "name":"includeInLayout",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11",
                                                      "name":"visible",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_HGroup3",
                                                      "name":"paddingRight",
                                                      "value":13
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_VGroup4",
                                                      "name":"paddingRight",
                                                      "value":23
                                                   })]
                                                }),new State({
                                                   "name":"indicator_left",
                                                   "overrides":[new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_HGroup1",
                                                      "name":"paddingLeft",
                                                      "value":16
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_VGroup2",
                                                      "name":"width",
                                                      "value":28
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7",
                                                      "name":"includeInLayout",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7",
                                                      "name":"visible",
                                                      "value":true
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_HGroup3",
                                                      "name":"paddingLeft",
                                                      "value":16
                                                   }),new SetProperty().initializeFromObject({
                                                      "target":"_AbstractUIInfolayerComponentSkin_VGroup4",
                                                      "name":"paddingLeft",
                                                      "value":23
                                                   })]
                                                })];
                                                if(_loc4_)
                                                {
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§push(§§newactivation());
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§pop().§§slot[1] = this._AbstractUIInfolayerComponentSkin_bindingsSetup();
                                       if(_loc4_ && _loc2_)
                                       {
                                       }
                                    }
                                    addr569:
                                    §§pop().§§slot[4] = 0;
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§pop().§§slot[2] = [];
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          §§pop().§§slot[3] = this;
                                          if(!(_loc4_ && _loc1_))
                                          {
                                             addr168:
                                             if(_watcherSetupUtil == null)
                                             {
                                                if(!(_loc4_ && _loc1_))
                                                {
                                                   §§push(§§newactivation());
                                                   if(_loc3_ || _loc3_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr278);
                                             }
                                          }
                                       }
                                       §§goto(addr569);
                                    }
                                    addr218:
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return AbstractUIInfolayerComponentSkin[param1];
                                    },bindings,watchers);
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              addr568:
                              §§goto(addr569);
                              §§push(§§newactivation());
                           }
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(!_loc4_)
                           {
                              this.percentHeight = 100;
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr278);
                              }
                              §§goto(addr321);
                           }
                           §§goto(addr568);
                        }
                     }
                     addr572:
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
                                 if(!_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc1_))
                                 {
                                    §§push(§§pop().§§slot[4]);
                                    if(_loc3_)
                                    {
                                       §§push(uint(§§pop() + 1));
                                       if(!_loc3_)
                                       {
                                          continue loop2;
                                       }
                                    }
                                    §§push(§§newactivation());
                                    if(!_loc4_)
                                    {
                                       §§pop().§§slot[4] = §§pop();
                                       if(!_loc3_)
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
                  addr206:
                  §§pop().§§slot[5]["init"](null);
                  if(_loc3_)
                  {
                     §§goto(addr218);
                  }
                  §§goto(addr251);
               }
               mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
               if(!(_loc4_ && _loc2_))
               {
                  §§goto(addr251);
               }
               §§goto(addr572);
            }
            §§pop().§§slot[3] = §§pop();
            if(!_loc4_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc1_)
               {
                  §§goto(addr61);
                  §§push(null);
               }
            }
            §§goto(addr168);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_userInterfaceInfoLayer_component_skin_AbstractUIInfolayerComponentSkinWatcherSetupUtil");
         if(!(_loc4_ && _loc3_))
         {
            §§push(§§newactivation());
            if(_loc3_ || _loc3_)
            {
               §§goto(addr206);
            }
            §§goto(addr569);
         }
         §§goto(addr321);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || AbstractUIInfolayerComponentSkin)
         {
            AbstractUIInfolayerComponentSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr43);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               addr43:
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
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
      
      private function _AbstractUIInfolayerComponentSkin_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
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
               §§goto(addr105);
            }
            addr73:
            _loc1_.id = "backgroundGroup";
            if(_loc3_)
            {
               addr78:
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr105);
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               addr105:
               this.backgroundGroup = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  addr115:
                  BindingManager.executeBindings(this,"backgroundGroup",this.backgroundGroup);
               }
               addr121:
               return _loc1_;
            }
            §§goto(addr115);
         }
         _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_HGroup1_i(),this._AbstractUIInfolayerComponentSkin_HGroup2_c(),this._AbstractUIInfolayerComponentSkin_HGroup3_i()];
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr73);
         }
         §§goto(addr78);
      }
      
      private function _AbstractUIInfolayerComponentSkin_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.height = 12;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "bottom";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib1_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib2_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib3_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib4_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib5_i()];
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.id = "_AbstractUIInfolayerComponentSkin_HGroup1";
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                           addr119:
                           BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_HGroup1",this._AbstractUIInfolayerComponentSkin_HGroup1);
                        }
                     }
                  }
               }
               addr114:
               this._AbstractUIInfolayerComponentSkin_HGroup1 = _loc1_;
               if(_loc3_)
               {
                  §§goto(addr119);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr114);
         }
         §§goto(addr119);
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.rotation = -90;
            if(!_loc3_)
            {
               _loc1_.width = 12;
               if(_loc2_)
               {
                  _loc1_.height = 12;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr56);
            }
            §§goto(addr51);
         }
         _loc1_.bottom = 0;
         if(!(_loc3_ && _loc3_))
         {
            addr51:
            _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib1";
            if(_loc2_)
            {
               §§goto(addr56);
            }
            addr56:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr68:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr83);
               }
            }
            this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib1 = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr83);
            }
            addr83:
            BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib1",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib1);
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 12;
               if(!_loc3_)
               {
                  _loc1_.bottom = 0;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib2";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc3_)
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
               §§goto(addr89);
            }
         }
         this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib2 = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib2",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib2);
         }
         addr89:
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.includeInLayout = false;
            if(_loc3_)
            {
               _loc1_.visible = false;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.width = 28;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.height = 28;
               if(_loc3_)
               {
               }
               addr72:
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr89);
         }
         _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3";
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr72);
               }
            }
         }
         addr89:
         this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib3 = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr99);
         }
         addr99:
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib3);
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.height = 12;
               if(!_loc3_)
               {
                  _loc1_.bottom = 0;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr88);
               }
            }
            _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib4";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
         }
         this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib4 = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib4",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib4);
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.rotation = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 12;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.height = 12;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.bottom = 0;
               if(!_loc3_)
               {
                  _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib5";
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr83);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr83);
            }
            §§goto(addr93);
         }
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib5",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib5);
         addr83:
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            addr93:
            this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib5 = _loc1_;
            if(_loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.gap = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr93);
               }
               §§goto(addr90);
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_VGroup2_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib9_i(),this._AbstractUIInfolayerComponentSkin_VGroup3_i()];
         if(_loc3_ || _loc3_)
         {
            addr80:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  addr90:
                  _loc1_.document = this;
                  §§goto(addr93);
               }
            }
            addr93:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _AbstractUIInfolayerComponentSkin_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.width = 12;
               if(!_loc2_)
               {
                  _loc1_.gap = 0;
                  if(_loc2_)
                  {
                  }
                  addr68:
                  _loc1_.id = "_AbstractUIInfolayerComponentSkin_VGroup2";
                  if(_loc3_)
                  {
                  }
                  addr90:
                  this._AbstractUIInfolayerComponentSkin_VGroup2 = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr101);
               }
               §§goto(addr95);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr95);
               }
            }
            §§goto(addr90);
         }
         _loc1_.horizontalAlign = "right";
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib6_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib7_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib8_i()];
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr68);
         }
         addr95:
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_VGroup2",this._AbstractUIInfolayerComponentSkin_VGroup2);
         addr101:
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.rotation = -90;
            if(_loc2_)
            {
               _loc1_.width = 12;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib6";
                     if(_loc2_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                        addr83:
                        this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib6 = _loc1_;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr99);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr83);
            }
         }
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib6",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib6);
         addr99:
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.rotation = -90;
            if(!_loc3_)
            {
               _loc1_.width = 28;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.height = 28;
                  if(_loc2_)
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr114);
                  }
               }
               _loc1_.visible = false;
               if(_loc3_ && _loc2_)
               {
               }
               addr71:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr81:
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib7 = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr114);
            }
            BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib7);
            addr114:
            return _loc1_;
         }
         _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7";
         if(_loc2_)
         {
            §§goto(addr71);
         }
         §§goto(addr81);
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.rotation = -90;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.width = 12;
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib8";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr74);
         }
         addr74:
         this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib8 = _loc1_;
         if(_loc3_)
         {
            addr79:
            BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib8",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib8);
         }
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib9_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib9";
                  if(_loc2_)
                  {
                  }
               }
               addr56:
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr73:
                  this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib9 = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib9",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib9);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr56);
               }
            }
            §§goto(addr73);
         }
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.width = 12;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.horizontalAlign = "left";
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  addr110:
                  BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_VGroup3",this._AbstractUIInfolayerComponentSkin_VGroup3);
               }
               _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib10_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib11_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib12_i()];
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "_AbstractUIInfolayerComponentSkin_VGroup3";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this._AbstractUIInfolayerComponentSkin_VGroup3 = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr110);
               }
            }
         }
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.rotation = 90;
            if(!_loc3_)
            {
               _loc1_.width = 12;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr63);
               }
            }
            _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib10";
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr63:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr78);
            }
            this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib10 = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib10",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib10);
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.rotation = 90;
            if(!_loc2_)
            {
               _loc1_.width = 28;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr84:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr89:
                  this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib11 = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr105);
               }
               §§goto(addr99);
            }
         }
         _loc1_.height = 28;
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            addr99:
            BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib11);
            addr105:
            return _loc1_;
         }
         _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
         }
         §§goto(addr89);
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib12_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.rotation = 90;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.width = 12;
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib12";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  addr78:
                  this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib12 = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr94);
               }
            }
            BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib12",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib12);
            addr94:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_)
         {
         }
         §§goto(addr78);
      }
      
      private function _AbstractUIInfolayerComponentSkin_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.height = 12;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib13_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib14_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib15_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib16_i(),this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib17_i()];
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.id = "_AbstractUIInfolayerComponentSkin_HGroup3";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr93:
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr108);
            }
            §§goto(addr103);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
            §§goto(addr93);
         }
         addr103:
         this._AbstractUIInfolayerComponentSkin_HGroup3 = _loc1_;
         if(_loc2_)
         {
            §§goto(addr108);
         }
         addr108:
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_HGroup3",this._AbstractUIInfolayerComponentSkin_HGroup3);
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib13_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.rotation = 180;
            if(_loc3_)
            {
               _loc1_.width = 12;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.height = 12;
                  if(_loc3_)
                  {
                     _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib13";
                     if(_loc3_ || _loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                        addr84:
                        this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib13 = _loc1_;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr84);
                  }
               }
               BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib13",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib13);
            }
         }
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib14_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.rotation = 180;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.height = 12;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib14";
                     if(_loc2_)
                     {
                     }
                     addr79:
                     this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib14 = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr90);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr90:
                  return _loc1_;
               }
               §§goto(addr79);
            }
            BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib14",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib14);
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
         }
         §§goto(addr79);
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib15_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.rotation = 180;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 28;
               if(!_loc2_)
               {
                  _loc1_.height = 28;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr72);
               }
               §§goto(addr57);
            }
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.includeInLayout = false;
               if(_loc3_)
               {
                  addr57:
                  _loc1_.visible = false;
                  if(!_loc2_)
                  {
                     _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15";
                     if(_loc3_ || Boolean(this))
                     {
                        addr72:
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           §§goto(addr99);
                        }
                        this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib15 = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr72);
         }
         addr99:
         BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib15);
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib16_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.rotation = 180;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.height = 12;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.bottom = 0;
                     if(!_loc2_)
                     {
                        _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib16";
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr95);
                  }
               }
               addr89:
               BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib16",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib16);
               §§goto(addr95);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr95);
         }
         this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib16 = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib17_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.rotation = 90;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.width = 12;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.height = 12;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr84:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr89:
                     this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib17 = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib17",this._AbstractUIInfolayerComponentSkin_BriskImageDynaLib17);
               }
            }
            _loc1_.id = "_AbstractUIInfolayerComponentSkin_BriskImageDynaLib17";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr84);
         }
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_VGroup4_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc2_)
            {
            }
            addr102:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr119:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr134);
               }
            }
            §§goto(addr129);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.paddingTop = 8;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingLeft = 8;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.paddingRight = 8;
                  if(!_loc3_)
                  {
                     _loc1_.paddingBottom = 13;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_HGroup4_i(),this._AbstractUIInfolayerComponentSkin_HeaderComponent1_i(),this._AbstractUIInfolayerComponentSkin_Group1_i()];
                        if(_loc2_)
                        {
                           _loc1_.id = "_AbstractUIInfolayerComponentSkin_VGroup4";
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           addr129:
                           this._AbstractUIInfolayerComponentSkin_VGroup4 = _loc1_;
                           if(_loc2_)
                           {
                              §§goto(addr134);
                           }
                           addr134:
                           BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_VGroup4",this._AbstractUIInfolayerComponentSkin_VGroup4);
                           return _loc1_;
                        }
                        §§goto(addr102);
                     }
                  }
               }
            }
         }
         §§goto(addr119);
      }
      
      private function _AbstractUIInfolayerComponentSkin_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && Boolean(this))
               {
               }
               addr53:
               _loc1_.id = "_AbstractUIInfolayerComponentSkin_HGroup4";
               if(!_loc3_)
               {
                  addr58:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this._AbstractUIInfolayerComponentSkin_HGroup4 = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"_AbstractUIInfolayerComponentSkin_HGroup4",this._AbstractUIInfolayerComponentSkin_HGroup4);
            }
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._AbstractUIInfolayerComponentSkin_LocaLabel1_i()];
         if(!_loc3_)
         {
            §§goto(addr53);
         }
         §§goto(addr58);
      }
      
      private function _AbstractUIInfolayerComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.includeInLayout = false;
               if(!_loc2_)
               {
                  _loc1_.maxWidth = 120;
                  if(_loc3_)
                  {
                     _loc1_.styleName = "expansionBlue";
                     if(_loc3_)
                     {
                        _loc1_.percentHeight = 100;
                        if(_loc2_)
                        {
                        }
                     }
                     addr84:
                     this.topInformation = _loc1_;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        addr94:
                        BindingManager.executeBindings(this,"topInformation",this.topInformation);
                     }
                     §§goto(addr100);
                  }
               }
               _loc1_.id = "topInformation";
               if(_loc3_ || Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               addr100:
               return _loc1_;
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr84);
         }
         §§goto(addr94);
      }
      
      private function _AbstractUIInfolayerComponentSkin_HeaderComponent1_i() : HeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HeaderComponent = new HeaderComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.id = "header";
                  if(!(_loc3_ && Boolean(this)))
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
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr89);
            }
         }
         this.header = _loc1_;
         if(_loc2_ || _loc3_)
         {
            BindingManager.executeBindings(this,"header",this.header);
         }
         addr89:
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.id = "contentGroup";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                        }
                        §§goto(addr89);
                     }
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || _loc2_)
            {
               addr73:
               this.contentGroup = _loc1_;
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
         addr89:
         return _loc1_;
      }
      
      private function _AbstractUIInfolayerComponentSkin_BriskImageDynaLib18_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.left = -5;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_info";
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.dynaLibName = "gui_infield_gui_infolayer";
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "headerIcon";
            if(!_loc2_)
            {
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
               this.headerIcon = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr89);
            }
            addr89:
            BindingManager.executeBindings(this,"headerIcon",this.headerIcon);
            return _loc1_;
         }
         §§goto(addr62);
      }
      
      private function _AbstractUIInfolayerComponentSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc1_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc1_)
                  {
                     §§push(0);
                     if(_loc3_ || _loc1_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                        {
                           return briskCorner;
                        },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib1.briskDynaVo");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_)
                              {
                                 §§push(1);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                    {
                                       return briskOuterMiddle;
                                    },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib2.briskDynaVo");
                                    if(!_loc2_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    §§goto(addr595);
                                 }
                                 addr357:
                                 §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                 {
                                    return briskIndicator;
                                 },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11.briskDynaVo");
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc3_ || _loc1_)
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_ || _loc1_)
                                       {
                                          addr387:
                                          §§push(11);
                                          if(_loc3_ || _loc3_)
                                          {
                                             addr395:
                                             §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                             {
                                                return briskOuterMiddle;
                                             },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib12.briskDynaVo");
                                             if(_loc3_ || _loc2_)
                                             {
                                                addr409:
                                                §§push(§§newactivation());
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   addr417:
                                                   §§push(§§pop().§§slot[1]);
                                                   if(_loc3_)
                                                   {
                                                      addr420:
                                                      §§push(12);
                                                      if(!_loc2_)
                                                      {
                                                         addr423:
                                                         §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                                         {
                                                            return briskCorner;
                                                         },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib13.briskDynaVo");
                                                         if(!_loc2_)
                                                         {
                                                            addr432:
                                                            §§push(§§newactivation());
                                                            if(_loc3_ || _loc1_)
                                                            {
                                                               §§push(§§pop().§§slot[1]);
                                                               if(!(_loc2_ && _loc3_))
                                                               {
                                                                  addr448:
                                                                  §§push(13);
                                                                  if(_loc2_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            addr582:
                                                            §§push(§§pop().§§slot[1]);
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            §§goto(addr595);
                                                         }
                                                         addr493:
                                                         §§push(§§newactivation());
                                                         if(!(_loc2_ && _loc3_))
                                                         {
                                                            §§push(§§pop().§§slot[1]);
                                                            if(_loc2_ && _loc3_)
                                                            {
                                                            }
                                                            addr555:
                                                            §§push(17);
                                                            if(!_loc2_)
                                                            {
                                                               §§pop()[§§pop()] = new Binding(this,function():Boolean
                                                               {
                                                                  return topInformation.includeInLayout + "}";
                                                               },null,"_AbstractUIInfolayerComponentSkin_HGroup4.includeInLayout");
                                                               if(_loc3_)
                                                               {
                                                               }
                                                               §§goto(addr595);
                                                            }
                                                            addr586:
                                                            §§pop()[§§pop()] = new Binding(this,function():Number
                                                            {
                                                               return header.y + header.height / 2 - headerIcon.height / 1.5;
                                                            },null,"headerIcon.y");
                                                            §§goto(addr595);
                                                         }
                                                      }
                                                      addr479:
                                                      §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                                      {
                                                         return briskIndicator;
                                                      },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15.briskDynaVo");
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§goto(addr493);
                                                      }
                                                      §§goto(addr595);
                                                   }
                                                   §§push(15);
                                                   if(!_loc2_)
                                                   {
                                                      §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                                      {
                                                         return briskOuterMiddle;
                                                      },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib16.briskDynaVo");
                                                      if(_loc3_)
                                                      {
                                                         addr521:
                                                         §§push(§§newactivation());
                                                         if(_loc3_)
                                                         {
                                                            §§goto(addr524);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr586);
                                                }
                                                addr468:
                                                §§push(§§pop().§§slot[1]);
                                                if(_loc3_ || Boolean(this))
                                                {
                                                }
                                                §§goto(addr555);
                                             }
                                          }
                                          addr451:
                                          §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                          {
                                             return briskOuterMiddle;
                                          },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib14.briskDynaVo");
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             addr465:
                                             §§push(§§newactivation());
                                             if(!_loc2_)
                                             {
                                                §§goto(addr468);
                                             }
                                             addr524:
                                             §§push(§§pop().§§slot[1]);
                                             if(!_loc2_)
                                             {
                                                addr527:
                                                §§push(16);
                                                if(!(_loc2_ && _loc1_))
                                                {
                                                   addr535:
                                                   §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                                   {
                                                      return briskCorner;
                                                   },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib17.briskDynaVo");
                                                   if(_loc2_)
                                                   {
                                                   }
                                                }
                                             }
                                             §§goto(addr595);
                                          }
                                       }
                                       addr476:
                                       §§push(14);
                                       if(!_loc2_)
                                       {
                                          §§goto(addr479);
                                       }
                                       §§goto(addr555);
                                    }
                                    §§goto(addr595);
                                 }
                                 §§push(§§newactivation());
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§goto(addr582);
                                 }
                                 §§goto(addr595);
                              }
                              addr159:
                              §§push(4);
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                 {
                                    return briskCorner;
                                 },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib5.briskDynaVo");
                                 if(_loc3_)
                                 {
                                    addr176:
                                    §§push(§§newactivation());
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§push(5);
                                          if(_loc3_)
                                          {
                                             §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                             {
                                                return briskOuterMiddle;
                                             },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib6.briskDynaVo");
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§push(§§newactivation());
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   §§push(§§pop().§§slot[1]);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(6);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                                         {
                                                            return briskIndicator;
                                                         },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7.briskDynaVo");
                                                         if(!_loc2_)
                                                         {
                                                            §§push(§§newactivation());
                                                            if(!(_loc2_ && _loc1_))
                                                            {
                                                               §§push(§§pop().§§slot[1]);
                                                               if(_loc3_ || _loc3_)
                                                               {
                                                                  §§push(7);
                                                                  if(_loc2_ && _loc2_)
                                                                  {
                                                                  }
                                                                  §§goto(addr423);
                                                               }
                                                               §§goto(addr527);
                                                            }
                                                         }
                                                         §§goto(addr432);
                                                      }
                                                      §§goto(addr395);
                                                   }
                                                   §§goto(addr448);
                                                }
                                             }
                                             §§goto(addr423);
                                          }
                                          §§goto(addr451);
                                       }
                                       §§goto(addr595);
                                    }
                                    §§goto(addr524);
                                 }
                                 §§goto(addr409);
                              }
                              §§goto(addr555);
                           }
                           addr346:
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_ || _loc1_)
                           {
                              §§push(10);
                              if(!_loc2_)
                              {
                                 §§goto(addr357);
                              }
                              §§goto(addr535);
                           }
                           §§goto(addr420);
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                     {
                        return briskOuterMiddle;
                     },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib8.briskDynaVo");
                     if(!_loc2_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           addr273:
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc2_ && _loc3_))
                           {
                              §§push(8);
                              if(!(_loc2_ && _loc2_))
                              {
                                 addr296:
                                 §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                 {
                                    return briskMiddle;
                                 },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib9.briskDynaVo");
                                 if(!_loc2_)
                                 {
                                    §§push(§§newactivation());
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§push(9);
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                                             {
                                                return briskOuterMiddle;
                                             },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib10.briskDynaVo");
                                             if(!_loc2_)
                                             {
                                                §§push(§§newactivation());
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   §§goto(addr346);
                                                }
                                                §§goto(addr432);
                                             }
                                          }
                                          §§goto(addr423);
                                       }
                                    }
                                    §§goto(addr417);
                                 }
                              }
                              §§goto(addr395);
                           }
                           §§goto(addr476);
                        }
                        §§goto(addr595);
                     }
                     §§goto(addr521);
                  }
                  addr585:
                  §§goto(addr555);
                  §§push(18);
               }
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(2);
                  if(_loc3_ || _loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
                     {
                        return briskIndicator;
                     },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3.briskDynaVo");
                     if(_loc3_ || _loc1_)
                     {
                        §§push(§§newactivation());
                        if(_loc2_)
                        {
                        }
                        §§goto(addr417);
                     }
                     §§goto(addr176);
                  }
                  §§goto(addr357);
               }
               §§goto(addr448);
            }
            §§push(§§newactivation());
            if(!_loc2_)
            {
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr555);
               }
               §§goto(addr585);
            }
            addr595:
            return result;
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || _loc1_)
         {
            §§push(3);
            if(_loc3_ || Boolean(this))
            {
               §§pop()[§§pop()] = new Binding(this,function():BriskDynaVo
               {
                  return briskOuterMiddle;
               },null,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib4.briskDynaVo");
               if(!_loc2_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§goto(addr159);
                     }
                     §§goto(addr420);
                  }
                  §§goto(addr273);
               }
               §§goto(addr465);
            }
            §§goto(addr296);
         }
         §§goto(addr387);
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_BriskImageDynaLib11() : BriskImageDynaLib
      {
         return this._1115019872_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_BriskImageDynaLib11(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1115019872_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1115019872_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11 = param1;
                  if(_loc4_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib11",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_BriskImageDynaLib15() : BriskImageDynaLib
      {
         return this._1115019868_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_BriskImageDynaLib15(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1115019868_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1115019868_AbstractUIInfolayerComponentSkin_BriskImageDynaLib15 = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_BriskImageDynaLib3() : BriskImageDynaLib
      {
         return this._1626599603_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_BriskImageDynaLib3(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1626599603_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._1626599603_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3 = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib3",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_BriskImageDynaLib7() : BriskImageDynaLib
      {
         return this._1626599607_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_BriskImageDynaLib7(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1626599607_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1626599607_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7 = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_BriskImageDynaLib7",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_HGroup1() : HGroup
      {
         return this._1326573433_AbstractUIInfolayerComponentSkin_HGroup1;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_HGroup1(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1326573433_AbstractUIInfolayerComponentSkin_HGroup1;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1326573433_AbstractUIInfolayerComponentSkin_HGroup1 = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_HGroup1",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_HGroup3() : HGroup
      {
         return this._1326573431_AbstractUIInfolayerComponentSkin_HGroup3;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_HGroup3(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1326573431_AbstractUIInfolayerComponentSkin_HGroup3;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_HGroup3",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1326573431_AbstractUIInfolayerComponentSkin_HGroup3 = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_VGroup2() : VGroup
      {
         return this._1786423786_AbstractUIInfolayerComponentSkin_VGroup2;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_VGroup2(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1786423786_AbstractUIInfolayerComponentSkin_VGroup2;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1786423786_AbstractUIInfolayerComponentSkin_VGroup2 = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_VGroup2",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_VGroup3() : VGroup
      {
         return this._1786423785_AbstractUIInfolayerComponentSkin_VGroup3;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_VGroup3(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1786423785_AbstractUIInfolayerComponentSkin_VGroup3;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1786423785_AbstractUIInfolayerComponentSkin_VGroup3 = param1;
                  if(_loc4_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_VGroup3",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get _AbstractUIInfolayerComponentSkin_VGroup4() : VGroup
      {
         return this._1786423784_AbstractUIInfolayerComponentSkin_VGroup4;
      }
      
      public function set _AbstractUIInfolayerComponentSkin_VGroup4(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1786423784_AbstractUIInfolayerComponentSkin_VGroup4;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1786423784_AbstractUIInfolayerComponentSkin_VGroup4 = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_AbstractUIInfolayerComponentSkin_VGroup4",_loc2_,param1));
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
      public function get backgroundGroup() : VGroup
      {
         return this._1290911217backgroundGroup;
      }
      
      public function set backgroundGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1290911217backgroundGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1290911217backgroundGroup = param1;
                  if(_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundGroup",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._809612678contentGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || _loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : HeaderComponent
      {
         return this._1221270899header;
      }
      
      public function set header(param1:HeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1221270899header = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerIcon() : BriskImageDynaLib
      {
         return this._1977189542headerIcon;
      }
      
      public function set headerIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1977189542headerIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1977189542headerIcon = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerIcon",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get topInformation() : LocaLabel
      {
         return this._104356713topInformation;
      }
      
      public function set topInformation(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._104356713topInformation;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topInformation",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._104356713topInformation = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : AbstractUIInfolayerComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:AbstractUIInfolayerComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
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
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._213507019hostComponent = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr48);
         }
         §§goto(addr54);
      }
   }
}

