package net.bigpoint.cityrama.view.mainMenu.ui.components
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
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Group;
   import spark.components.ToggleButton;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class OptionsGroupComponent extends VGroup implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1599314517subMenueBasement:ToggleButton;
      
      private var _459622175subMenueFullscreen:ToggleButton;
      
      private var _1336135971subMenueMoreOptions:ToggleButton;
      
      private var _583625769subMenueSound:ToggleButton;
      
      private var _573224313subMenueZoom:ToggleButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function OptionsGroupComponent()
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
            if(_loc4_ || _loc1_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  addr116:
                  §§push(§§newactivation());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        addr124:
                        §§pop().§§slot[3] = this;
                        addr176:
                        if(!(_loc3_ && _loc3_))
                        {
                           addr134:
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    addr142:
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_mainMenu_ui_components_OptionsGroupComponentWatcherSetupUtil");
                                    if(_loc3_)
                                    {
                                    }
                                    addr252:
                                    §§push(§§newactivation());
                                 }
                              }
                           }
                        }
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return OptionsGroupComponent[param1];
                        },bindings,watchers);
                        if(_loc3_ && Boolean(this))
                        {
                        }
                        §§goto(addr252);
                     }
                     §§pop().§§slot[5]["init"](null);
                     addr152:
                     if(!(_loc3_ && _loc1_))
                     {
                        §§goto(addr176);
                     }
                  }
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§goto(addr152);
                  }
               }
               addr192:
               mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
               if(!(_loc3_ && _loc1_))
               {
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(_loc4_ || _loc2_)
                  {
                     this.mxmlContent = [this._OptionsGroupComponent_BriskImageDynaLib1_c(),this._OptionsGroupComponent_Group1_c(),this._OptionsGroupComponent_BriskImageDynaLib3_c()];
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr252);
                     }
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
                           if(_loc4_ || _loc3_)
                           {
                              §§push(§§pop().§§slot[4]);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(uint(§§pop() + 1));
                                 if(_loc3_ && Boolean(this))
                                 {
                                    continue loop2;
                                 }
                              }
                              §§push(§§newactivation());
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§pop().§§slot[4] = §§pop();
                                 if(_loc3_ && _loc1_)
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
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc3_ && _loc2_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_ || Boolean(this))
                        {
                           super();
                           if(!_loc3_)
                           {
                              mx_internal::_document = this;
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    §§pop().§§slot[1] = this._OptionsGroupComponent_bindingsSetup();
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr134);
                                 }
                                 §§goto(addr142);
                              }
                              §§goto(addr192);
                           }
                        }
                        §§goto(addr176);
                     }
                     §§goto(addr192);
                  }
                  §§push(§§newactivation());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr116);
                  }
                  §§goto(addr124);
               }
               §§goto(addr142);
            }
            §§goto(addr116);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr192);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            OptionsGroupComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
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
      
      private function _OptionsGroupComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_top";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._OptionsGroupComponent_BriskImageDynaLib2_c(),this._OptionsGroupComponent_VGroup2_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.dynaBmpSourceName = "ui_main_subkategorie_middle";
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && _loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr78);
               }
            }
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.gap = 2;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr91);
               }
               §§goto(addr88);
            }
            §§goto(addr83);
         }
         _loc1_.mxmlContent = [this._OptionsGroupComponent_ToggleButton1_i(),this._OptionsGroupComponent_ToggleButton2_i(),this._OptionsGroupComponent_ToggleButton3_i(),this._OptionsGroupComponent_ToggleButton4_i(),this._OptionsGroupComponent_ToggleButton5_i()];
         if(_loc2_)
         {
            addr83:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr88:
                  _loc1_.document = this;
                  §§goto(addr91);
               }
            }
            §§goto(addr91);
         }
         addr91:
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_ToggleButton1_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "subMenueMoreOptions";
            if(_loc3_ || _loc3_)
            {
               _loc1_.id = "subMenueMoreOptions";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     addr79:
                     BindingManager.executeBindings(this,"subMenueMoreOptions",this.subMenueMoreOptions);
                  }
               }
            }
            this.subMenueMoreOptions = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_ToggleButton2_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "subMenueBasement";
            if(_loc3_)
            {
               _loc1_.id = "subMenueBasement";
               if(!_loc2_)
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
               }
               addr59:
               BindingManager.executeBindings(this,"subMenueBasement",this.subMenueBasement);
            }
            this.subMenueBasement = _loc1_;
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_ToggleButton3_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "subMenueZoom";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "subMenueZoom";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr85);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr79);
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr74:
            this.subMenueZoom = _loc1_;
            if(!_loc2_)
            {
               addr79:
               BindingManager.executeBindings(this,"subMenueZoom",this.subMenueZoom);
            }
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_ToggleButton4_i() : ToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "subMenueFullscreen";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.id = "subMenueFullscreen";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr84);
                  }
               }
               §§goto(addr78);
            }
         }
         this.subMenueFullscreen = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr78:
            BindingManager.executeBindings(this,"subMenueFullscreen",this.subMenueFullscreen);
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_ToggleButton5_i() : ToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "subMenueSound";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         _loc1_.id = "subMenueSound";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            addr68:
            this.subMenueSound = _loc1_;
            if(_loc2_)
            {
               addr73:
               BindingManager.executeBindings(this,"subMenueSound",this.subMenueSound);
            }
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _OptionsGroupComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_bottom";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr61);
            }
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _OptionsGroupComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.options.advanced"));
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"subMenueMoreOptions.toolTip");
                        if(_loc2_ && _loc1_)
                        {
                        }
                        addr167:
                        §§push(§§newactivation());
                        if(!_loc2_)
                        {
                           §§goto(addr188);
                        }
                     }
                     addr146:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = !!subMenueFullscreen.selected ? ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.fullscreen.off")) : ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.fullscreen.on"));
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"subMenueFullscreen.toolTip");
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr167);
                     }
                     §§goto(addr186);
                  }
                  addr75:
                  §§push(1);
                  if(!_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = !!subMenueBasement.selected ? ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.basement.off")) : ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.basement.on"));
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"subMenueBasement.toolTip");
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr167);
                  }
                  §§goto(addr179);
               }
               addr107:
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && Boolean(this)))
               {
                  addr115:
                  §§push(2);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = !!subMenueZoom.selected ? ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.zoom.in")) : ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.zoom.out"));
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"subMenueZoom.toolTip");
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(!_loc2_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr188);
                     }
                  }
                  §§goto(addr179);
               }
               §§push(3);
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr146);
               }
               §§goto(addr179);
            }
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr75);
               }
               §§goto(addr115);
            }
            §§goto(addr107);
         }
         addr188:
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc3_))
         {
            addr179:
            §§pop()[4] = new Binding(this,function():String
            {
               var _loc1_:* = !subMenueSound.selected ? ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.sound.on")) : ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.sound.off"));
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"subMenueSound.toolTip");
            addr186:
            §§push(§§newactivation());
         }
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get subMenueBasement() : ToggleButton
      {
         return this._1599314517subMenueBasement;
      }
      
      public function set subMenueBasement(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1599314517subMenueBasement;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1599314517subMenueBasement = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"subMenueBasement",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get subMenueFullscreen() : ToggleButton
      {
         return this._459622175subMenueFullscreen;
      }
      
      public function set subMenueFullscreen(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._459622175subMenueFullscreen;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._459622175subMenueFullscreen = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"subMenueFullscreen",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get subMenueMoreOptions() : ToggleButton
      {
         return this._1336135971subMenueMoreOptions;
      }
      
      public function set subMenueMoreOptions(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1336135971subMenueMoreOptions;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1336135971subMenueMoreOptions = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"subMenueMoreOptions",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get subMenueSound() : ToggleButton
      {
         return this._583625769subMenueSound;
      }
      
      public function set subMenueSound(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._583625769subMenueSound;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"subMenueSound",_loc2_,param1));
            }
            §§goto(addr73);
         }
         this._583625769subMenueSound = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr65);
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get subMenueZoom() : ToggleButton
      {
         return this._573224313subMenueZoom;
      }
      
      public function set subMenueZoom(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._573224313subMenueZoom;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._573224313subMenueZoom = param1;
                  if(_loc3_ || Boolean(this))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"subMenueZoom",_loc2_,param1));
         addr67:
      }
   }
}

