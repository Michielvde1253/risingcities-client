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
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.core.SpriteVisualElement;
   
   use namespace mx_internal;
   
   public class MainMenuComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _201073350bgGroup:HGroup;
      
      private var _1349119146cursor:QuadToggleButton;
      
      private var _1591961399cursorGroup:CursorGroupComponent;
      
      private var _600094315friends:QuadToggleButton;
      
      private var _1147097226ingameStore:QuadToggleButton;
      
      private var _2020599460inventory:QuadToggleButton;
      
      private var _987049855inventorySparkleSprite:SpriteVisualElement;
      
      private var _310630091majorvilla:QuadToggleButton;
      
      private var _1081306052market:QuadToggleButton;
      
      private var _1249474914options:QuadToggleButton;
      
      private var _1990659455optionsGroup:OptionsGroupComponent;
      
      private var _1313256166playfieldSwitch:QuadToggleButton;
      
      private var _355710569viewmodeGroup:ViewmodeGroupComponent;
      
      private var _1560240213viewmodes:QuadToggleButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function MainMenuComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc4_ && _loc2_))
               {
                  addr173:
                  §§push(§§newactivation());
                  if(_loc3_ || _loc1_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(_loc3_)
                  {
                     addr185:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return MainMenuComponent[param1];
                     },bindings,watchers);
                     addr213:
                     if(!_loc4_)
                     {
                        addr196:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_)
                        {
                        }
                        addr240:
                        this.mxmlContent = [this._MainMenuComponent_HGroup1_i(),this._MainMenuComponent_HGroup2_c(),this._MainMenuComponent_CursorGroupComponent1_i(),this._MainMenuComponent_ViewmodeGroupComponent1_i(),this._MainMenuComponent_OptionsGroupComponent1_i()];
                        if(_loc3_)
                        {
                           addr255:
                           §§push(§§newactivation());
                        }
                     }
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     §§goto(addr240);
                  }
                  addr259:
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
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(!_loc3_)
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc3_ || _loc3_))
                                 {
                                    continue;
                                 }
                                 §§pop().§§slot[4] = §§pop();
                                 if(!(_loc4_ && Boolean(this)))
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
               addr235:
               this.mouseEnabled = false;
               if(!_loc4_)
               {
                  §§goto(addr240);
               }
               §§goto(addr259);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc2_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && _loc1_))
                        {
                           super();
                           if(_loc3_ || _loc1_)
                           {
                              mx_internal::_document = this;
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§pop().§§slot[1] = this._MainMenuComponent_bindingsSetup();
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          §§pop().§§slot[2] = [];
                                          if(!_loc4_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                          §§goto(addr235);
                                       }
                                       §§pop().§§slot[3] = this;
                                       if(_loc3_)
                                       {
                                          if(_watcherSetupUtil == null)
                                          {
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr235);
                                          }
                                       }
                                    }
                                    §§goto(addr213);
                                 }
                              }
                           }
                        }
                        §§goto(addr240);
                     }
                  }
                  §§goto(addr196);
               }
               §§push(§§newactivation());
               if(_loc3_ || _loc1_)
               {
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_mainMenu_ui_components_MainMenuComponentWatcherSetupUtil");
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§goto(addr173);
                     }
                  }
                  §§goto(addr255);
               }
            }
            §§goto(addr185);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr173);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            MainMenuComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
               §§goto(addr66);
            }
            this.__moduleFactoryInitialized = true;
            addr66:
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      public function determineShowViewModeGroup() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.viewmodeGroup);
            §§push(this.viewmodeGroup);
            if(_loc3_)
            {
               addr68:
               §§push(this.viewmodes);
               if(!(_loc2_ && _loc3_))
               {
                  §§push(Boolean(§§pop().selected));
                  if(!(_loc2_ && _loc2_))
                  {
                     addr78:
                     §§push(§§pop());
                     if(_loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§pop();
                           }
                           addr76:
                           §§push(!§§pop());
                        }
                     }
                     var _loc1_:* = §§pop();
                     §§pop().includeInLayout = §§pop();
                     §§pop().visible = _loc1_;
                  }
                  addr77:
                  §§goto(addr78);
                  §§push(§§pop());
               }
               §§push(§§pop().inactive);
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr76);
               }
               §§goto(addr77);
            }
            §§goto(addr68);
            §§push(this.viewmodes);
         }
      }
      
      private function _MainMenuComponent_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = null;
         _loc1_ = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.width = 475;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.bottom = 0;
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._MainMenuComponent_BriskImageDynaLib1_c(),this._MainMenuComponent_BriskImageDynaLib2_c(),this._MainMenuComponent_BriskImageDynaLib3_c()];
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.id = "bgGroup";
                           if(_loc3_ && _loc2_)
                           {
                           }
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr127);
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr127);
            }
         }
         this.bgGroup = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr127);
         }
         addr127:
         BindingManager.executeBindings(this,"bgGroup",this.bgGroup);
         return _loc1_;
      }
      
      private function _MainMenuComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_groundbase_left";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _MainMenuComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr63);
         }
         _loc1_.dynaBmpSourceName = "ui_main_groundbase_middle";
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr63);
               }
               addr63:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr73:
                     _loc1_.document = this;
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr73);
      }
      
      private function _MainMenuComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_groundbase_right";
               if(_loc2_)
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MainMenuComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalAlign = "bottom";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.bottom = 0;
                  if(_loc3_)
                  {
                  }
                  addr62:
                  _loc1_.mouseEnabled = false;
                  if(_loc2_)
                  {
                  }
                  _loc1_.document = this;
               }
               _loc1_.gap = 4;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr62);
               }
               addr97:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr62);
                  }
               }
            }
            _loc1_.mxmlContent = [this._MainMenuComponent_QuadToggleButton1_i(),this._MainMenuComponent_QuadToggleButton2_i(),this._MainMenuComponent_QuadToggleButton3_i(),this._MainMenuComponent_Group2_c(),this._MainMenuComponent_QuadToggleButton5_i(),this._MainMenuComponent_QuadToggleButton6_i(),this._MainMenuComponent_QuadToggleButton7_i(),this._MainMenuComponent_QuadToggleButton8_i(),this._MainMenuComponent_QuadToggleButton9_i()];
            if(!_loc2_)
            {
               §§goto(addr97);
            }
         }
         return _loc1_;
      }
      
      private function _MainMenuComponent_QuadToggleButton1_i() : QuadToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "cursor";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.id = "cursor";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr74);
                  }
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr69:
            this.cursor = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"cursor",this.cursor);
         return _loc1_;
      }
      
      private function _MainMenuComponent_QuadToggleButton2_i() : QuadToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "viewmodes";
            if(_loc2_)
            {
               _loc1_.inactive = true;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "viewmodes";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr73:
                     this.viewmodes = _loc1_;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr73);
            }
         }
         BindingManager.executeBindings(this,"viewmodes",this.viewmodes);
         addr89:
         return _loc1_;
      }
      
      private function _MainMenuComponent_QuadToggleButton3_i() : QuadToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(_loc3_)
         {
            _loc1_.styleName = "architect";
            if(_loc3_)
            {
               _loc1_.id = "ingameStore";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  addr59:
                  this.ingameStore = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr75);
               }
               BindingManager.executeBindings(this,"ingameStore",this.ingameStore);
               addr75:
               return _loc1_;
            }
         }
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         §§goto(addr59);
      }
      
      private function _MainMenuComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mouseEnabled = false;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr52);
         }
         _loc1_.mxmlContent = [this._MainMenuComponent_QuadToggleButton4_i(),this._MainMenuComponent_SpriteVisualElement1_i()];
         if(!_loc3_)
         {
            addr52:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr62:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr62);
      }
      
      private function _MainMenuComponent_QuadToggleButton4_i() : QuadToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "inventory";
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "inventory";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr89);
            }
         }
         this.inventory = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"inventory",this.inventory);
         }
         addr89:
         return _loc1_;
      }
      
      private function _MainMenuComponent_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.mouseChildren = false;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr84:
                  this.inventorySparkleSprite = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr95);
               }
               §§goto(addr89);
            }
            _loc1_.mouseEnabled = false;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr89);
         }
         _loc1_.initialized(this,"inventorySparkleSprite");
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr84);
         }
         addr89:
         BindingManager.executeBindings(this,"inventorySparkleSprite",this.inventorySparkleSprite);
         addr95:
         return _loc1_;
      }
      
      private function _MainMenuComponent_QuadToggleButton5_i() : QuadToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(_loc2_ || _loc3_)
         {
            _loc1_.styleName = "market";
            if(!_loc3_)
            {
               _loc1_.id = "market";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr84);
            }
            addr68:
            this.market = _loc1_;
            if(_loc2_ || Boolean(this))
            {
               addr78:
               BindingManager.executeBindings(this,"market",this.market);
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr78);
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _MainMenuComponent_QuadToggleButton6_i() : QuadToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(_loc3_)
         {
            _loc1_.styleName = "friends";
            if(_loc2_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.id = "friends";
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr64:
            this.friends = _loc1_;
            if(!(_loc2_ && _loc2_))
            {
               BindingManager.executeBindings(this,"friends",this.friends);
            }
            §§goto(addr80);
         }
         addr80:
         return _loc1_;
      }
      
      private function _MainMenuComponent_QuadToggleButton7_i() : QuadToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.styleName = "majorvilla";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.showBadge = true;
               if(_loc2_)
               {
                  _loc1_.id = "majorvilla";
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr78:
               this.majorvilla = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         addr83:
         BindingManager.executeBindings(this,"majorvilla",this.majorvilla);
         addr89:
         return _loc1_;
      }
      
      private function _MainMenuComponent_QuadToggleButton8_i() : QuadToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "playfieldSwitch";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr88);
         }
         _loc1_.inactive = true;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "playfieldSwitch";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               addr78:
               this.playfieldSwitch = _loc1_;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr88);
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         addr88:
         BindingManager.executeBindings(this,"playfieldSwitch",this.playfieldSwitch);
         return _loc1_;
      }
      
      private function _MainMenuComponent_QuadToggleButton9_i() : QuadToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QuadToggleButton = new QuadToggleButton();
         if(_loc2_)
         {
            _loc1_.styleName = "options";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "options";
               if(_loc3_ && Boolean(this))
               {
               }
               addr58:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr63:
                  this.options = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
            BindingManager.executeBindings(this,"options",this.options);
            addr79:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
            }
            §§goto(addr58);
         }
         §§goto(addr63);
      }
      
      private function _MainMenuComponent_CursorGroupComponent1_i() : CursorGroupComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CursorGroupComponent = new CursorGroupComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.left = 5;
            if(!_loc2_)
            {
               _loc1_.bottom = 50;
               if(_loc3_)
               {
                  _loc1_.gap = 0;
                  if(_loc3_)
                  {
                     _loc1_.id = "cursorGroup";
                     if(_loc3_)
                     {
                     }
                  }
                  addr69:
                  this.cursorGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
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
               §§goto(addr69);
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"cursorGroup",this.cursorGroup);
         addr80:
         return _loc1_;
      }
      
      private function _MainMenuComponent_ViewmodeGroupComponent1_i() : ViewmodeGroupComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ViewmodeGroupComponent = new ViewmodeGroupComponent();
         if(!_loc2_)
         {
            _loc1_.left = 50;
            if(_loc3_)
            {
               _loc1_.bottom = 50;
               if(_loc2_ && Boolean(this))
               {
               }
               addr79:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr84:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
            }
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(!_loc2_)
               {
                  _loc1_.includeInLayout = false;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.id = "viewmodeGroup";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§goto(addr79);
                     }
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr94);
         }
         this.viewmodeGroup = _loc1_;
         if(!_loc2_)
         {
            addr94:
            BindingManager.executeBindings(this,"viewmodeGroup",this.viewmodeGroup);
            §§goto(addr100);
         }
         addr100:
         return _loc1_;
      }
      
      private function _MainMenuComponent_OptionsGroupComponent1_i() : OptionsGroupComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:OptionsGroupComponent = new OptionsGroupComponent();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.right = 5;
            if(_loc3_)
            {
               _loc1_.bottom = 50;
               if(_loc3_)
               {
                  _loc1_.gap = 0;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "optionsGroup";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr79:
                  this.optionsGroup = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr95);
            }
            addr89:
            BindingManager.executeBindings(this,"optionsGroup",this.optionsGroup);
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr89);
         }
         §§goto(addr79);
      }
      
      private function _MainMenuComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(!(_loc3_ && _loc2_))
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc1_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(0);
                     if(!_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Boolean
                        {
                           return cursor.selected;
                        },null,"cursorGroup.visible");
                        if(!(_loc3_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                           addr154:
                           return §§pop().§§slot[1];
                           addr153:
                        }
                        addr98:
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc2_))
                        {
                           addr144:
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                              §§push(2);
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Boolean
                                 {
                                    return options.selected;
                                 },null,"optionsGroup.visible");
                                 if(_loc2_)
                                 {
                                 }
                                 addr152:
                                 §§push(§§newactivation());
                              }
                           }
                           §§push(3);
                        }
                        §§goto(addr153);
                     }
                     addr145:
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return options.selected;
                     },null,"optionsGroup.includeInLayout");
                     §§goto(addr152);
                  }
                  addr81:
                  §§push(1);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return cursor.selected;
                     },null,"cursorGroup.includeInLayout");
                     if(!_loc3_)
                     {
                        §§goto(addr98);
                     }
                  }
                  §§goto(addr145);
               }
            }
            §§push(§§newactivation());
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop().§§slot[1]);
               if(_loc2_)
               {
                  §§goto(addr144);
               }
            }
            §§goto(addr154);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§goto(addr81);
         }
         §§goto(addr144);
      }
      
      [Bindable(event="propertyChange")]
      public function get bgGroup() : HGroup
      {
         return this._201073350bgGroup;
      }
      
      public function set bgGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._201073350bgGroup;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._201073350bgGroup = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bgGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cursor() : QuadToggleButton
      {
         return this._1349119146cursor;
      }
      
      public function set cursor(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1349119146cursor;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1349119146cursor = param1;
                  if(!(_loc3_ && Boolean(param1)))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cursor",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get cursorGroup() : CursorGroupComponent
      {
         return this._1591961399cursorGroup;
      }
      
      public function set cursorGroup(param1:CursorGroupComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1591961399cursorGroup;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1591961399cursorGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cursorGroup",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get friends() : QuadToggleButton
      {
         return this._600094315friends;
      }
      
      public function set friends(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._600094315friends;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._600094315friends = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"friends",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get ingameStore() : QuadToggleButton
      {
         return this._1147097226ingameStore;
      }
      
      public function set ingameStore(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1147097226ingameStore;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1147097226ingameStore = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"ingameStore",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventory() : QuadToggleButton
      {
         return this._2020599460inventory;
      }
      
      public function set inventory(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2020599460inventory;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._2020599460inventory = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventory",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventorySparkleSprite() : SpriteVisualElement
      {
         return this._987049855inventorySparkleSprite;
      }
      
      public function set inventorySparkleSprite(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._987049855inventorySparkleSprite;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._987049855inventorySparkleSprite = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventorySparkleSprite",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get majorvilla() : QuadToggleButton
      {
         return this._310630091majorvilla;
      }
      
      public function set majorvilla(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._310630091majorvilla;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._310630091majorvilla = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"majorvilla",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get market() : QuadToggleButton
      {
         return this._1081306052market;
      }
      
      public function set market(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1081306052market;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1081306052market = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"market",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get options() : QuadToggleButton
      {
         return this._1249474914options;
      }
      
      public function set options(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1249474914options;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1249474914options = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"options",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get optionsGroup() : OptionsGroupComponent
      {
         return this._1990659455optionsGroup;
      }
      
      public function set optionsGroup(param1:OptionsGroupComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1990659455optionsGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1990659455optionsGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"optionsGroup",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get playfieldSwitch() : QuadToggleButton
      {
         return this._1313256166playfieldSwitch;
      }
      
      public function set playfieldSwitch(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1313256166playfieldSwitch;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1313256166playfieldSwitch = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"playfieldSwitch",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get viewmodeGroup() : ViewmodeGroupComponent
      {
         return this._355710569viewmodeGroup;
      }
      
      public function set viewmodeGroup(param1:ViewmodeGroupComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._355710569viewmodeGroup;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._355710569viewmodeGroup = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"viewmodeGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get viewmodes() : QuadToggleButton
      {
         return this._1560240213viewmodes;
      }
      
      public function set viewmodes(param1:QuadToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1560240213viewmodes;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1560240213viewmodes = param1;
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"viewmodes",_loc2_,param1));
         addr67:
      }
   }
}

