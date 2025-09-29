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
   import spark.components.RadioButton;
   import spark.components.RadioButtonGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class CursorGroupComponent extends VGroup implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _590797979bg_bottom:BriskImageDynaLib;
      
      private var _281910577bg_middle:BriskImageDynaLib;
      
      private var _1391242661bg_top:BriskImageDynaLib;
      
      private var _1932099489hipButton:RadioButton;
      
      private var _2066190749moveButton:RadioButton;
      
      private var _1339123498removeButton:RadioButton;
      
      private var _110545371tools:RadioButtonGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function CursorGroupComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc2_)
         {
            §§push(null);
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_ || _loc1_)
               {
                  addr272:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[4] = 0;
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
                              if(!(_loc4_ || _loc2_))
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(!_loc3_)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(!_loc3_)
                                    {
                                       §§push(§§newactivation());
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(!(_loc4_ || _loc2_))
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
               addr246:
               this.mxmlContent = [this._CursorGroupComponent_BriskImageDynaLib1_i(),this._CursorGroupComponent_Group1_c(),this._CursorGroupComponent_BriskImageDynaLib3_i()];
               if(_loc4_ || _loc3_)
               {
                  addr262:
                  this._CursorGroupComponent_RadioButtonGroup1_i();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr271:
                     §§goto(addr272);
                     §§push(§§newactivation());
                  }
               }
               §§goto(addr272);
            }
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                     }
                     addr139:
                     §§push(§§newactivation());
                     if(_loc4_ || _loc1_)
                     {
                     }
                     addr174:
                     §§pop().§§slot[5]["init"](null);
                     if(!_loc3_)
                     {
                        addr186:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return CursorGroupComponent[param1];
                        },bindings,watchers);
                        if(_loc3_ && _loc1_)
                        {
                        }
                        §§goto(addr272);
                     }
                  }
                  §§goto(addr271);
               }
               mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
               if(_loc4_ || _loc2_)
               {
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr246);
                  }
                  §§goto(addr262);
               }
               §§goto(addr272);
            }
            this.mx_internal::_bindingsBeginWithWord = {};
            if(!_loc3_)
            {
               super();
               if(_loc4_)
               {
                  mx_internal::_document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr262);
               }
               addr166:
               §§push(§§newactivation());
               if(_loc4_ || _loc1_)
               {
                  §§goto(addr174);
               }
               §§goto(addr272);
            }
            §§push(§§newactivation());
            if(!(_loc3_ && Boolean(this)))
            {
               §§pop().§§slot[1] = this._CursorGroupComponent_bindingsSetup();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§pop().§§slot[2] = [];
                     if(_loc4_ || _loc3_)
                     {
                     }
                     §§goto(addr166);
                  }
               }
               §§push(§§newactivation());
               if(_loc4_ || _loc1_)
               {
               }
               §§goto(addr272);
            }
            §§pop().§§slot[3] = this;
            if(!(_loc3_ && _loc2_))
            {
               if(_watcherSetupUtil == null)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr139);
                  }
               }
               §§goto(addr186);
            }
            §§goto(addr246);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_mainMenu_ui_components_CursorGroupComponentWatcherSetupUtil");
         if(_loc4_ || _loc3_)
         {
            §§goto(addr166);
         }
         §§goto(addr186);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            CursorGroupComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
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
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function handleToolChange(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            this.includeInLayout = this.visible = false;
         }
      }
      
      private function _CursorGroupComponent_RadioButtonGroup1_i() : RadioButtonGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadioButtonGroup = new RadioButtonGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.addEventListener("change",this.__tools_change);
            if(!_loc3_)
            {
               _loc1_.initialized(this,"tools");
               if(_loc2_ || Boolean(_loc1_))
               {
                  this.tools = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
         }
         BindingManager.executeBindings(this,"tools",this.tools);
         addr67:
         return _loc1_;
      }
      
      public function __tools_change(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleToolChange(param1);
         }
      }
      
      private function _CursorGroupComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_top";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "bg_top";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr93:
                  BindingManager.executeBindings(this,"bg_top",this.bg_top);
                  §§goto(addr99);
               }
            }
            addr78:
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr88);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr78);
            }
            §§goto(addr93);
         }
         addr88:
         this.bg_top = _loc1_;
         if(_loc2_)
         {
         }
         addr99:
         return _loc1_;
      }
      
      private function _CursorGroupComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._CursorGroupComponent_BriskImageDynaLib2_i(),this._CursorGroupComponent_VGroup2_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _CursorGroupComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_middle";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.id = "bg_middle";
                        if(_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                              §§goto(addr94);
                           }
                        }
                     }
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr78:
            this.bg_middle = _loc1_;
            if(!(_loc3_ && _loc2_))
            {
               addr88:
               BindingManager.executeBindings(this,"bg_middle",this.bg_middle);
            }
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _CursorGroupComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.gap = 2;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._CursorGroupComponent_RadioButton1_i(),this._CursorGroupComponent_RadioButton2_i(),this._CursorGroupComponent_RadioButton3_i()];
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         addr84:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CursorGroupComponent_RadioButton1_i() : RadioButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadioButton = new RadioButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.groupName = "tools";
            if(_loc2_ || _loc2_)
            {
               _loc1_.styleName = "subMenueCursorImprovement";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.id = "hipButton";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr73);
               }
            }
            §§goto(addr83);
         }
         this.hipButton = _loc1_;
         if(_loc2_)
         {
            addr83:
            BindingManager.executeBindings(this,"hipButton",this.hipButton);
            §§goto(addr73);
         }
         addr73:
         _loc1_.document = this;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _CursorGroupComponent_RadioButton2_i() : RadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadioButton = new RadioButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.groupName = "tools";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.styleName = "subMenueCursorMove";
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr100);
            }
            §§goto(addr62);
         }
         _loc1_.id = "moveButton";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr62);
         }
         addr62:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr94);
         }
         this.moveButton = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            addr94:
            BindingManager.executeBindings(this,"moveButton",this.moveButton);
            §§goto(addr100);
         }
         addr100:
         return _loc1_;
      }
      
      private function _CursorGroupComponent_RadioButton3_i() : RadioButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadioButton = new RadioButton();
         if(_loc2_)
         {
            _loc1_.groupName = "tools";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.styleName = "subMenueCursorRemove";
               if(_loc2_)
               {
                  _loc1_.id = "removeButton";
                  if(_loc3_)
                  {
                  }
               }
               addr73:
               BindingManager.executeBindings(this,"removeButton",this.removeButton);
               §§goto(addr79);
            }
            addr63:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr68);
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               §§goto(addr63);
            }
            §§goto(addr73);
         }
         addr68:
         this.removeButton = _loc1_;
         if(_loc2_)
         {
         }
         addr79:
         return _loc1_;
      }
      
      private function _CursorGroupComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_bottom";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "bg_bottom";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                           addr83:
                           BindingManager.executeBindings(this,"bg_bottom",this.bg_bottom);
                        }
                     }
                     this.bg_bottom = _loc1_;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        §§goto(addr83);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CursorGroupComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§goto(addr132);
            }
            §§goto(addr99);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§push(1);
            if(!(_loc2_ && _loc2_))
            {
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.cursor.move"));
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"moveButton.toolTip");
               if(!_loc2_)
               {
                  addr99:
                  §§push(§§newactivation());
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§goto(addr122);
                     }
                     §§goto(addr132);
                  }
                  addr132:
                  §§push(§§newactivation());
                  if(_loc3_ || _loc2_)
                  {
                     addr122:
                     §§push(§§pop().§§slot[1]);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(0);
                        if(_loc3_ || _loc3_)
                        {
                           §§pop()[§§pop()] = new Binding(this,function():String
                           {
                              var _loc1_:* = ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.cursor.hip"));
                              return _loc1_ == undefined ? null : String(_loc1_);
                           },null,"hipButton.toolTip");
                           if(_loc3_ || _loc2_)
                           {
                              §§push(§§newactivation());
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr123:
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.cursor.demolition"));
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"removeButton.toolTip");
                        §§push(§§newactivation());
                     }
                     §§goto(addr123);
                     §§push(2);
                  }
                  return §§pop().§§slot[1];
               }
            }
            §§goto(addr123);
         }
         §§goto(addr122);
      }
      
      [Bindable(event="propertyChange")]
      public function get bg_bottom() : BriskImageDynaLib
      {
         return this._590797979bg_bottom;
      }
      
      public function set bg_bottom(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._590797979bg_bottom;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._590797979bg_bottom = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bg_bottom",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bg_middle() : BriskImageDynaLib
      {
         return this._281910577bg_middle;
      }
      
      public function set bg_middle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._281910577bg_middle;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._281910577bg_middle = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bg_middle",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bg_top() : BriskImageDynaLib
      {
         return this._1391242661bg_top;
      }
      
      public function set bg_top(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1391242661bg_top;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1391242661bg_top = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bg_top",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get hipButton() : RadioButton
      {
         return this._1932099489hipButton;
      }
      
      public function set hipButton(param1:RadioButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1932099489hipButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1932099489hipButton = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hipButton",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get moveButton() : RadioButton
      {
         return this._2066190749moveButton;
      }
      
      public function set moveButton(param1:RadioButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2066190749moveButton;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._2066190749moveButton = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"moveButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get removeButton() : RadioButton
      {
         return this._1339123498removeButton;
      }
      
      public function set removeButton(param1:RadioButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1339123498removeButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1339123498removeButton = param1;
                  if(_loc3_ || Boolean(this))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"removeButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get tools() : RadioButtonGroup
      {
         return this._110545371tools;
      }
      
      public function set tools(param1:RadioButtonGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110545371tools;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._110545371tools = param1;
                  if(!_loc4_)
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"tools",_loc2_,param1));
         addr72:
      }
   }
}

