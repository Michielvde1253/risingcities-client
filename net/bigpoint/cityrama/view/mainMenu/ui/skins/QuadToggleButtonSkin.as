package net.bigpoint.cityrama.view.mainMenu.ui.skins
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
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskImageDynaLibEvent;
   import net.bigpoint.cityrama.view.mainMenu.ui.components.QuadToggleButton;
   import spark.components.Group;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class QuadToggleButtonSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _QuadToggleButtonSkin_BriskImageDynaLib2:BriskImageDynaLib;
      
      public var _QuadToggleButtonSkin_BriskImageDynaLib3:BriskImageDynaLib;
      
      private var _749892279_QuadToggleButtonSkin_BriskImageDynaLib4:BriskImageDynaLib;
      
      public var _QuadToggleButtonSkin_BriskImageDynaLib5:BriskImageDynaLib;
      
      private var _466548048_QuadToggleButtonSkin_SetProperty1:SetProperty;
      
      private var _466548047_QuadToggleButtonSkin_SetProperty2:SetProperty;
      
      private var _466548046_QuadToggleButtonSkin_SetProperty3:SetProperty;
      
      private var _466548045_QuadToggleButtonSkin_SetProperty4:SetProperty;
      
      private var _1060367224badgeImage:BriskImageDynaLib;
      
      private var _1988292782blendGroup:Group;
      
      private var _410956671container:Group;
      
      private var _1412649594iconGroup:Group;
      
      private var _72342065maskImage:BriskImageDynaLib;
      
      private var _399041002middleGroup:Group;
      
      private var _1585954497shadowGroup:Group;
      
      private var _1584270309shadowImage:BriskImageDynaLib;
      
      private var _988229078topGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:QuadToggleButton;
      
      public function QuadToggleButtonSkin()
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
            if(!_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                     if(_loc3_)
                     {
                     }
                     addr42:
                     §§pop().§§slot[5] = §§pop();
                     if(!_loc3_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc4_)
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc4_ || _loc2_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc4_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc4_)
                                 {
                                 }
                              }
                              addr144:
                              §§push(§§newactivation());
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 addr152:
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_mainMenu_ui_skins_QuadToggleButtonSkinWatcherSetupUtil");
                                 if(_loc4_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                       §§pop().§§slot[5]["init"](null);
                                       if(!_loc3_)
                                       {
                                          addr174:
                                          _watcherSetupUtil.setup(this,function(param1:String):*
                                          {
                                             return target[param1];
                                          },function(param1:String):*
                                          {
                                             return QuadToggleButtonSkin[param1];
                                          },bindings,watchers);
                                          if(_loc3_ && _loc2_)
                                          {
                                          }
                                          addr234:
                                          this.mxmlContent = [this._QuadToggleButtonSkin_Group1_i(),this._QuadToggleButtonSkin_BriskImageDynaLib7_i()];
                                          if(_loc3_ && _loc3_)
                                          {
                                          }
                                          addr676:
                                          BindingManager.executeBindings(this,"_QuadToggleButtonSkin_SetProperty1",this._QuadToggleButtonSkin_SetProperty1);
                                          if(_loc4_ || _loc2_)
                                          {
                                             addr689:
                                             BindingManager.executeBindings(this,"_QuadToggleButtonSkin_SetProperty2",this._QuadToggleButtonSkin_SetProperty2);
                                             if(_loc3_ && _loc2_)
                                             {
                                             }
                                             addr723:
                                             §§push(§§newactivation());
                                          }
                                          BindingManager.executeBindings(this,"_QuadToggleButtonSkin_SetProperty3",this._QuadToggleButtonSkin_SetProperty3);
                                          if(_loc4_ || _loc3_)
                                          {
                                             addr715:
                                             BindingManager.executeBindings(this,"_QuadToggleButtonSkin_SetProperty4",this._QuadToggleButtonSkin_SetProperty4);
                                             if(!_loc3_)
                                             {
                                                §§goto(addr723);
                                             }
                                          }
                                       }
                                    }
                                 }
                              }
                              addr724:
                              §§pop().§§slot[4] = 0;
                           }
                           super();
                           if(_loc4_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_ && _loc1_)
                                 {
                                 }
                                 §§goto(addr724);
                              }
                           }
                        }
                        addr248:
                        this.currentState = "up";
                        if(!(_loc3_ && _loc1_))
                        {
                           var _loc2_:*;
                           this._QuadToggleButtonSkin_SetProperty4 = _loc2_ = SetProperty(new SetProperty().initializeFromObject({
                              "isBaseValueDataBound":true,
                              "target":"_QuadToggleButtonSkin_BriskImageDynaLib4",
                              "name":"dynaBmpSourceName",
                              "value":undefined
                           }));
                           states = [new State({
                              "name":"up",
                              "stateGroups":["upStates","normalState"],
                              "overrides":[]
                           }),new State({
                              "name":"over",
                              "stateGroups":["overStates","normalState"],
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"topGroup",
                                 "name":"top",
                                 "value":0
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":0
                              }),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":0
                              })]
                           }),new State({
                              "name":"down",
                              "stateGroups":["normalState","downStates"],
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"topGroup",
                                 "name":"top",
                                 "value":6
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":6
                              }),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":6
                              })]
                           }),new State({
                              "name":"disabled",
                              "stateGroups":["disabledStates","normalState"],
                              "overrides":[]
                           }),new State({
                              "name":"upAndSelected",
                              "stateGroups":["upStates","selectedState"],
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"topGroup",
                                 "name":"top",
                                 "value":6
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":6
                              }),this._QuadToggleButtonSkin_SetProperty1 = SetProperty(new SetProperty().initializeFromObject({
                                 "isBaseValueDataBound":true,
                                 "target":"_QuadToggleButtonSkin_BriskImageDynaLib4",
                                 "name":"dynaBmpSourceName",
                                 "value":undefined
                              })),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":6
                              })]
                           }),new State({
                              "name":"overAndSelected",
                              "stateGroups":["overStates","selectedState"],
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"topGroup",
                                 "name":"top",
                                 "value":6
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":6
                              }),this._QuadToggleButtonSkin_SetProperty2 = SetProperty(new SetProperty().initializeFromObject({
                                 "isBaseValueDataBound":true,
                                 "target":"_QuadToggleButtonSkin_BriskImageDynaLib4",
                                 "name":"dynaBmpSourceName",
                                 "value":undefined
                              })),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":6
                              })]
                           }),new State({
                              "name":"downAndSelected",
                              "stateGroups":["downStates","selectedState"],
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"topGroup",
                                 "name":"top",
                                 "value":6
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":6
                              }),this._QuadToggleButtonSkin_SetProperty3 = SetProperty(new SetProperty().initializeFromObject({
                                 "isBaseValueDataBound":true,
                                 "target":"_QuadToggleButtonSkin_BriskImageDynaLib4",
                                 "name":"dynaBmpSourceName",
                                 "value":undefined
                              })),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":6
                              })]
                           }),new State({
                              "name":"disabledAndSelected",
                              "stateGroups":["disabledStates","selectedState"],
                              "overrides":[_loc2_]
                           }),new State({
                              "name":"upAndInactive",
                              "stateGroups":["inactiveState","upStates"],
                              "overrides":[]
                           }),new State({
                              "name":"overAndInactive",
                              "stateGroups":["overStates","inactiveState"],
                              "overrides":[]
                           }),new State({
                              "name":"downAndInactive",
                              "stateGroups":["inactiveState","downStates"],
                              "overrides":[]
                           }),new State({
                              "name":"disabledAndInactive",
                              "stateGroups":["disabledStates","inactiveState"],
                              "overrides":[]
                           }),new State({
                              "name":"upAndBlinking",
                              "stateGroups":["upStates","blinkingState"],
                              "overrides":[]
                           }),new State({
                              "name":"overAndBlinking",
                              "stateGroups":["overStates","blinkingState"],
                              "overrides":[]
                           }),new State({
                              "name":"downAndBlinking",
                              "stateGroups":["downStates","blinkingState"],
                              "overrides":[]
                           }),new State({
                              "name":"disabledAndBlinking",
                              "stateGroups":["disabledStates","blinkingState"],
                              "overrides":[]
                           })];
                           addr258:
                           if(!_loc3_)
                           {
                              §§goto(addr676);
                           }
                           §§goto(addr715);
                        }
                        §§goto(addr676);
                     }
                     addr727:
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
                                 if(!(_loc4_ || _loc3_))
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    §§push(§§pop().§§slot[4]);
                                    if(!_loc3_)
                                    {
                                       §§push(uint(§§pop() + 1));
                                       if(!_loc3_)
                                       {
                                          §§push(§§newactivation());
                                          if(!_loc3_)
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
                  §§pop().§§slot[1] = this._QuadToggleButtonSkin_bindingsSetup();
                  if(!(_loc3_ && _loc3_))
                  {
                     addr103:
                     §§push(§§newactivation());
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                        §§goto(addr689);
                     }
                     §§goto(addr152);
                  }
                  §§goto(addr248);
               }
               mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
               if(_loc4_ || _loc1_)
               {
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(_loc4_ || Boolean(this))
                  {
                     §§goto(addr234);
                  }
                  §§goto(addr258);
               }
               §§goto(addr727);
            }
            §§pop().§§slot[3] = §§pop();
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr42);
                  §§push(null);
               }
               §§goto(addr152);
            }
            §§goto(addr103);
         }
         §§pop().§§slot[3] = this;
         if(!(_loc3_ && _loc3_))
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr144);
               }
            }
         }
         §§goto(addr174);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            QuadToggleButtonSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function stateChanged(param1:String, param2:String, param3:Boolean) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc6_:State = null;
         if(_loc9_ || Boolean(param1))
         {
            super.stateChanged(param1,param2,param3);
         }
         var _loc4_:State = null;
         var _loc5_:State = null;
         for each(_loc6_ in this.states)
         {
            if(_loc6_.name == param2)
            {
               _loc4_ = _loc6_;
               break;
            }
         }
         if(_loc9_ || Boolean(param1))
         {
            TweenMax.killTweensOf(this,true);
            if(_loc9_)
            {
            }
            §§goto(addr163);
         }
         if(_loc4_.stateGroups.indexOf("normalState") != -1)
         {
            if(_loc9_)
            {
               if(_loc4_.stateGroups.indexOf("overStates") != -1)
               {
                  if(!(_loc10_ && Boolean(this)))
                  {
                     TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("regularOverColor")});
                     if(_loc9_ || Boolean(this))
                     {
                     }
                  }
                  else
                  {
                     addr141:
                     TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("selectedColor")});
                     if(_loc10_)
                     {
                     }
                  }
                  §§goto(addr176);
               }
               else
               {
                  TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("regularColor")});
                  if(_loc9_)
                  {
                     addr132:
                  }
               }
               §§goto(addr163);
            }
            §§goto(addr132);
         }
         else if(_loc4_.stateGroups.indexOf("selectedState") != -1)
         {
            if(_loc9_)
            {
               §§goto(addr141);
            }
            §§goto(addr176);
         }
         else if(_loc4_.stateGroups.indexOf("inactiveState") != -1)
         {
            if(!_loc10_)
            {
               §§goto(addr163);
            }
            else
            {
               addr197:
               TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("inactiveColor")});
            }
         }
         else if(_loc4_.stateGroups.indexOf("blinkingState") != -1)
         {
            if(!(_loc10_ && Boolean(this)))
            {
               §§goto(addr197);
            }
         }
         addr163:
         TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("disabledColor")});
         if(_loc9_)
         {
            addr176:
         }
      }
      
      private function handleSizeChanged() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this.container.scrollRect = new Rectangle(0,0,this.shadowImage.width,this.shadowImage.height);
         }
      }
      
      private function _QuadToggleButtonSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._QuadToggleButtonSkin_Group2_i(),this._QuadToggleButtonSkin_Group3_i(),this._QuadToggleButtonSkin_Group4_i(),this._QuadToggleButtonSkin_Group5_i(),this._QuadToggleButtonSkin_Group6_i()];
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr56);
         }
         _loc1_.id = "container";
         if(_loc2_)
         {
            §§goto(addr56);
         }
         addr56:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr83:
               BindingManager.executeBindings(this,"container",this.container);
            }
            §§goto(addr89);
         }
         this.container = _loc1_;
         if(_loc2_)
         {
            §§goto(addr83);
         }
         addr89:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._QuadToggleButtonSkin_BriskImageDynaLib1_i()];
            if(_loc2_)
            {
               _loc1_.id = "shadowGroup";
               if(_loc2_ || _loc2_)
               {
               }
               addr75:
               this.shadowGroup = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr85:
                  BindingManager.executeBindings(this,"shadowGroup",this.shadowGroup);
               }
               §§goto(addr91);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
               }
               addr91:
               return _loc1_;
            }
            §§goto(addr85);
         }
         §§goto(addr75);
      }
      
      private function _QuadToggleButtonSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.addEventListener("sizeChanged",this.__shadowImage_sizeChanged);
            if(_loc3_)
            {
               _loc1_.id = "shadowImage";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               addr76:
               BindingManager.executeBindings(this,"shadowImage",this.shadowImage);
            }
            §§goto(addr82);
         }
         this.shadowImage = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr76);
         }
         addr82:
         return _loc1_;
      }
      
      public function __shadowImage_sizeChanged(param1:BriskImageDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.handleSizeChanged();
         }
      }
      
      private function _QuadToggleButtonSkin_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._QuadToggleButtonSkin_BriskImageDynaLib2_i()];
            if(!_loc2_)
            {
               _loc1_.id = "middleGroup";
               if(!(_loc2_ && _loc2_))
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
               addr71:
               BindingManager.executeBindings(this,"middleGroup",this.middleGroup);
            }
            §§goto(addr77);
         }
         this.middleGroup = _loc1_;
         if(!_loc2_)
         {
            §§goto(addr71);
         }
         addr77:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.id = "_QuadToggleButtonSkin_BriskImageDynaLib2";
            if(_loc2_)
            {
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr64);
            }
         }
         addr59:
         this._QuadToggleButtonSkin_BriskImageDynaLib2 = _loc1_;
         if(_loc3_)
         {
            addr64:
            BindingManager.executeBindings(this,"_QuadToggleButtonSkin_BriskImageDynaLib2",this._QuadToggleButtonSkin_BriskImageDynaLib2);
         }
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._QuadToggleButtonSkin_BriskImageDynaLib3_i()];
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr87);
            }
            _loc1_.id = "topGroup";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr76:
               this.topGroup = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"topGroup",this.topGroup);
               }
            }
            §§goto(addr87);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr76);
         }
         addr87:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.id = "_QuadToggleButtonSkin_BriskImageDynaLib3";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         this._QuadToggleButtonSkin_BriskImageDynaLib3 = _loc1_;
         if(_loc3_)
         {
            §§goto(addr64);
         }
         addr64:
         BindingManager.executeBindings(this,"_QuadToggleButtonSkin_BriskImageDynaLib3",this._QuadToggleButtonSkin_BriskImageDynaLib3);
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._QuadToggleButtonSkin_BriskImageDynaLib4_i()];
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "iconGroup";
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     this.iconGroup = _loc1_;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
            }
            BindingManager.executeBindings(this,"iconGroup",this.iconGroup);
         }
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "_QuadToggleButtonSkin_BriskImageDynaLib4";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
               addr53:
               this._QuadToggleButtonSkin_BriskImageDynaLib4 = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr69);
            }
            BindingManager.executeBindings(this,"_QuadToggleButtonSkin_BriskImageDynaLib4",this._QuadToggleButtonSkin_BriskImageDynaLib4);
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr53);
         }
         addr69:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_Group6_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.blendMode = "overlay";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._QuadToggleButtonSkin_BriskImageDynaLib5_i(),this._QuadToggleButtonSkin_BriskImageDynaLib6_i()];
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "blendGroup";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr94);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr88);
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            addr83:
            this.blendGroup = _loc1_;
            if(!_loc2_)
            {
               addr88:
               BindingManager.executeBindings(this,"blendGroup",this.blendGroup);
               §§goto(addr94);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _QuadToggleButtonSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.id = "_QuadToggleButtonSkin_BriskImageDynaLib5";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr54:
               this._QuadToggleButtonSkin_BriskImageDynaLib5 = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  addr64:
                  BindingManager.executeBindings(this,"_QuadToggleButtonSkin_BriskImageDynaLib5",this._QuadToggleButtonSkin_BriskImageDynaLib5);
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr54);
         }
         §§goto(addr64);
      }
      
      private function _QuadToggleButtonSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.id = "maskImage";
               if(_loc3_)
               {
               }
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr69);
            }
         }
         this.maskImage = _loc1_;
         if(_loc3_ || _loc3_)
         {
            addr69:
            BindingManager.executeBindings(this,"maskImage",this.maskImage);
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = -5;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.right = -5;
               if(!_loc3_)
               {
                  _loc1_.dynaBmpSourceName = "symbol_new_small";
                  if(_loc2_)
                  {
                     _loc1_.dynaLibName = "gui_ui_questSide";
                     if(_loc2_)
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc2_ || _loc2_)
                        {
                        }
                        addr66:
                        _loc1_.id = "badgeImage";
                        if(_loc2_)
                        {
                           addr71:
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                                 _loc1_.document = this;
                                 if(_loc3_ && _loc2_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                     this.badgeImage = _loc1_;
                     if(_loc2_)
                     {
                        BindingManager.executeBindings(this,"badgeImage",this.badgeImage);
                     }
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.visible = false;
         if(!_loc3_)
         {
            §§goto(addr66);
         }
         §§goto(addr71);
      }
      
      private function _QuadToggleButtonSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc1_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return shadowImage.width;
                        },null,"container.width");
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(!_loc2_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(1);
                                 if(!_loc2_)
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():Number
                                    {
                                       return shadowImage.height;
                                    },null,"container.height");
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§push(§§pop().§§slot[1]);
                                          if(_loc2_ && _loc1_)
                                          {
                                          }
                                          addr390:
                                          §§push(12);
                                          if(!(_loc2_ && _loc3_))
                                          {
                                             addr398:
                                             §§pop()[§§pop()] = new Binding(this,function():String
                                             {
                                                var _loc1_:* = hostComponent.getStyle("iconImage");
                                                return _loc1_ == undefined ? null : String(_loc1_);
                                             },null,"_QuadToggleButtonSkin_BriskImageDynaLib4.dynaBmpSourceName");
                                             if(_loc3_)
                                             {
                                                addr407:
                                                §§push(§§newactivation());
                                                if(_loc3_ || _loc2_)
                                                {
                                                   §§push(§§pop().§§slot[1]);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(13);
                                                      if(!(_loc2_ && _loc1_))
                                                      {
                                                         §§pop()[§§pop()] = new Binding(this,function():*
                                                         {
                                                            return hostComponent.getStyle("iconSelectedImage");
                                                         },null,"_QuadToggleButtonSkin_SetProperty1.value");
                                                         if(!_loc2_)
                                                         {
                                                            §§push(§§newactivation());
                                                            if(!(_loc2_ && _loc3_))
                                                            {
                                                               addr443:
                                                               §§push(§§pop().§§slot[1]);
                                                               if(!(_loc2_ && Boolean(this)))
                                                               {
                                                                  §§push(14);
                                                                  if(_loc3_)
                                                                  {
                                                                     §§pop()[§§pop()] = new Binding(this,function():*
                                                                     {
                                                                        return hostComponent.getStyle("iconSelectedImage");
                                                                     },null,"_QuadToggleButtonSkin_SetProperty2.value");
                                                                     if(!(_loc2_ && Boolean(this)))
                                                                     {
                                                                        §§push(§§newactivation());
                                                                        if(_loc3_ || _loc1_)
                                                                        {
                                                                           addr476:
                                                                           §§push(§§pop().§§slot[1]);
                                                                           if(_loc3_ || _loc1_)
                                                                           {
                                                                              §§push(15);
                                                                              if(_loc3_)
                                                                              {
                                                                                 addr487:
                                                                                 §§pop()[§§pop()] = new Binding(this,function():*
                                                                                 {
                                                                                    return hostComponent.getStyle("iconSelectedImage");
                                                                                 },null,"_QuadToggleButtonSkin_SetProperty3.value");
                                                                                 if(!_loc2_)
                                                                                 {
                                                                                    §§push(§§newactivation());
                                                                                    if(!(_loc2_ && Boolean(this)))
                                                                                    {
                                                                                       §§push(§§pop().§§slot[1]);
                                                                                       if(_loc2_ && Boolean(this))
                                                                                       {
                                                                                       }
                                                                                       addr596:
                                                                                       §§push(19);
                                                                                       if(!(_loc2_ && _loc1_))
                                                                                       {
                                                                                          §§pop()[§§pop()] = new Binding(this,function():String
                                                                                          {
                                                                                             var _loc1_:* = hostComponent.getStyle("maskImage");
                                                                                             return _loc1_ == undefined ? null : String(_loc1_);
                                                                                          },null,"_QuadToggleButtonSkin_BriskImageDynaLib5.dynaBmpSourceName");
                                                                                          if(_loc3_)
                                                                                          {
                                                                                             addr613:
                                                                                             §§push(§§newactivation());
                                                                                             if(_loc2_ && _loc2_)
                                                                                             {
                                                                                             }
                                                                                             §§goto(addr759);
                                                                                          }
                                                                                       }
                                                                                       addr632:
                                                                                       §§pop()[§§pop()] = new Binding(this,function():String
                                                                                       {
                                                                                          var _loc1_:* = hostComponent.getStyle("fileName");
                                                                                          return _loc1_ == undefined ? null : String(_loc1_);
                                                                                       },null,"_QuadToggleButtonSkin_BriskImageDynaLib5.dynaSWFFileName");
                                                                                       if(_loc3_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr757);
                                                                                    }
                                                                                    addr621:
                                                                                    §§push(§§pop().§§slot[1]);
                                                                                    if(_loc3_)
                                                                                    {
                                                                                       addr624:
                                                                                       §§push(20);
                                                                                       if(!(_loc2_ && _loc2_))
                                                                                       {
                                                                                          §§goto(addr632);
                                                                                       }
                                                                                    }
                                                                                    addr686:
                                                                                    §§push(22);
                                                                                    if(!_loc2_)
                                                                                    {
                                                                                       §§pop()[§§pop()] = new Binding(this,function():String
                                                                                       {
                                                                                          var _loc1_:* = hostComponent.getStyle("libraryName");
                                                                                          return _loc1_ == undefined ? null : String(_loc1_);
                                                                                       },null,"maskImage.dynaLibName");
                                                                                       if(_loc3_ || Boolean(this))
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr757);
                                                                                    }
                                                                                 }
                                                                              }
                                                                              addr571:
                                                                              §§pop()[§§pop()] = new Binding(this,function():String
                                                                              {
                                                                                 var _loc1_:* = hostComponent.getStyle("libraryName");
                                                                                 return _loc1_ == undefined ? null : String(_loc1_);
                                                                              },null,"_QuadToggleButtonSkin_BriskImageDynaLib5.dynaLibName");
                                                                              if(_loc2_ && Boolean(this))
                                                                              {
                                                                              }
                                                                           }
                                                                           §§push(16);
                                                                           if(!_loc2_)
                                                                           {
                                                                              §§pop()[§§pop()] = new Binding(this,function():*
                                                                              {
                                                                                 return hostComponent.getStyle("iconSelectedImage");
                                                                              },null,"_QuadToggleButtonSkin_SetProperty4.value");
                                                                              if(_loc2_ && _loc1_)
                                                                              {
                                                                              }
                                                                           }
                                                                           §§goto(addr632);
                                                                        }
                                                                        addr560:
                                                                        §§push(§§pop().§§slot[1]);
                                                                        if(_loc3_ || _loc1_)
                                                                        {
                                                                        }
                                                                        §§goto(addr759);
                                                                     }
                                                                     §§push(§§newactivation());
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§push(§§pop().§§slot[1]);
                                                                        if(_loc3_ || Boolean(this))
                                                                        {
                                                                        }
                                                                        §§goto(addr624);
                                                                     }
                                                                  }
                                                               }
                                                               §§push(18);
                                                               if(_loc3_)
                                                               {
                                                                  §§goto(addr571);
                                                               }
                                                               §§goto(addr632);
                                                            }
                                                            addr678:
                                                            §§push(§§pop().§§slot[1]);
                                                            if(!(_loc2_ && Boolean(this)))
                                                            {
                                                               §§goto(addr686);
                                                            }
                                                            §§goto(addr759);
                                                         }
                                                         addr703:
                                                         §§push(§§newactivation());
                                                         if(_loc3_)
                                                         {
                                                         }
                                                      }
                                                      addr655:
                                                      §§pop()[§§pop()] = new Binding(this,null,null,"_QuadToggleButtonSkin_BriskImageDynaLib5.mask","maskImage");
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                      }
                                                      §§goto(addr703);
                                                   }
                                                   §§push(17);
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   §§goto(addr632);
                                                }
                                                addr706:
                                                §§push(§§pop().§§slot[1]);
                                                if(!_loc2_)
                                                {
                                                   §§push(23);
                                                   if(_loc2_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr750);
                                                }
                                                §§goto(addr749);
                                             }
                                             addr585:
                                             §§push(§§newactivation());
                                             if(_loc3_)
                                             {
                                                §§push(§§pop().§§slot[1]);
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§goto(addr596);
                                                }
                                                §§goto(addr686);
                                             }
                                             §§goto(addr621);
                                          }
                                          §§pop()[§§pop()] = new Binding(this,function():String
                                          {
                                             var _loc1_:* = hostComponent.getStyle("fileName");
                                             return _loc1_ == undefined ? null : String(_loc1_);
                                          },null,"_QuadToggleButtonSkin_BriskImageDynaLib4.dynaSWFFileName");
                                          if(!_loc2_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc3_ || _loc2_)
                                             {
                                                §§goto(addr560);
                                             }
                                             §§goto(addr706);
                                          }
                                          addr726:
                                          §§push(§§newactivation());
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             addr759:
                                             §§push(§§pop().§§slot[1]);
                                             if(!(_loc2_ && _loc3_))
                                             {
                                                addr750:
                                                §§pop()[24] = new Binding(this,function():String
                                                {
                                                   var _loc1_:* = hostComponent.getStyle("fileName");
                                                   return _loc1_ == undefined ? null : String(_loc1_);
                                                },null,"maskImage.dynaSWFFileName");
                                                addr757:
                                                §§push(§§newactivation());
                                                addr749:
                                             }
                                             return §§pop();
                                          }
                                       }
                                       addr189:
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_ || _loc3_)
                                       {
                                          addr197:
                                          §§push(5);
                                          if(_loc3_ || Boolean(this))
                                          {
                                             addr205:
                                             §§pop()[§§pop()] = new Binding(this,function():String
                                             {
                                                var _loc1_:* = hostComponent.getStyle("libraryName");
                                                return _loc1_ == undefined ? null : String(_loc1_);
                                             },null,"_QuadToggleButtonSkin_BriskImageDynaLib2.dynaLibName");
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                §§push(§§newactivation());
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§push(§§pop().§§slot[1]);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(6);
                                                      if(!(_loc2_ && _loc2_))
                                                      {
                                                         §§pop()[§§pop()] = new Binding(this,function():String
                                                         {
                                                            var _loc1_:* = hostComponent.getStyle("middleImage");
                                                            return _loc1_ == undefined ? null : String(_loc1_);
                                                         },null,"_QuadToggleButtonSkin_BriskImageDynaLib2.dynaBmpSourceName");
                                                         if(_loc3_ || _loc1_)
                                                         {
                                                            §§push(§§newactivation());
                                                            if(!_loc2_)
                                                            {
                                                               §§push(§§pop().§§slot[1]);
                                                               if(!_loc2_)
                                                               {
                                                                  §§push(7);
                                                                  if(_loc3_)
                                                                  {
                                                                     §§pop()[§§pop()] = new Binding(this,function():String
                                                                     {
                                                                        var _loc1_:* = hostComponent.getStyle("fileName");
                                                                        return _loc1_ == undefined ? null : String(_loc1_);
                                                                     },null,"_QuadToggleButtonSkin_BriskImageDynaLib2.dynaSWFFileName");
                                                                     if(!(_loc2_ && _loc2_))
                                                                     {
                                                                        §§push(§§newactivation());
                                                                        if(_loc3_)
                                                                        {
                                                                           addr278:
                                                                           §§push(§§pop().§§slot[1]);
                                                                           if(!_loc2_)
                                                                           {
                                                                              §§push(8);
                                                                              if(_loc3_ || _loc1_)
                                                                              {
                                                                                 §§pop()[§§pop()] = new Binding(this,function():String
                                                                                 {
                                                                                    var _loc1_:* = hostComponent.getStyle("libraryName");
                                                                                    return _loc1_ == undefined ? null : String(_loc1_);
                                                                                 },null,"_QuadToggleButtonSkin_BriskImageDynaLib3.dynaLibName");
                                                                                 if(_loc3_ || _loc3_)
                                                                                 {
                                                                                    §§push(§§newactivation());
                                                                                    if(_loc2_)
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr613);
                                                                              }
                                                                              addr340:
                                                                              §§pop()[§§pop()] = new Binding(this,function():String
                                                                              {
                                                                                 var _loc1_:* = hostComponent.getStyle("fileName");
                                                                                 return _loc1_ == undefined ? null : String(_loc1_);
                                                                              },null,"_QuadToggleButtonSkin_BriskImageDynaLib3.dynaSWFFileName");
                                                                              if(_loc3_ || _loc1_)
                                                                              {
                                                                                 §§push(§§newactivation());
                                                                                 if(_loc2_)
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr476);
                                                                              }
                                                                              §§goto(addr726);
                                                                           }
                                                                           §§goto(addr613);
                                                                        }
                                                                        §§goto(addr621);
                                                                     }
                                                                     addr331:
                                                                     §§push(§§newactivation());
                                                                     if(_loc3_)
                                                                     {
                                                                        addr334:
                                                                        §§push(§§pop().§§slot[1]);
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                        §§push(11);
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  §§pop()[§§pop()] = new Binding(this,function():String
                                                                  {
                                                                     var _loc1_:* = hostComponent.getStyle("libraryName");
                                                                     return _loc1_ == undefined ? null : String(_loc1_);
                                                                  },null,"_QuadToggleButtonSkin_BriskImageDynaLib4.dynaLibName");
                                                                  addr363:
                                                                  if(!(_loc2_ && _loc2_))
                                                                  {
                                                                     §§push(§§newactivation());
                                                                     if(_loc3_)
                                                                     {
                                                                        §§push(§§pop().§§slot[1]);
                                                                        if(_loc3_)
                                                                        {
                                                                           §§goto(addr390);
                                                                        }
                                                                        §§goto(addr621);
                                                                     }
                                                                     §§goto(addr560);
                                                                  }
                                                               }
                                                               §§push(10);
                                                               if(_loc3_)
                                                               {
                                                                  §§goto(addr340);
                                                               }
                                                               §§goto(addr655);
                                                            }
                                                            §§push(§§pop().§§slot[1]);
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               §§push(9);
                                                               if(!_loc2_)
                                                               {
                                                                  §§pop()[§§pop()] = new Binding(this,function():String
                                                                  {
                                                                     var _loc1_:* = hostComponent.getStyle("topImage");
                                                                     return _loc1_ == undefined ? null : String(_loc1_);
                                                                  },null,"_QuadToggleButtonSkin_BriskImageDynaLib3.dynaBmpSourceName");
                                                                  if(_loc3_ || _loc2_)
                                                                  {
                                                                     §§goto(addr331);
                                                                  }
                                                                  §§goto(addr407);
                                                               }
                                                               §§goto(addr363);
                                                            }
                                                            §§goto(addr624);
                                                         }
                                                         §§goto(addr703);
                                                      }
                                                      §§goto(addr487);
                                                   }
                                                   §§goto(addr596);
                                                }
                                                §§goto(addr443);
                                             }
                                             §§goto(addr585);
                                          }
                                          §§goto(addr750);
                                       }
                                       §§goto(addr476);
                                    }
                                    addr125:
                                    §§push(§§newactivation());
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc2_ && _loc3_)
                                       {
                                       }
                                       §§goto(addr197);
                                    }
                                    §§goto(addr334);
                                 }
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = hostComponent.getStyle("maskImage");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"maskImage.dynaBmpSourceName");
                                 if(_loc3_)
                                 {
                                    §§goto(addr390);
                                 }
                                 §§goto(addr750);
                              }
                              §§push(2);
                              if(_loc3_ || _loc2_)
                              {
                              }
                              §§goto(addr398);
                           }
                        }
                        §§push(§§newactivation());
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr678);
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = hostComponent.getStyle("libraryName");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"shadowImage.dynaLibName");
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr125);
                     }
                  }
                  §§push(3);
                  if(!_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = hostComponent.getStyle("shadowImage");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"shadowImage.dynaBmpSourceName");
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(!_loc2_)
                           {
                              §§push(4);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = hostComponent.getStyle("fileName");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"shadowImage.dynaSWFFileName");
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push(§§newactivation());
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§goto(addr189);
                                    }
                                    addr644:
                                    §§push(§§pop().§§slot[1]);
                                    if(_loc3_)
                                    {
                                       §§push(21);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          §§goto(addr655);
                                       }
                                       §§goto(addr750);
                                    }
                                    §§goto(addr621);
                                 }
                              }
                              §§goto(addr205);
                           }
                           §§goto(addr750);
                        }
                        §§goto(addr278);
                     }
                     §§goto(addr703);
                  }
                  §§goto(addr340);
               }
               §§goto(addr613);
               §§push(§§pop().§§slot[1]);
            }
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§goto(addr644);
            }
            §§goto(addr678);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§goto(addr334);
         }
         §§goto(addr596);
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSkin_BriskImageDynaLib4() : BriskImageDynaLib
      {
         return this._749892279_QuadToggleButtonSkin_BriskImageDynaLib4;
      }
      
      public function set _QuadToggleButtonSkin_BriskImageDynaLib4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._749892279_QuadToggleButtonSkin_BriskImageDynaLib4;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._749892279_QuadToggleButtonSkin_BriskImageDynaLib4 = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSkin_BriskImageDynaLib4",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSkin_SetProperty1() : SetProperty
      {
         return this._466548048_QuadToggleButtonSkin_SetProperty1;
      }
      
      public function set _QuadToggleButtonSkin_SetProperty1(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._466548048_QuadToggleButtonSkin_SetProperty1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSkin_SetProperty1",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._466548048_QuadToggleButtonSkin_SetProperty1 = param1;
         if(!_loc4_)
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
      public function get _QuadToggleButtonSkin_SetProperty2() : SetProperty
      {
         return this._466548047_QuadToggleButtonSkin_SetProperty2;
      }
      
      public function set _QuadToggleButtonSkin_SetProperty2(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._466548047_QuadToggleButtonSkin_SetProperty2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr62);
         }
         this._466548047_QuadToggleButtonSkin_SetProperty2 = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSkin_SetProperty2",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSkin_SetProperty3() : SetProperty
      {
         return this._466548046_QuadToggleButtonSkin_SetProperty3;
      }
      
      public function set _QuadToggleButtonSkin_SetProperty3(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._466548046_QuadToggleButtonSkin_SetProperty3;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._466548046_QuadToggleButtonSkin_SetProperty3 = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSkin_SetProperty3",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSkin_SetProperty4() : SetProperty
      {
         return this._466548045_QuadToggleButtonSkin_SetProperty4;
      }
      
      public function set _QuadToggleButtonSkin_SetProperty4(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._466548045_QuadToggleButtonSkin_SetProperty4;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._466548045_QuadToggleButtonSkin_SetProperty4 = param1;
                  if(!(_loc4_ && _loc3_))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSkin_SetProperty4",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeImage() : BriskImageDynaLib
      {
         return this._1060367224badgeImage;
      }
      
      public function set badgeImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1060367224badgeImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1060367224badgeImage = param1;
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImage",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get blendGroup() : Group
      {
         return this._1988292782blendGroup;
      }
      
      public function set blendGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1988292782blendGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr67);
         }
         this._1988292782blendGroup = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendGroup",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get container() : Group
      {
         return this._410956671container;
      }
      
      public function set container(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._410956671container;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._410956671container = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"container",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get iconGroup() : Group
      {
         return this._1412649594iconGroup;
      }
      
      public function set iconGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1412649594iconGroup;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._1412649594iconGroup = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get maskImage() : BriskImageDynaLib
      {
         return this._72342065maskImage;
      }
      
      public function set maskImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._72342065maskImage;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._72342065maskImage = param1;
                  if(_loc4_ && _loc3_)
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maskImage",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get middleGroup() : Group
      {
         return this._399041002middleGroup;
      }
      
      public function set middleGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._399041002middleGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleGroup",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._399041002middleGroup = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get shadowGroup() : Group
      {
         return this._1585954497shadowGroup;
      }
      
      public function set shadowGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1585954497shadowGroup;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1585954497shadowGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shadowGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get shadowImage() : BriskImageDynaLib
      {
         return this._1584270309shadowImage;
      }
      
      public function set shadowImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1584270309shadowImage;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1584270309shadowImage = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shadowImage",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get topGroup() : Group
      {
         return this._988229078topGroup;
      }
      
      public function set topGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._988229078topGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topGroup",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._988229078topGroup = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr42);
               }
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : QuadToggleButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr63:
      }
   }
}

