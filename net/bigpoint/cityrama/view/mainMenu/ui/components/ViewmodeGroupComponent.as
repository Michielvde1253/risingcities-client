package net.bigpoint.cityrama.view.mainMenu.ui.components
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
   
   public class ViewmodeGroupComponent extends VGroup implements IBindingClient
   {
      public static const EVENT_POLICE_SELECTED:String = "EVENT_POLICE_SELECTED";
      
      public static const EVENT_FIRE_SELECTED:String = "EVENT_FIRE_SELECTED";
      
      public static const EVENT_HOSPITAL_SELECTED:String = "EVENT_HOSPITAL_SELECTED";
      
      public static const EVENT_NONE_SELECTED:String = "EVENT_NONE_SELECTED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         EVENT_POLICE_SELECTED = "EVENT_POLICE_SELECTED";
         if(_loc2_ || _loc2_)
         {
            EVENT_FIRE_SELECTED = "EVENT_FIRE_SELECTED";
            if(!_loc1_)
            {
               EVENT_HOSPITAL_SELECTED = "EVENT_HOSPITAL_SELECTED";
               if(_loc2_ || _loc2_)
               {
               }
            }
         }
         EVENT_NONE_SELECTED = "EVENT_NONE_SELECTED";
      }
      
      private var _1258932387emergencyViews:RadioButtonGroup;
      
      private var _397212403fireViewButton:RadioButton;
      
      private var _697116655hospitalViewButton:RadioButton;
      
      private var _1712402933policeViewButton:RadioButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ViewmodeGroupComponent()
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
            if(!_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ && _loc1_)
                  {
                  }
                  addr169:
                  §§pop().§§slot[5]["init"](null);
                  if(!_loc3_)
                  {
                     addr181:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return ViewmodeGroupComponent[param1];
                     },bindings,watchers);
                     if(!(_loc3_ && _loc1_))
                     {
                        addr197:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_ || _loc3_)
                        {
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(!_loc3_)
                           {
                              this.mxmlContent = [this._ViewmodeGroupComponent_BriskImageDynaLib1_c(),this._ViewmodeGroupComponent_Group1_c(),this._ViewmodeGroupComponent_BriskImageDynaLib3_c()];
                              if(_loc4_)
                              {
                              }
                           }
                           addr257:
                           i = 0;
                           addr260:
                           loop0:
                           while(true)
                           {
                              §§push(§§newactivation());
                              loop1:
                              while(true)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 while(true)
                                 {
                                    §§push(§§newactivation());
                                    while(true)
                                    {
                                       if(§§pop() < §§pop().§§slot[1].length)
                                       {
                                          Binding(bindings[i]).execute();
                                          if(!_loc4_)
                                          {
                                             continue loop0;
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc4_)
                                          {
                                             continue loop1;
                                          }
                                          §§push(§§pop().§§slot[4]);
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
                                          if(_loc3_)
                                          {
                                             continue;
                                          }
                                          §§pop().§§slot[4] = §§pop();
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
                           addr256:
                        }
                     }
                  }
                  this._ViewmodeGroupComponent_RadioButtonGroup1_i();
                  if(_loc4_ || _loc2_)
                  {
                     §§goto(addr256);
                  }
                  §§goto(addr260);
               }
               addr151:
               §§push(§§newactivation());
               if(_loc4_ || _loc3_)
               {
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_mainMenu_ui_components_ViewmodeGroupComponentWatcherSetupUtil");
                  if(!_loc3_)
                  {
                     addr166:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§goto(addr169);
                     }
                  }
                  §§goto(addr260);
               }
               §§goto(addr257);
            }
            addr37:
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc2_)
                  {
                  }
               }
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr108:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc2_)
                  {
                     addr116:
                     §§pop().§§slot[2] = [];
                     if(!(_loc3_ && _loc2_))
                     {
                        addr126:
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§pop().§§slot[3] = this;
                           if(_loc4_)
                           {
                              if(_watcherSetupUtil == null)
                              {
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr151);
                                 }
                              }
                           }
                           §§goto(addr197);
                        }
                     }
                     §§goto(addr257);
                  }
                  §§goto(addr169);
               }
               super();
               if(!_loc3_)
               {
                  mx_internal::_document = this;
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§pop().§§slot[1] = this._ViewmodeGroupComponent_bindingsSetup();
                        if(!(_loc3_ && _loc3_))
                        {
                           §§goto(addr108);
                        }
                     }
                     §§goto(addr116);
                  }
                  §§goto(addr126);
               }
               §§goto(addr166);
            }
            §§goto(addr181);
         }
         §§goto(addr37);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            ViewmodeGroupComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
            §§goto(addr49);
         }
         this.__moduleFactoryInitialized = true;
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleToolChange(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:int = 0;
         while(true)
         {
            §§push(_loc2_);
            if(!_loc5_)
            {
               if(§§pop() >= (param1.currentTarget as RadioButtonGroup).numRadioButtons)
               {
                  if(_loc4_)
                  {
                     var _loc3_:* = (param1.currentTarget as RadioButtonGroup).selection;
                     if(!_loc5_)
                     {
                        if(this.hospitalViewButton === _loc3_)
                        {
                           if(_loc4_)
                           {
                              §§push(0);
                              if(_loc5_ && Boolean(this))
                              {
                                 addr140:
                              }
                           }
                        }
                        else
                        {
                           if(this.policeViewButton === _loc3_)
                           {
                              if(_loc5_)
                              {
                              }
                           }
                           else if(this.fireViewButton !== _loc3_)
                           {
                              §§push(3);
                           }
                           §§push(2);
                           if(_loc5_)
                           {
                           }
                        }
                        addr160:
                        break;
                     }
                     §§push(1);
                     if(_loc4_)
                     {
                        §§goto(addr140);
                     }
                     §§goto(addr160);
                  }
                  addr169:
                  TweenMax.delayedCall(0.1,this.delayedEventAdd,[(param1.currentTarget as RadioButtonGroup).selection]);
               }
               else
               {
                  if((param1.currentTarget as RadioButtonGroup).getRadioButtonAt(_loc2_).hasEventListener(MouseEvent.CLICK))
                  {
                     if(!(_loc5_ && Boolean(this)))
                     {
                        (param1.currentTarget as RadioButtonGroup).getRadioButtonAt(_loc2_).removeEventListener(MouseEvent.CLICK,this.deselectHandler);
                        if(_loc5_ && Boolean(_loc2_))
                        {
                        }
                     }
                     else
                     {
                        addr105:
                        §§goto(addr169);
                     }
                  }
                  _loc2_++;
                  if(_loc4_)
                  {
                     continue;
                  }
               }
               §§goto(addr180);
            }
            break;
         }
         switch(§§pop())
         {
            case 0:
               dispatchEvent(new Event(EVENT_HOSPITAL_SELECTED));
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§goto(addr169);
               }
               break;
            case 1:
               dispatchEvent(new Event(EVENT_POLICE_SELECTED));
               if(_loc5_)
               {
                  §§goto(addr105);
               }
               §§goto(addr169);
            case 2:
               dispatchEvent(new Event(EVENT_FIRE_SELECTED));
               if(!_loc5_)
               {
                  §§goto(addr105);
               }
               §§goto(addr169);
            default:
               §§goto(addr169);
         }
         addr180:
      }
      
      private function delayedEventAdd(param1:RadioButton) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            param1.addEventListener(MouseEvent.CLICK,this.deselectHandler);
         }
      }
      
      private function deselectHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            (param1.currentTarget as RadioButton).selected = false;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr69);
         }
         (param1.currentTarget as RadioButton).removeEventListener(MouseEvent.CLICK,this.deselectHandler);
         if(!(_loc2_ && Boolean(param1)))
         {
            dispatchEvent(new Event(EVENT_NONE_SELECTED));
         }
         addr69:
      }
      
      private function _ViewmodeGroupComponent_RadioButtonGroup1_i() : RadioButtonGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadioButtonGroup = new RadioButtonGroup();
         if(!_loc2_)
         {
            _loc1_.addEventListener("change",this.__emergencyViews_change);
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.initialized(this,"emergencyViews");
               if(_loc2_ && _loc2_)
               {
               }
               addr62:
               BindingManager.executeBindings(this,"emergencyViews",this.emergencyViews);
            }
            this.emergencyViews = _loc1_;
            if(_loc3_)
            {
               §§goto(addr62);
            }
         }
         return _loc1_;
      }
      
      public function __emergencyViews_change(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleToolChange(param1);
         }
      }
      
      private function _ViewmodeGroupComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_top";
               if(_loc3_)
               {
               }
               §§goto(addr49);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _ViewmodeGroupComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._ViewmodeGroupComponent_BriskImageDynaLib2_c(),this._ViewmodeGroupComponent_VGroup2_c()];
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr57);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr57);
            }
         }
         addr57:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ViewmodeGroupComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_middle";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr80);
            }
            addr77:
            _loc1_.document = this;
            §§goto(addr80);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr77);
      }
      
      private function _ViewmodeGroupComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.gap = 2;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._ViewmodeGroupComponent_RadioButton1_i(),this._ViewmodeGroupComponent_RadioButton2_i(),this._ViewmodeGroupComponent_RadioButton3_i()];
                     if(!(_loc2_ && Boolean(this)))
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
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ViewmodeGroupComponent_RadioButton1_i() : RadioButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadioButton = new RadioButton();
         if(!_loc3_)
         {
            _loc1_.groupName = "emergencyViews";
            if(_loc2_)
            {
               _loc1_.styleName = "subMenueHospitalView";
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         _loc1_.id = "hospitalViewButton";
         if(_loc2_ || _loc2_)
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
               addr83:
               BindingManager.executeBindings(this,"hospitalViewButton",this.hospitalViewButton);
            }
            this.hospitalViewButton = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr83);
            }
         }
         addr89:
         return _loc1_;
      }
      
      private function _ViewmodeGroupComponent_RadioButton2_i() : RadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadioButton = new RadioButton();
         if(_loc3_ || _loc3_)
         {
            _loc1_.groupName = "emergencyViews";
            if(_loc3_)
            {
            }
            §§goto(addr90);
         }
         _loc1_.styleName = "subMenuePoliceView";
         if(!_loc2_)
         {
            _loc1_.id = "policeViewButton";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr69:
               _loc1_.document = this;
               if(!(_loc2_ && _loc2_))
               {
                  addr79:
                  this.policeViewButton = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr90);
               }
               BindingManager.executeBindings(this,"policeViewButton",this.policeViewButton);
               §§goto(addr90);
            }
            addr90:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _ViewmodeGroupComponent_RadioButton3_i() : RadioButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadioButton = new RadioButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.groupName = "emergencyViews";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.styleName = "subMenueFireView";
               if(!_loc2_)
               {
                  _loc1_.id = "fireViewButton";
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               addr84:
               BindingManager.executeBindings(this,"fireViewButton",this.fireViewButton);
            }
            this.fireViewButton = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr84);
            }
         }
         return _loc1_;
      }
      
      private function _ViewmodeGroupComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_subkategorie_bottom";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr50);
               }
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _ViewmodeGroupComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_ && _loc2_)
               {
               }
               addr122:
               return §§pop().§§slot[1];
               addr121:
            }
            addr120:
            §§goto(addr121);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§push(0);
            if(_loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.viewmodes.hospitalView"));
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"hospitalViewButton.toolTip");
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc1_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(_loc3_ || _loc1_)
                     {
                        §§push(1);
                        if(_loc2_)
                        {
                        }
                        addr113:
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.viewmodes.fireView"));
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"fireViewButton.toolTip");
                     }
                  }
                  §§goto(addr122);
               }
               §§goto(addr120);
            }
            §§pop()[§§pop()] = new Binding(this,function():String
            {
               var _loc1_:* = ResourceManager.getInstance().getString(String("rcl.tooltips.menubar"),String("rcl.tooltips.menubar.viewmodes.policeView"));
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"policeViewButton.toolTip");
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_ && _loc1_)
                  {
                  }
               }
               §§goto(addr122);
            }
            §§goto(addr120);
         }
         §§goto(addr113);
         §§push(2);
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyViews() : RadioButtonGroup
      {
         return this._1258932387emergencyViews;
      }
      
      public function set emergencyViews(param1:RadioButtonGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1258932387emergencyViews;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1258932387emergencyViews = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyViews",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get fireViewButton() : RadioButton
      {
         return this._397212403fireViewButton;
      }
      
      public function set fireViewButton(param1:RadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._397212403fireViewButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._397212403fireViewButton = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fireViewButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hospitalViewButton() : RadioButton
      {
         return this._697116655hospitalViewButton;
      }
      
      public function set hospitalViewButton(param1:RadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._697116655hospitalViewButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._697116655hospitalViewButton = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hospitalViewButton",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get policeViewButton() : RadioButton
      {
         return this._1712402933policeViewButton;
      }
      
      public function set policeViewButton(param1:RadioButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1712402933policeViewButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1712402933policeViewButton = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"policeViewButton",_loc2_,param1));
               }
            }
         }
      }
   }
}

