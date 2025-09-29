package net.bigpoint.cityrama.view.common.skins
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
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class DynamicImageButtonSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1897129873_DynamicImageButtonSkin_SetProperty1:SetProperty;
      
      private var _1897129872_DynamicImageButtonSkin_SetProperty2:SetProperty;
      
      private var _1897129871_DynamicImageButtonSkin_SetProperty3:SetProperty;
      
      private var _1897129870_DynamicImageButtonSkin_SetProperty4:SetProperty;
      
      private var _117840734runtimeImageContainer:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:DynamicImageButton;
      
      public function DynamicImageButtonSkin()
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
            if(_loc4_ || _loc1_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     §§push(null);
                     if(!_loc3_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc4_)
                        {
                           addr127:
                           §§push(§§newactivation());
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[1] = this._DynamicImageButtonSkin_bindingsSetup();
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                              }
                              addr154:
                              §§pop().§§slot[3] = this;
                              if(_loc4_ || _loc2_)
                              {
                                 addr164:
                                 if(_watcherSetupUtil == null)
                                 {
                                    if(_loc4_ || _loc1_)
                                    {
                                    }
                                    addr424:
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
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(_loc3_ && _loc2_)
                                                      {
                                                         continue loop2;
                                                      }
                                                   }
                                                   §§push(§§newactivation());
                                                   if(_loc4_ || _loc1_)
                                                   {
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(_loc3_ && _loc2_)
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
                              }
                              addr215:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(!(_loc3_ && _loc3_))
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(!_loc3_)
                                 {
                                    this.mxmlContent = [this._DynamicImageButtonSkin_BriskImageDynaLib1_i()];
                                    if(!_loc3_)
                                    {
                                       addr268:
                                       this.currentState = "up";
                                       if(_loc4_ || Boolean(this))
                                       {
                                          addr278:
                                          var _loc2_:*;
                                          this._DynamicImageButtonSkin_SetProperty4 = _loc2_ = SetProperty(new SetProperty().initializeFromObject({
                                             "target":"runtimeImageContainer",
                                             "name":"dynaBmpSourceName",
                                             "value":undefined
                                          }));
                                          states = [new State({
                                             "name":"up",
                                             "overrides":[this._DynamicImageButtonSkin_SetProperty1 = SetProperty(new SetProperty().initializeFromObject({
                                                "target":"runtimeImageContainer",
                                                "name":"dynaBmpSourceName",
                                                "value":undefined
                                             }))]
                                          }),new State({
                                             "name":"over",
                                             "overrides":[this._DynamicImageButtonSkin_SetProperty2 = SetProperty(new SetProperty().initializeFromObject({
                                                "target":"runtimeImageContainer",
                                                "name":"dynaBmpSourceName",
                                                "value":undefined
                                             }))]
                                          }),new State({
                                             "name":"down",
                                             "overrides":[this._DynamicImageButtonSkin_SetProperty3 = SetProperty(new SetProperty().initializeFromObject({
                                                "target":"runtimeImageContainer",
                                                "name":"dynaBmpSourceName",
                                                "value":undefined
                                             }))]
                                          }),new State({
                                             "name":"disabled",
                                             "overrides":[_loc2_]
                                          })];
                                          if(!_loc3_)
                                          {
                                             addr383:
                                             BindingManager.executeBindings(this,"_DynamicImageButtonSkin_SetProperty1",this._DynamicImageButtonSkin_SetProperty1);
                                             if(_loc4_)
                                             {
                                             }
                                             addr399:
                                             BindingManager.executeBindings(this,"_DynamicImageButtonSkin_SetProperty3",this._DynamicImageButtonSkin_SetProperty3);
                                             if(_loc3_ && _loc1_)
                                             {
                                             }
                                          }
                                       }
                                       addr420:
                                       §§push(§§newactivation());
                                    }
                                    §§goto(addr424);
                                 }
                                 addr391:
                                 BindingManager.executeBindings(this,"_DynamicImageButtonSkin_SetProperty2",this._DynamicImageButtonSkin_SetProperty2);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr399);
                                 }
                              }
                              BindingManager.executeBindings(this,"_DynamicImageButtonSkin_SetProperty4",this._DynamicImageButtonSkin_SetProperty4);
                              if(!_loc3_)
                              {
                                 §§goto(addr420);
                              }
                              §§goto(addr424);
                           }
                           addr189:
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§pop().§§slot[5]["init"](null);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr399);
                           }
                        }
                        addr204:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return DynamicImageButtonSkin[param1];
                        },bindings,watchers);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr215);
                     }
                  }
                  §§pop().§§slot[2] = [];
                  if(_loc4_)
                  {
                     addr146:
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc1_))
                     {
                        §§goto(addr154);
                     }
                     addr182:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_DynamicImageButtonSkinWatcherSetupUtil");
                     if(!_loc3_)
                     {
                        §§goto(addr189);
                     }
                     §§goto(addr383);
                  }
                  §§goto(addr268);
               }
               addr174:
               §§push(§§newactivation());
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr182);
               }
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc3_ && _loc1_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc3_)
                        {
                           super();
                           if(_loc4_ || _loc1_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr127);
                                 }
                                 §§goto(addr154);
                              }
                              §§goto(addr204);
                           }
                           §§goto(addr391);
                        }
                        §§goto(addr278);
                     }
                     §§goto(addr174);
                  }
                  §§goto(addr164);
               }
               §§goto(addr146);
            }
            §§goto(addr154);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr424);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            DynamicImageButtonSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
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
               return;
            }
         }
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
      
      private function _DynamicImageButtonSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "runtimeImageContainer";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            this.runtimeImageContainer = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"runtimeImageContainer",this.runtimeImageContainer);
            }
         }
         return _loc1_;
      }
      
      private function _DynamicImageButtonSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc1_)
            {
               §§push(§§newactivation());
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(0);
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("dynaLibName");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"runtimeImageContainer.dynaLibName");
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(§§newactivation());
                           if(_loc2_ || _loc1_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(!_loc3_)
                              {
                                 §§push(1);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§pop()[§§pop()] = new Binding(this,function():*
                                    {
                                       return getStyle("upImage");
                                    },null,"_DynamicImageButtonSkin_SetProperty1.value");
                                    if(_loc2_ || _loc1_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_ && _loc3_)
                                       {
                                       }
                                       addr179:
                                       §§push(§§pop().§§slot[1]);
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr192);
                                    }
                                 }
                              }
                           }
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                              §§push(2);
                              if(_loc2_ || _loc3_)
                              {
                              }
                              addr183:
                              §§pop()[§§pop()] = new Binding(this,function():*
                              {
                                 return getStyle("disabledImage");
                              },null,"_DynamicImageButtonSkin_SetProperty4.value");
                           }
                        }
                        addr136:
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(§§pop().§§slot[1]);
                           if(!(_loc3_ && _loc1_))
                           {
                              §§push(3);
                              if(_loc2_ || _loc2_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():*
                                 {
                                    return getStyle("downImage");
                                 },null,"_DynamicImageButtonSkin_SetProperty3.value");
                                 if(!_loc3_)
                                 {
                                    addr176:
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr183);
                           }
                           addr192:
                           return §§pop();
                        }
                        §§goto(addr179);
                     }
                     §§pop()[§§pop()] = new Binding(this,function():*
                     {
                        return getStyle("overImage");
                     },null,"_DynamicImageButtonSkin_SetProperty2.value");
                     if(_loc2_)
                     {
                        §§goto(addr136);
                     }
                     §§goto(addr176);
                  }
                  §§goto(addr183);
                  §§push(4);
               }
            }
            §§push(§§newactivation());
         }
         §§goto(addr179);
         §§push(§§pop().§§slot[1]);
      }
      
      [Bindable(event="propertyChange")]
      public function get _DynamicImageButtonSkin_SetProperty1() : SetProperty
      {
         return this._1897129873_DynamicImageButtonSkin_SetProperty1;
      }
      
      public function set _DynamicImageButtonSkin_SetProperty1(param1:SetProperty) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1897129873_DynamicImageButtonSkin_SetProperty1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1897129873_DynamicImageButtonSkin_SetProperty1 = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_DynamicImageButtonSkin_SetProperty1",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get _DynamicImageButtonSkin_SetProperty2() : SetProperty
      {
         return this._1897129872_DynamicImageButtonSkin_SetProperty2;
      }
      
      public function set _DynamicImageButtonSkin_SetProperty2(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1897129872_DynamicImageButtonSkin_SetProperty2;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1897129872_DynamicImageButtonSkin_SetProperty2 = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_DynamicImageButtonSkin_SetProperty2",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get _DynamicImageButtonSkin_SetProperty3() : SetProperty
      {
         return this._1897129871_DynamicImageButtonSkin_SetProperty3;
      }
      
      public function set _DynamicImageButtonSkin_SetProperty3(param1:SetProperty) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1897129871_DynamicImageButtonSkin_SetProperty3;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1897129871_DynamicImageButtonSkin_SetProperty3 = param1;
                  if(!(_loc3_ && Boolean(param1)))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_DynamicImageButtonSkin_SetProperty3",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get _DynamicImageButtonSkin_SetProperty4() : SetProperty
      {
         return this._1897129870_DynamicImageButtonSkin_SetProperty4;
      }
      
      public function set _DynamicImageButtonSkin_SetProperty4(param1:SetProperty) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1897129870_DynamicImageButtonSkin_SetProperty4;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1897129870_DynamicImageButtonSkin_SetProperty4 = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_DynamicImageButtonSkin_SetProperty4",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get runtimeImageContainer() : BriskImageDynaLib
      {
         return this._117840734runtimeImageContainer;
      }
      
      public function set runtimeImageContainer(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._117840734runtimeImageContainer;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._117840734runtimeImageContainer = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"runtimeImageContainer",_loc2_,param1));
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
      public function get hostComponent() : DynamicImageButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._213507019hostComponent = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
   }
}

