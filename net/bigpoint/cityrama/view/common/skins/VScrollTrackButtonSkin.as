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
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.VScrollTrackButton;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class VScrollTrackButtonSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _282843249bottomImageContainer:BriskImageDynaLib;
      
      private var _1174468891centerImageContainer:BriskImageDynaLib;
      
      private var _863972891topImageContainer:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:VScrollTrackButton;
      
      public function VScrollTrackButtonSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§push(null);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || _loc3_)
                  {
                     §§push(null);
                     if(_loc4_ || _loc1_)
                     {
                     }
                     addr72:
                     §§pop().§§slot[5] = §§pop();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc4_)
                        {
                           this.mx_internal::_watchers = [];
                           if(!_loc3_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc4_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc4_)
                                 {
                                    super();
                                    if(_loc4_)
                                    {
                                       mx_internal::_document = this;
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§push(§§newactivation());
                                          if(_loc3_)
                                          {
                                          }
                                          addr307:
                                          §§pop().§§slot[4] = 0;
                                          addr310:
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
                                                      if(_loc3_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(_loc4_ || _loc1_)
                                                      {
                                                         §§push(§§pop().§§slot[4]);
                                                         if(_loc4_)
                                                         {
                                                            §§push(uint(§§pop() + 1));
                                                            if(_loc3_ && _loc3_)
                                                            {
                                                               continue loop2;
                                                            }
                                                         }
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
                                                      continue loop1;
                                                   }
                                                   return;
                                                }
                                             }
                                          }
                                       }
                                       addr154:
                                       if(_watcherSetupUtil == null)
                                       {
                                          if(!_loc3_)
                                          {
                                             addr159:
                                             §§push(§§newactivation());
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_VScrollTrackButtonSkinWatcherSetupUtil");
                                                addr167:
                                                if(_loc4_)
                                                {
                                                   addr181:
                                                   §§push(§§newactivation());
                                                   if(!(_loc3_ && Boolean(this)))
                                                   {
                                                      §§pop().§§slot[5]["init"](null);
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                }
                                                addr263:
                                                this.currentState = "up";
                                                if(_loc4_)
                                                {
                                                   addr268:
                                                   states = [new State({
                                                      "name":"up",
                                                      "overrides":[]
                                                   }),new State({
                                                      "name":"over",
                                                      "overrides":[]
                                                   }),new State({
                                                      "name":"down",
                                                      "overrides":[]
                                                   }),new State({
                                                      "name":"disabled",
                                                      "overrides":[]
                                                   })];
                                                   if(_loc3_ && Boolean(this))
                                                   {
                                                   }
                                                   §§goto(addr310);
                                                }
                                             }
                                             §§goto(addr307);
                                          }
                                       }
                                    }
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return VScrollTrackButtonSkin[param1];
                                    },bindings,watchers);
                                    if(_loc3_ && _loc2_)
                                    {
                                    }
                                    §§goto(addr307);
                                 }
                              }
                              §§goto(addr307);
                              §§push(§§newactivation());
                           }
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(!(_loc3_ && _loc2_))
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc4_)
                              {
                              }
                              §§goto(addr263);
                           }
                        }
                     }
                     addr146:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc4_)
                        {
                           §§goto(addr154);
                        }
                     }
                     §§goto(addr307);
                  }
                  §§pop().§§slot[1] = this._VScrollTrackButtonSkin_bindingsSetup();
                  if(_loc4_ || _loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        addr136:
                        §§pop().§§slot[2] = [];
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr146);
                        }
                        §§goto(addr307);
                     }
                     §§goto(addr167);
                  }
                  §§goto(addr181);
               }
               this.mxmlContent = [this._VScrollTrackButtonSkin_VGroup1_c()];
               if(_loc4_)
               {
                  §§goto(addr167);
               }
               §§goto(addr268);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr136);
            }
            §§goto(addr159);
         }
         §§goto(addr72);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && VScrollTrackButtonSkin))
         {
            VScrollTrackButtonSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     return;
                  }
               }
               §§goto(addr61);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr61:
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
      
      private function _VScrollTrackButtonSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.gap = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._VScrollTrackButtonSkin_BriskImageDynaLib1_i(),this._VScrollTrackButtonSkin_BriskImageDynaLib2_i(),this._VScrollTrackButtonSkin_BriskImageDynaLib3_i()];
                  if(_loc2_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _VScrollTrackButtonSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.id = "topImageContainer";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.topImageContainer = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
         }
         BindingManager.executeBindings(this,"topImageContainer",this.topImageContainer);
         addr69:
         return _loc1_;
      }
      
      private function _VScrollTrackButtonSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "centerImageContainer";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  this.centerImageContainer = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            BindingManager.executeBindings(this,"centerImageContainer",this.centerImageContainer);
         }
         return _loc1_;
      }
      
      private function _VScrollTrackButtonSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "bottomImageContainer";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         this.bottomImageContainer = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"bottomImageContainer",this.bottomImageContainer);
         return _loc1_;
      }
      
      private function _VScrollTrackButtonSkin_bindingsSetup() : Array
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
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc3_)
                  {
                     §§push(0);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("dynaLibName");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"topImageContainer.dynaLibName");
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§push(§§newactivation());
                           if(_loc3_ && _loc1_)
                           {
                           }
                           addr106:
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                           }
                           addr165:
                           §§push(4);
                           if(_loc3_)
                           {
                           }
                           addr201:
                           §§pop()[§§pop()] = new Binding(this,function():String
                           {
                              var _loc1_:* = getStyle("bottomImage");
                              return _loc1_ == undefined ? null : String(_loc1_);
                           },null,"bottomImageContainer.dynaBmpSourceName");
                           §§push(§§newactivation());
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("dynaLibName");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"bottomImageContainer.dynaLibName");
                     if(!_loc3_)
                     {
                        addr177:
                        §§push(§§newactivation());
                        if(_loc2_ || _loc2_)
                        {
                           §§goto(addr192);
                        }
                     }
                     §§goto(addr201);
                  }
                  §§push(2);
                  if(!_loc3_)
                  {
                     addr112:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("dynaLibName");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"centerImageContainer.dynaLibName");
                     if(!(_loc3_ && _loc1_))
                     {
                        §§push(§§newactivation());
                        if(_loc2_ || _loc1_)
                        {
                           addr134:
                           §§push(§§pop().§§slot[1]);
                           if(!_loc3_)
                           {
                              addr137:
                              §§push(3);
                              if(!_loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():String
                                 {
                                    var _loc1_:* = getStyle("centerImage");
                                    return _loc1_ == undefined ? null : String(_loc1_);
                                 },null,"centerImageContainer.dynaBmpSourceName");
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr201);
                              }
                           }
                           §§goto(addr200);
                        }
                        §§goto(addr192);
                     }
                     §§goto(addr177);
                  }
                  §§goto(addr201);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc2_ || Boolean(this))
               {
                  §§push(1);
                  if(_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("topImage");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"topImageContainer.dynaBmpSourceName");
                     if(_loc2_)
                     {
                        §§push(§§newactivation());
                        if(_loc2_ || _loc2_)
                        {
                           §§goto(addr106);
                        }
                        §§goto(addr134);
                     }
                     §§goto(addr106);
                  }
                  §§goto(addr112);
               }
               §§goto(addr137);
            }
            §§push(§§newactivation());
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr165);
               }
            }
            §§goto(addr192);
         }
         addr192:
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc2_))
         {
            addr200:
            §§goto(addr201);
            §§push(5);
         }
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomImageContainer() : BriskImageDynaLib
      {
         return this._282843249bottomImageContainer;
      }
      
      public function set bottomImageContainer(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._282843249bottomImageContainer;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr67);
         }
         this._282843249bottomImageContainer = param1;
         if(_loc3_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomImageContainer",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get centerImageContainer() : BriskImageDynaLib
      {
         return this._1174468891centerImageContainer;
      }
      
      public function set centerImageContainer(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1174468891centerImageContainer;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1174468891centerImageContainer = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"centerImageContainer",_loc2_,param1));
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
      public function get topImageContainer() : BriskImageDynaLib
      {
         return this._863972891topImageContainer;
      }
      
      public function set topImageContainer(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._863972891topImageContainer;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._863972891topImageContainer = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topImageContainer",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : VScrollTrackButton
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:VScrollTrackButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr78);
         }
         this._213507019hostComponent = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            addr78:
            return;
         }
         §§goto(addr70);
      }
   }
}

