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
   
   public class QuadToggleButtonSmallSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _QuadToggleButtonSmallSkin_BriskImageDynaLib2:BriskImageDynaLib;
      
      public var _QuadToggleButtonSmallSkin_BriskImageDynaLib3:BriskImageDynaLib;
      
      private var _934236280_QuadToggleButtonSmallSkin_BriskImageDynaLib4:BriskImageDynaLib;
      
      public var _QuadToggleButtonSmallSkin_BriskImageDynaLib5:BriskImageDynaLib;
      
      private var _1355974591_QuadToggleButtonSmallSkin_SetProperty1:SetProperty;
      
      private var _1355974590_QuadToggleButtonSmallSkin_SetProperty2:SetProperty;
      
      private var _1355974589_QuadToggleButtonSmallSkin_SetProperty3:SetProperty;
      
      private var _1355974588_QuadToggleButtonSmallSkin_SetProperty4:SetProperty;
      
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
      
      public function QuadToggleButtonSmallSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || _loc3_)
         {
            §§push(null);
            if(!(_loc4_ && _loc1_))
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc2_))
                  {
                     §§push(null);
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr71:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc3_ || Boolean(this))
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           if(!(_loc4_ && _loc1_))
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!(_loc4_ && _loc2_))
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc4_ && _loc2_)
                                 {
                                 }
                                 addr718:
                                 BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_SetProperty2",this._QuadToggleButtonSmallSkin_SetProperty2);
                                 if(_loc3_)
                                 {
                                    addr726:
                                    BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_SetProperty3",this._QuadToggleButtonSmallSkin_SetProperty3);
                                    if(_loc4_ && _loc1_)
                                    {
                                    }
                                 }
                                 addr751:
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
                                                if(!_loc4_)
                                                {
                                                   §§push(uint(§§pop() + 1));
                                                   if(_loc4_)
                                                   {
                                                      continue loop2;
                                                   }
                                                }
                                                §§push(§§newactivation());
                                                if(!_loc3_)
                                                {
                                                   continue;
                                                }
                                                §§pop().§§slot[4] = §§pop();
                                                if(_loc3_ || Boolean(this))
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
                              addr203:
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                              }
                              addr748:
                              §§pop().§§slot[4] = 0;
                              §§goto(addr751);
                           }
                           addr739:
                           BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_SetProperty4",this._QuadToggleButtonSmallSkin_SetProperty4);
                           if(_loc3_)
                           {
                              addr747:
                              §§goto(addr748);
                              §§push(§§newactivation());
                           }
                           §§goto(addr751);
                        }
                        super();
                        if(_loc3_)
                        {
                        }
                        addr239:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_)
                        {
                           addr256:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc3_)
                           {
                              addr273:
                              this.mxmlContent = [this._QuadToggleButtonSmallSkin_Group1_i(),this._QuadToggleButtonSmallSkin_BriskImageDynaLib7_i()];
                              if(_loc3_ || _loc3_)
                              {
                              }
                              §§goto(addr726);
                           }
                           §§goto(addr751);
                        }
                        this.currentState = "up";
                        if(!_loc4_)
                        {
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
                                 "value":3
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":3
                              }),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":3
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
                                 "value":3
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":3
                              }),this._QuadToggleButtonSmallSkin_SetProperty1 = SetProperty(new SetProperty().initializeFromObject({
                                 "isBaseValueDataBound":true,
                                 "target":"_QuadToggleButtonSmallSkin_BriskImageDynaLib4",
                                 "name":"dynaBmpSourceName",
                                 "value":undefined
                              })),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":3
                              })]
                           }),new State({
                              "name":"overAndSelected",
                              "stateGroups":["overStates","selectedState"],
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"topGroup",
                                 "name":"top",
                                 "value":3
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":3
                              }),this._QuadToggleButtonSmallSkin_SetProperty2 = SetProperty(new SetProperty().initializeFromObject({
                                 "isBaseValueDataBound":true,
                                 "target":"_QuadToggleButtonSmallSkin_BriskImageDynaLib4",
                                 "name":"dynaBmpSourceName",
                                 "value":undefined
                              })),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":3
                              })]
                           }),new State({
                              "name":"downAndSelected",
                              "stateGroups":["downStates","selectedState"],
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"topGroup",
                                 "name":"top",
                                 "value":3
                              }),new SetProperty().initializeFromObject({
                                 "target":"iconGroup",
                                 "name":"top",
                                 "value":3
                              }),this._QuadToggleButtonSmallSkin_SetProperty3 = SetProperty(new SetProperty().initializeFromObject({
                                 "isBaseValueDataBound":true,
                                 "target":"_QuadToggleButtonSmallSkin_BriskImageDynaLib4",
                                 "name":"dynaBmpSourceName",
                                 "value":undefined
                              })),new SetProperty().initializeFromObject({
                                 "target":"maskImage",
                                 "name":"top",
                                 "value":3
                              })]
                           }),new State({
                              "name":"disabledAndSelected",
                              "stateGroups":["disabledStates","selectedState"],
                              "overrides":[this._QuadToggleButtonSmallSkin_SetProperty4 = SetProperty(new SetProperty().initializeFromObject({
                                 "isBaseValueDataBound":true,
                                 "target":"_QuadToggleButtonSmallSkin_BriskImageDynaLib4",
                                 "name":"dynaBmpSourceName",
                                 "value":undefined
                              }))]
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
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr747);
                     }
                     mx_internal::_document = this;
                     if(_loc3_ || _loc1_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || _loc1_)
                        {
                        }
                        §§goto(addr748);
                     }
                     §§goto(addr751);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr223:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return QuadToggleButtonSmallSkin[param1];
                     },bindings,watchers);
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr239);
                     }
                     §§goto(addr273);
                  }
                  §§goto(addr726);
               }
               BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_SetProperty1",this._QuadToggleButtonSmallSkin_SetProperty1);
               if(!_loc4_)
               {
                  §§goto(addr718);
               }
               §§goto(addr747);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc3_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr71);
                  §§push(null);
               }
               §§goto(addr748);
            }
            §§goto(addr223);
         }
         §§pop().§§slot[1] = this._QuadToggleButtonSmallSkin_bindingsSetup();
         if(_loc3_ || Boolean(this))
         {
            §§push(§§newactivation());
            if(!(_loc4_ && _loc1_))
            {
               §§pop().§§slot[2] = [];
               if(_loc3_ || _loc1_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc2_)
                  {
                     §§pop().§§slot[3] = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr256);
                  }
               }
               if(_watcherSetupUtil == null)
               {
                  if(_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_mainMenu_ui_skins_QuadToggleButtonSmallSkinWatcherSetupUtil");
                        if(_loc3_ || _loc1_)
                        {
                           §§goto(addr203);
                        }
                        §§goto(addr739);
                     }
                  }
                  §§goto(addr747);
               }
               §§goto(addr223);
            }
            §§goto(addr203);
         }
         §§goto(addr718);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            QuadToggleButtonSmallSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr36);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr36);
         }
         addr36:
         this.__moduleFactoryInitialized = true;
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
      
      override protected function stateChanged(param1:String, param2:String, param3:Boolean) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc6_:State = null;
         if(!(_loc10_ && Boolean(param1)))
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
         if(!(_loc10_ && param3))
         {
            TweenMax.killTweensOf(this,true);
            if(_loc9_ || Boolean(param1))
            {
            }
            §§goto(addr163);
         }
         if(_loc4_.stateGroups.indexOf("normalState") != -1)
         {
            if(!_loc10_)
            {
               if(_loc4_.stateGroups.indexOf("overStates") != -1)
               {
                  if(_loc9_ || Boolean(param1))
                  {
                     TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("regularOverColor")});
                     if(_loc10_)
                     {
                     }
                     addr132:
                  }
               }
               else
               {
                  TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("regularColor")});
                  if(!_loc10_)
                  {
                     §§goto(addr132);
                  }
               }
               addr202:
               TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("inactiveColor")});
            }
            else
            {
               addr154:
            }
         }
         else if(_loc4_.stateGroups.indexOf("selectedState") != -1)
         {
            if(_loc9_)
            {
               TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("selectedColor")});
               if(_loc10_)
               {
               }
            }
            §§goto(addr154);
         }
         else if(_loc4_.stateGroups.indexOf("inactiveState") != -1)
         {
            if(!_loc10_)
            {
               §§goto(addr163);
            }
            §§goto(addr181);
         }
         else if(_loc4_.stateGroups.indexOf("blinkingState") != -1)
         {
            if(_loc9_ || Boolean(this))
            {
               §§goto(addr202);
            }
         }
         addr163:
         TweenMax.to(this.blendGroup,0.1,{"tint":this.hostComponent.getStyle("disabledColor")});
         if(_loc9_ || Boolean(param1))
         {
            addr181:
         }
      }
      
      private function handleSizeChanged() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.container.scrollRect = new Rectangle(0,0,this.shadowImage.width,this.shadowImage.height);
         }
      }
      
      private function _QuadToggleButtonSmallSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._QuadToggleButtonSmallSkin_Group2_i(),this._QuadToggleButtonSmallSkin_Group3_i(),this._QuadToggleButtonSmallSkin_Group4_i(),this._QuadToggleButtonSmallSkin_Group5_i(),this._QuadToggleButtonSmallSkin_Group6_i()];
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr56);
         }
         _loc1_.id = "container";
         if(!(_loc3_ && Boolean(this)))
         {
            addr56:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr61:
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr94);
               }
            }
            this.container = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               BindingManager.executeBindings(this,"container",this.container);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _QuadToggleButtonSmallSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._QuadToggleButtonSmallSkin_BriskImageDynaLib1_i()];
            if(_loc3_ || _loc3_)
            {
               _loc1_.id = "shadowGroup";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr92);
                  }
                  this.shadowGroup = _loc1_;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr92);
               }
            }
         }
         BindingManager.executeBindings(this,"shadowGroup",this.shadowGroup);
         addr92:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.addEventListener("sizeChanged",this.__shadowImage_sizeChanged);
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "shadowImage";
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     addr76:
                     BindingManager.executeBindings(this,"shadowImage",this.shadowImage);
                  }
               }
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr76);
            }
            this.shadowImage = _loc1_;
            if(_loc3_)
            {
               §§goto(addr76);
            }
         }
         return _loc1_;
      }
      
      public function __shadowImage_sizeChanged(param1:BriskImageDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleSizeChanged();
         }
      }
      
      private function _QuadToggleButtonSmallSkin_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._QuadToggleButtonSmallSkin_BriskImageDynaLib2_i()];
            if(!_loc2_)
            {
               _loc1_.id = "middleGroup";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr61:
                  this.middleGroup = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr72);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr61);
            }
            §§goto(addr72);
         }
         BindingManager.executeBindings(this,"middleGroup",this.middleGroup);
         addr72:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "_QuadToggleButtonSmallSkin_BriskImageDynaLib2";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  addr63:
                  BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_BriskImageDynaLib2",this._QuadToggleButtonSmallSkin_BriskImageDynaLib2);
               }
            }
            this._QuadToggleButtonSmallSkin_BriskImageDynaLib2 = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr63);
            }
         }
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_Group4_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._QuadToggleButtonSmallSkin_BriskImageDynaLib3_i()];
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "topGroup";
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                        addr90:
                        BindingManager.executeBindings(this,"topGroup",this.topGroup);
                     }
                     addr85:
                     this.topGroup = _loc1_;
                     if(_loc2_)
                     {
                        §§goto(addr90);
                     }
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr85);
         }
         §§goto(addr90);
      }
      
      private function _QuadToggleButtonSmallSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.id = "_QuadToggleButtonSmallSkin_BriskImageDynaLib3";
            if(_loc3_)
            {
            }
            addr59:
            this._QuadToggleButtonSmallSkin_BriskImageDynaLib3 = _loc1_;
            if(!_loc2_)
            {
               addr64:
               BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_BriskImageDynaLib3",this._QuadToggleButtonSmallSkin_BriskImageDynaLib3);
            }
            §§goto(addr70);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr64);
            }
            addr70:
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _QuadToggleButtonSmallSkin_Group5_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = 0;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._QuadToggleButtonSmallSkin_BriskImageDynaLib4_i()];
               if(_loc3_)
               {
                  _loc1_.id = "iconGroup";
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     this.iconGroup = _loc1_;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr87);
         }
         BindingManager.executeBindings(this,"iconGroup",this.iconGroup);
         addr87:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.id = "_QuadToggleButtonSmallSkin_BriskImageDynaLib4";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this._QuadToggleButtonSmallSkin_BriskImageDynaLib4 = _loc1_;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr70);
         }
         BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_BriskImageDynaLib4",this._QuadToggleButtonSmallSkin_BriskImageDynaLib4);
         addr70:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_Group6_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.blendMode = "overlay";
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._QuadToggleButtonSmallSkin_BriskImageDynaLib5_i(),this._QuadToggleButtonSmallSkin_BriskImageDynaLib6_i()];
               if(_loc2_)
               {
               }
               addr56:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr83);
            }
            addr83:
            this.blendGroup = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"blendGroup",this.blendGroup);
            }
            return _loc1_;
         }
         _loc1_.id = "blendGroup";
         if(_loc3_)
         {
         }
         §§goto(addr56);
      }
      
      private function _QuadToggleButtonSmallSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "_QuadToggleButtonSmallSkin_BriskImageDynaLib5";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr58);
            }
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr58);
         }
         addr58:
         this._QuadToggleButtonSmallSkin_BriskImageDynaLib5 = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"_QuadToggleButtonSmallSkin_BriskImageDynaLib5",this._QuadToggleButtonSmallSkin_BriskImageDynaLib5);
         }
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "maskImage";
               if(_loc2_)
               {
               }
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr68);
            }
         }
         this.maskImage = _loc1_;
         if(_loc2_)
         {
            addr68:
            BindingManager.executeBindings(this,"maskImage",this.maskImage);
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.top = -5;
            if(_loc2_)
            {
               _loc1_.right = -5;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.dynaBmpSourceName = "symbol_new_small";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr81:
                  _loc1_.id = "badgeImage";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr108:
                     this.badgeImage = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr108);
                  }
               }
               §§goto(addr119);
            }
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.includeInLayout = false;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.visible = false;
                  if(_loc2_)
                  {
                     §§goto(addr81);
                  }
               }
               §§goto(addr108);
            }
            §§goto(addr81);
         }
         BindingManager.executeBindings(this,"badgeImage",this.badgeImage);
         addr119:
         return _loc1_;
      }
      
      private function _QuadToggleButtonSmallSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || _loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc2_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc3_)
                  {
                     §§push(0);
                     if(_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return shadowImage.width;
                        },null,"container.width");
                        if(_loc2_ || _loc1_)
                        {
                        }
                        addr208:
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(6);
                              if(!_loc3_)
                              {
                                 addr222:
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = hostComponent.getStyle("middleImage");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib2.dynaBmpSourceName");
                                 if(!_loc3_)
                                 {
                                    §§push(§§newactivation());
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc2_ || _loc2_)
                                       {
                                          §§push(7);
                                          if(!(_loc3_ && _loc2_))
                                          {
                                             addr255:
                                             §§pop()[§§pop()] = new Binding(this,function():String
                                             {
                                                var _loc1_:* = hostComponent.getStyle("fileName");
                                                return _loc1_ == undefined ? null : String(_loc1_);
                                             },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib2.dynaSWFFileName");
                                             if(_loc2_)
                                             {
                                                §§push(§§newactivation());
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   addr272:
                                                   §§push(§§pop().§§slot[1]);
                                                   if(_loc2_ || _loc2_)
                                                   {
                                                   }
                                                   §§goto(addr763);
                                                }
                                                §§goto(addr687);
                                             }
                                             addr622:
                                             §§push(§§newactivation());
                                             if(!_loc3_)
                                             {
                                                addr625:
                                                §§push(§§pop().§§slot[1]);
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   addr633:
                                                   §§push(20);
                                                   if(!(_loc3_ && _loc1_))
                                                   {
                                                      addr641:
                                                      §§pop()[§§pop()] = new Binding(this,function():String
                                                      {
                                                         var _loc1_:* = hostComponent.getStyle("fileName");
                                                         return _loc1_ == undefined ? null : String(_loc1_);
                                                      },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib5.dynaSWFFileName");
                                                      if(_loc2_)
                                                      {
                                                         addr650:
                                                         §§push(§§newactivation());
                                                         if(!_loc3_)
                                                         {
                                                            addr653:
                                                            §§push(§§pop().§§slot[1]);
                                                            if(_loc3_ && _loc3_)
                                                            {
                                                            }
                                                            §§goto(addr690);
                                                         }
                                                         §§goto(addr762);
                                                      }
                                                      addr684:
                                                      §§push(§§newactivation());
                                                      if(_loc2_)
                                                      {
                                                      }
                                                      §§goto(addr710);
                                                   }
                                                   addr669:
                                                   §§pop()[§§pop()] = new Binding(this,null,null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib5.mask","maskImage");
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      §§goto(addr684);
                                                   }
                                                   §§goto(addr762);
                                                }
                                                addr661:
                                                §§push(21);
                                                if(!(_loc3_ && Boolean(this)))
                                                {
                                                   §§goto(addr669);
                                                }
                                                §§goto(addr693);
                                             }
                                             addr687:
                                             §§push(§§pop().§§slot[1]);
                                             if(_loc2_)
                                             {
                                                addr690:
                                                §§push(22);
                                                if(!_loc3_)
                                                {
                                                   addr693:
                                                   §§pop()[§§pop()] = new Binding(this,function():String
                                                   {
                                                      var _loc1_:* = hostComponent.getStyle("libraryName");
                                                      return _loc1_ == undefined ? null : String(_loc1_);
                                                   },null,"maskImage.dynaLibName");
                                                   if(_loc2_)
                                                   {
                                                      addr745:
                                                      §§push(§§newactivation());
                                                      if(!(_loc3_ && _loc2_))
                                                      {
                                                         addr710:
                                                         §§push(§§pop().§§slot[1]);
                                                         if(!_loc3_)
                                                         {
                                                            addr713:
                                                            §§push(23);
                                                            if(_loc2_ || Boolean(this))
                                                            {
                                                               addr721:
                                                               §§pop()[§§pop()] = new Binding(this,function():String
                                                               {
                                                                  var _loc1_:* = hostComponent.getStyle("maskImage");
                                                                  return _loc1_ == undefined ? null : String(_loc1_);
                                                               },null,"maskImage.dynaBmpSourceName");
                                                               if(_loc2_)
                                                               {
                                                               }
                                                               addr762:
                                                               §§push(result);
                                                            }
                                                         }
                                                      }
                                                      §§push(§§pop().§§slot[1]);
                                                      if(!(_loc3_ && Boolean(this)))
                                                      {
                                                         §§push(24);
                                                      }
                                                   }
                                                   §§push(§§newactivation());
                                                   if(!(_loc3_ && _loc1_))
                                                   {
                                                      §§goto(addr745);
                                                   }
                                                   §§goto(addr762);
                                                }
                                                §§pop()[§§pop()] = new Binding(this,function():String
                                                {
                                                   var _loc1_:* = hostComponent.getStyle("fileName");
                                                   return _loc1_ == undefined ? null : String(_loc1_);
                                                },null,"maskImage.dynaSWFFileName");
                                                §§goto(addr762);
                                             }
                                             §§goto(addr763);
                                          }
                                          addr575:
                                          §§pop()[§§pop()] = new Binding(this,function():String
                                          {
                                             var _loc1_:* = hostComponent.getStyle("libraryName");
                                             return _loc1_ == undefined ? null : String(_loc1_);
                                          },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib5.dynaLibName");
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr762);
                                       }
                                       addr529:
                                       §§push(17);
                                       if(_loc2_ || Boolean(this))
                                       {
                                       }
                                       §§goto(addr669);
                                    }
                                    addr592:
                                    §§push(§§pop().§§slot[1]);
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr690);
                                 }
                                 addr584:
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr592);
                                 }
                                 §§goto(addr653);
                              }
                              addr537:
                              §§pop()[§§pop()] = new Binding(this,function():String
                              {
                                 var _loc1_:* = hostComponent.getStyle("fileName");
                                 return _loc1_ == undefined ? null : String(_loc1_);
                              },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib4.dynaSWFFileName");
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§goto(addr559);
                                 }
                                 §§goto(addr721);
                              }
                              §§goto(addr622);
                           }
                           addr600:
                           §§push(19);
                           if(_loc2_ || Boolean(this))
                           {
                              addr608:
                              §§pop()[§§pop()] = new Binding(this,function():String
                              {
                                 var _loc1_:* = hostComponent.getStyle("maskImage");
                                 return _loc1_ == undefined ? null : String(_loc1_);
                              },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib5.dynaBmpSourceName");
                              if(_loc2_ || Boolean(this))
                              {
                                 §§goto(addr622);
                              }
                              §§goto(addr693);
                           }
                           §§goto(addr641);
                        }
                        §§push(§§pop().§§slot[1]);
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(13);
                           if(!(_loc3_ && _loc1_))
                           {
                              addr435:
                              §§pop()[§§pop()] = new Binding(this,function():*
                              {
                                 return hostComponent.getStyle("iconSelectedImage");
                              },null,"_QuadToggleButtonSmallSkin_SetProperty1.value");
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc2_)
                                 {
                                 }
                                 addr559:
                                 §§push(§§pop().§§slot[1]);
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§push(18);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§goto(addr575);
                                    }
                                    §§goto(addr721);
                                 }
                                 addr763:
                                 return §§pop();
                              }
                              §§goto(addr745);
                           }
                           §§goto(addr608);
                        }
                        §§goto(addr529);
                     }
                     addr105:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = hostComponent.getStyle("libraryName");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"shadowImage.dynaLibName");
                     if(_loc2_)
                     {
                        §§push(§§newactivation());
                        if(_loc2_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc3_ && _loc2_))
                           {
                              addr125:
                              §§push(3);
                              if(_loc2_ || _loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = hostComponent.getStyle("shadowImage");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"shadowImage.dynaBmpSourceName");
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc2_)
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(!_loc3_)
                                       {
                                          §§push(4);
                                          if(_loc2_)
                                          {
                                             §§pop()[§§pop()] = new Binding(this,function():String
                                             {
                                                var _loc1_:* = hostComponent.getStyle("fileName");
                                                return _loc1_ == undefined ? null : String(_loc1_);
                                             },null,"shadowImage.dynaSWFFileName");
                                             if(_loc2_ || Boolean(this))
                                             {
                                                §§push(§§newactivation());
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   §§push(§§pop().§§slot[1]);
                                                   if(_loc2_ || _loc1_)
                                                   {
                                                      §§push(5);
                                                      if(!(_loc3_ && Boolean(this)))
                                                      {
                                                         §§pop()[§§pop()] = new Binding(this,function():String
                                                         {
                                                            var _loc1_:* = hostComponent.getStyle("libraryName");
                                                            return _loc1_ == undefined ? null : String(_loc1_);
                                                         },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib2.dynaLibName");
                                                         if(!(_loc3_ && _loc1_))
                                                         {
                                                            §§goto(addr208);
                                                         }
                                                         addr348:
                                                         §§push(§§newactivation());
                                                         if(!(_loc3_ && _loc1_))
                                                         {
                                                            §§push(§§pop().§§slot[1]);
                                                            if(_loc2_)
                                                            {
                                                            }
                                                            addr478:
                                                            §§push(15);
                                                            if(!_loc3_)
                                                            {
                                                               addr481:
                                                               §§pop()[§§pop()] = new Binding(this,function():*
                                                               {
                                                                  return hostComponent.getStyle("iconSelectedImage");
                                                               },null,"_QuadToggleButtonSmallSkin_SetProperty3.value");
                                                               if(!_loc3_)
                                                               {
                                                                  addr490:
                                                                  §§push(§§newactivation());
                                                                  if(_loc2_ || _loc1_)
                                                                  {
                                                                     addr498:
                                                                     §§push(§§pop().§§slot[1]);
                                                                     if(_loc2_ || _loc1_)
                                                                     {
                                                                        §§push(16);
                                                                        if(_loc2_)
                                                                        {
                                                                        }
                                                                        §§goto(addr669);
                                                                     }
                                                                     §§goto(addr713);
                                                                  }
                                                                  §§goto(addr592);
                                                               }
                                                            }
                                                            §§pop()[§§pop()] = new Binding(this,function():*
                                                            {
                                                               return hostComponent.getStyle("iconSelectedImage");
                                                            },null,"_QuadToggleButtonSmallSkin_SetProperty4.value");
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               addr523:
                                                               §§push(§§newactivation());
                                                               if(_loc2_)
                                                               {
                                                               }
                                                               §§goto(addr653);
                                                            }
                                                            §§goto(addr650);
                                                         }
                                                         addr386:
                                                         §§push(§§pop().§§slot[1]);
                                                         if(!(_loc3_ && _loc3_))
                                                         {
                                                            §§push(12);
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§pop()[§§pop()] = new Binding(this,function():String
                                                               {
                                                                  var _loc1_:* = hostComponent.getStyle("iconImage");
                                                                  return _loc1_ == undefined ? null : String(_loc1_);
                                                               },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib4.dynaBmpSourceName");
                                                               if(!_loc3_)
                                                               {
                                                                  §§push(§§newactivation());
                                                                  if(!(_loc3_ && _loc1_))
                                                                  {
                                                                     §§goto(addr208);
                                                                  }
                                                                  §§goto(addr498);
                                                               }
                                                               §§goto(addr584);
                                                            }
                                                            §§goto(addr641);
                                                         }
                                                         §§goto(addr713);
                                                      }
                                                      §§goto(addr255);
                                                   }
                                                   §§push(11);
                                                   if(!_loc3_)
                                                   {
                                                      §§pop()[§§pop()] = new Binding(this,function():String
                                                      {
                                                         var _loc1_:* = hostComponent.getStyle("libraryName");
                                                         return _loc1_ == undefined ? null : String(_loc1_);
                                                      },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib4.dynaLibName");
                                                      if(_loc2_)
                                                      {
                                                      }
                                                      §§goto(addr641);
                                                   }
                                                   §§goto(addr537);
                                                }
                                                §§goto(addr687);
                                             }
                                          }
                                          §§goto(addr721);
                                       }
                                       §§goto(addr633);
                                    }
                                 }
                                 §§goto(addr745);
                              }
                              §§goto(addr222);
                           }
                        }
                        §§goto(addr272);
                     }
                     addr378:
                     §§push(§§newactivation());
                     if(_loc2_ || _loc3_)
                     {
                        §§goto(addr386);
                     }
                     addr470:
                     §§push(§§pop().§§slot[1]);
                     if(!(_loc3_ && _loc1_))
                     {
                        §§goto(addr478);
                     }
                     §§goto(addr713);
                  }
                  §§push(8);
                  if(_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = hostComponent.getStyle("libraryName");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib3.dynaLibName");
                     if(_loc2_ || _loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc2_)
                        {
                           addr300:
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(9);
                              if(_loc2_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = hostComponent.getStyle("topImage");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib3.dynaBmpSourceName");
                                 if(_loc2_)
                                 {
                                    §§push(§§newactivation());
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_ && _loc2_)
                                       {
                                       }
                                       §§goto(addr661);
                                    }
                                    §§goto(addr208);
                                 }
                                 §§goto(addr490);
                              }
                              §§goto(addr481);
                           }
                           §§push(10);
                           if(_loc2_ || _loc2_)
                           {
                              §§pop()[§§pop()] = new Binding(this,function():String
                              {
                                 var _loc1_:* = hostComponent.getStyle("fileName");
                                 return _loc1_ == undefined ? null : String(_loc1_);
                              },null,"_QuadToggleButtonSmallSkin_BriskImageDynaLib3.dynaSWFFileName");
                              if(_loc2_)
                              {
                                 §§goto(addr348);
                              }
                              §§goto(addr255);
                           }
                           §§goto(addr641);
                        }
                        §§goto(addr470);
                     }
                     §§goto(addr378);
                  }
                  §§goto(addr690);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc2_)
               {
                  §§push(14);
                  if(_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():*
                     {
                        return hostComponent.getStyle("iconSelectedImage");
                     },null,"_QuadToggleButtonSmallSkin_SetProperty2.value");
                     if(!_loc3_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc1_))
                        {
                           §§goto(addr378);
                        }
                        §§goto(addr625);
                     }
                     §§goto(addr523);
                  }
                  §§goto(addr478);
               }
               §§goto(addr600);
            }
            §§push(§§newactivation());
            if(_loc2_)
            {
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && _loc1_))
               {
                  §§push(1);
                  if(_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return shadowImage.height;
                     },null,"container.height");
                     if(_loc2_)
                     {
                        §§push(§§newactivation());
                        if(_loc2_ || _loc2_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                              §§push(2);
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr105);
                              }
                              §§goto(addr633);
                           }
                           §§goto(addr125);
                        }
                     }
                     §§goto(addr105);
                  }
                  §§goto(addr435);
               }
               §§goto(addr690);
            }
            §§goto(addr300);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§goto(addr529);
         }
         §§goto(addr713);
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSmallSkin_BriskImageDynaLib4() : BriskImageDynaLib
      {
         return this._934236280_QuadToggleButtonSmallSkin_BriskImageDynaLib4;
      }
      
      public function set _QuadToggleButtonSmallSkin_BriskImageDynaLib4(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._934236280_QuadToggleButtonSmallSkin_BriskImageDynaLib4;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._934236280_QuadToggleButtonSmallSkin_BriskImageDynaLib4 = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSmallSkin_BriskImageDynaLib4",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSmallSkin_SetProperty1() : SetProperty
      {
         return this._1355974591_QuadToggleButtonSmallSkin_SetProperty1;
      }
      
      public function set _QuadToggleButtonSmallSkin_SetProperty1(param1:SetProperty) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1355974591_QuadToggleButtonSmallSkin_SetProperty1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1355974591_QuadToggleButtonSmallSkin_SetProperty1 = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSmallSkin_SetProperty1",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSmallSkin_SetProperty2() : SetProperty
      {
         return this._1355974590_QuadToggleButtonSmallSkin_SetProperty2;
      }
      
      public function set _QuadToggleButtonSmallSkin_SetProperty2(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1355974590_QuadToggleButtonSmallSkin_SetProperty2;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1355974590_QuadToggleButtonSmallSkin_SetProperty2 = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSmallSkin_SetProperty2",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSmallSkin_SetProperty3() : SetProperty
      {
         return this._1355974589_QuadToggleButtonSmallSkin_SetProperty3;
      }
      
      public function set _QuadToggleButtonSmallSkin_SetProperty3(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1355974589_QuadToggleButtonSmallSkin_SetProperty3;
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
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSmallSkin_SetProperty3",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._1355974589_QuadToggleButtonSmallSkin_SetProperty3 = param1;
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get _QuadToggleButtonSmallSkin_SetProperty4() : SetProperty
      {
         return this._1355974588_QuadToggleButtonSmallSkin_SetProperty4;
      }
      
      public function set _QuadToggleButtonSmallSkin_SetProperty4(param1:SetProperty) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1355974588_QuadToggleButtonSmallSkin_SetProperty4;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1355974588_QuadToggleButtonSmallSkin_SetProperty4 = param1;
                  if(_loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_QuadToggleButtonSmallSkin_SetProperty4",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeImage() : BriskImageDynaLib
      {
         return this._1060367224badgeImage;
      }
      
      public function set badgeImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1060367224badgeImage;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1060367224badgeImage = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImage",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get blendGroup() : Group
      {
         return this._1988292782blendGroup;
      }
      
      public function set blendGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1988292782blendGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1988292782blendGroup = param1;
                  if(_loc4_ || Boolean(param1))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendGroup",_loc2_,param1));
         addr73:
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._410956671container = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"container",_loc2_,param1));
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
      public function get iconGroup() : Group
      {
         return this._1412649594iconGroup;
      }
      
      public function set iconGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1412649594iconGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1412649594iconGroup = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"iconGroup",_loc2_,param1));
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
      public function get maskImage() : BriskImageDynaLib
      {
         return this._72342065maskImage;
      }
      
      public function set maskImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._72342065maskImage;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._72342065maskImage = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maskImage",_loc2_,param1));
               }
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
      public function get middleGroup() : Group
      {
         return this._399041002middleGroup;
      }
      
      public function set middleGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._399041002middleGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._399041002middleGroup = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get shadowGroup() : Group
      {
         return this._1585954497shadowGroup;
      }
      
      public function set shadowGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1585954497shadowGroup;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1585954497shadowGroup = param1;
                  if(!_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shadowGroup",_loc2_,param1));
         addr67:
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shadowImage",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1584270309shadowImage = param1;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get topGroup() : Group
      {
         return this._988229078topGroup;
      }
      
      public function set topGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._988229078topGroup;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._988229078topGroup = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topGroup",_loc2_,param1));
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : QuadToggleButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

