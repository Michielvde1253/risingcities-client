package net.bigpoint.cityrama.view.hud.ui.components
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
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class EnergyHappinessComponent extends VGroup implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _EnergyHappinessComponent_BriskImageDynaLib10:BriskImageDynaLib;
      
      public var _EnergyHappinessComponent_BriskImageDynaLib11:BriskImageDynaLib;
      
      private var _922590101energyBar:HUDProgressBarComponent;
      
      private var _1376855404happinessBar:HUDProgressBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function EnergyHappinessComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(!(_loc4_ && _loc2_))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  addr273:
                  §§pop().§§slot[4] = 0;
                  addr276:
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
                              if(_loc4_ && Boolean(this))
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
                                    if(!(_loc3_ || _loc1_))
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(_loc3_)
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
               addr45:
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc2_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc1_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc4_ && _loc1_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc4_)
                        {
                           super();
                           if(!(_loc4_ && Boolean(this)))
                           {
                              mx_internal::_document = this;
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                    §§pop().§§slot[1] = this._EnergyHappinessComponent_bindingsSetup();
                                    if(_loc3_)
                                    {
                                       §§push(§§newactivation());
                                       if(!(_loc4_ && _loc2_))
                                       {
                                          §§pop().§§slot[2] = [];
                                          if(!_loc4_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc3_ || Boolean(this))
                                             {
                                             }
                                          }
                                          §§goto(addr276);
                                       }
                                       §§pop().§§slot[3] = this;
                                       if(_loc4_ && Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 addr163:
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_hud_ui_components_EnergyHappinessComponentWatcherSetupUtil");
                                 if(_loc3_)
                                 {
                                 }
                                 addr235:
                                 this.percentWidth = 100;
                                 if(_loc3_ || _loc2_)
                                 {
                                 }
                                 addr265:
                                 this.mxmlContent = [this._EnergyHappinessComponent_Group1_c()];
                                 if(!_loc4_)
                                 {
                                    §§goto(addr273);
                                    §§push(§§newactivation());
                                 }
                                 §§goto(addr273);
                              }
                           }
                           addr245:
                           this.paddingLeft = 4;
                           if(_loc4_ && _loc1_)
                           {
                           }
                           §§goto(addr265);
                        }
                        §§push(§§newactivation());
                        if(!_loc4_)
                        {
                           §§pop().§§slot[5]["init"](null);
                           if(_loc3_ || _loc3_)
                           {
                              addr190:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return EnergyHappinessComponent[param1];
                              },bindings,watchers);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr265);
                           }
                           addr218:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc3_)
                           {
                              §§goto(addr235);
                           }
                           §§goto(addr245);
                        }
                        §§goto(addr273);
                     }
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(_loc3_)
                     {
                        §§goto(addr218);
                     }
                  }
                  if(_watcherSetupUtil == null)
                  {
                     if(!_loc4_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || Boolean(this))
                        {
                           §§goto(addr163);
                        }
                        §§goto(addr273);
                     }
                     §§goto(addr163);
                  }
                  §§goto(addr190);
               }
               this.height = 44;
               if(_loc3_ || _loc1_)
               {
                  §§goto(addr163);
               }
               §§goto(addr273);
            }
            addr41:
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               §§goto(addr45);
            }
            §§goto(addr190);
         }
         §§goto(addr41);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            EnergyHappinessComponent._watcherSetupUtil = param1;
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
                  if(_loc3_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr44);
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function _EnergyHappinessComponent_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._EnergyHappinessComponent_VGroup2_c(),this._EnergyHappinessComponent_VGroup3_c(),this._EnergyHappinessComponent_BriskImageDynaLib10_i(),this._EnergyHappinessComponent_BriskImageDynaLib11_i()];
            if(!_loc3_)
            {
               §§goto(addr61);
            }
         }
         addr61:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.top = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_)
                  {
                     _loc1_.left = 0;
                     if(_loc3_)
                     {
                     }
                     addr85:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  _loc1_.gap = 0;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.mxmlContent = [this._EnergyHappinessComponent_HGroup1_c(),this._EnergyHappinessComponent_HGroup2_c(),this._EnergyHappinessComponent_HGroup3_c()];
                     if(_loc3_)
                     {
                        §§goto(addr85);
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.scaleY = -1;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr75);
            }
            addr70:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr75);
               }
            }
            §§goto(addr75);
         }
         _loc1_.gap = 0;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._EnergyHappinessComponent_BriskImageDynaLib1_c(),this._EnergyHappinessComponent_BriskImageDynaLib2_c(),this._EnergyHappinessComponent_BriskImageDynaLib3_c()];
            if(_loc2_)
            {
            }
            addr75:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr70);
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downleft";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_down";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr81);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr81);
            }
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downright";
               if(_loc2_)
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
         }
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._EnergyHappinessComponent_BriskImageDynaLib4_c(),this._EnergyHappinessComponent_BriskImageDynaLib5_c(),this._EnergyHappinessComponent_BriskImageDynaLib6_c()];
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr83);
               }
            }
         }
         _loc1_.document = this;
         addr83:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_left";
               if(_loc2_)
               {
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_middle";
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     _loc1_.percentWidth = 100;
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
               }
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_right";
               if(_loc2_)
               {
               }
               §§goto(addr72);
            }
            _loc1_.percentHeight = 100;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr72);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr72:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr83);
         }
         _loc1_.gap = 0;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._EnergyHappinessComponent_BriskImageDynaLib7_c(),this._EnergyHappinessComponent_BriskImageDynaLib8_c(),this._EnergyHappinessComponent_BriskImageDynaLib9_c()];
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         addr83:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downleft";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr62);
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_down";
               if(_loc2_)
               {
               }
            }
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbarextend_downright";
               if(_loc2_ && _loc3_)
               {
               }
            }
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
      
      private function _EnergyHappinessComponent_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.paddingTop = 4;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 90;
                  if(_loc2_)
                  {
                     _loc1_.gap = 3;
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._EnergyHappinessComponent_HUDProgressBarComponent1_i(),this._EnergyHappinessComponent_HUDProgressBarComponent2_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr75);
            }
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_HUDProgressBarComponent1_i() : HUDProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HUDProgressBarComponent = new HUDProgressBarComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dividerCount = 3;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.id = "energyBar";
            if(_loc3_ || _loc2_)
            {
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
            }
            §§goto(addr89);
         }
         this.energyBar = _loc1_;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr89);
         }
         addr89:
         BindingManager.executeBindings(this,"energyBar",this.energyBar);
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_HUDProgressBarComponent2_i() : HUDProgressBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HUDProgressBarComponent = new HUDProgressBarComponent();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.dividerCount = 3;
               if(!_loc3_)
               {
                  _loc1_.id = "happinessBar";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr74);
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr68);
         }
         this.happinessBar = _loc1_;
         if(!_loc3_)
         {
            addr68:
            BindingManager.executeBindings(this,"happinessBar",this.happinessBar);
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "ui_mainbar_energy_icon";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaLibName = "gui_main_hud";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            _loc1_.top = -3;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.left = -5;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "_EnergyHappinessComponent_BriskImageDynaLib10";
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr104);
               }
            }
            addr99:
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr104);
            }
            §§goto(addr114);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr99);
            }
            §§goto(addr114);
         }
         addr104:
         this._EnergyHappinessComponent_BriskImageDynaLib10 = _loc1_;
         if(_loc3_ || Boolean(this))
         {
            addr114:
            BindingManager.executeBindings(this,"_EnergyHappinessComponent_BriskImageDynaLib10",this._EnergyHappinessComponent_BriskImageDynaLib10);
         }
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "ui_mainbar_mood_full_icon";
            if(_loc3_)
            {
            }
            addr89:
            BindingManager.executeBindings(this,"_EnergyHappinessComponent_BriskImageDynaLib11",this._EnergyHappinessComponent_BriskImageDynaLib11);
            §§goto(addr95);
         }
         _loc1_.dynaLibName = "gui_main_hud";
         if(!_loc2_)
         {
            _loc1_.left = -5;
            if(_loc2_)
            {
            }
            addr74:
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr79);
            }
            §§goto(addr89);
         }
         _loc1_.bottom = -2;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "_EnergyHappinessComponent_BriskImageDynaLib11";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr74);
                  }
                  §§goto(addr89);
               }
            }
         }
         addr79:
         this._EnergyHappinessComponent_BriskImageDynaLib11 = _loc1_;
         if(_loc2_ && Boolean(this))
         {
         }
         addr95:
         return _loc1_;
      }
      
      private function _EnergyHappinessComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§newactivation());
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Array
                        {
                           var _loc1_:* = HUDProgressBarComponent.ENERGY_COLOURS;
                           return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                        },null,"energyBar.gradientColours");
                        if(_loc3_ || _loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_ && _loc2_)
                           {
                           }
                           §§goto(addr102);
                        }
                     }
                     addr85:
                     §§pop()[§§pop()] = new Binding(this,function():Array
                     {
                        var _loc1_:* = HUDProgressBarComponent.HAPPINESS_COLOURS;
                        return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                     },null,"happinessBar.gradientColours");
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§goto(addr102);
                        }
                     }
                     §§goto(addr148);
                  }
                  addr82:
                  §§push(1);
                  if(!_loc2_)
                  {
                     §§goto(addr85);
                  }
                  §§goto(addr141);
               }
               §§goto(addr137);
            }
            §§push(§§newactivation());
            if(!_loc2_)
            {
               addr137:
               §§push(§§pop().§§slot[1]);
               if(!_loc2_)
               {
                  §§goto(addr141);
                  §§push(3);
               }
               addr102:
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && Boolean(this)))
               {
                  addr141:
                  §§push(2);
                  if(_loc3_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = energyBar.toolTip;
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"_EnergyHappinessComponent_BriskImageDynaLib10.toolTip");
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr148:
                     §§push(result);
                  }
                  §§pop()[§§pop()] = new Binding(this,function():String
                  {
                     var _loc1_:* = happinessBar.toolTip;
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"_EnergyHappinessComponent_BriskImageDynaLib11.toolTip");
                  §§goto(addr148);
               }
               return §§pop();
            }
            §§goto(addr148);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr82);
         }
         §§goto(addr141);
      }
      
      [Bindable(event="propertyChange")]
      public function get energyBar() : HUDProgressBarComponent
      {
         return this._922590101energyBar;
      }
      
      public function set energyBar(param1:HUDProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._922590101energyBar;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._922590101energyBar = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"energyBar",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get happinessBar() : HUDProgressBarComponent
      {
         return this._1376855404happinessBar;
      }
      
      public function set happinessBar(param1:HUDProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1376855404happinessBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1376855404happinessBar = param1;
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
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"happinessBar",_loc2_,param1));
         addr50:
      }
   }
}

