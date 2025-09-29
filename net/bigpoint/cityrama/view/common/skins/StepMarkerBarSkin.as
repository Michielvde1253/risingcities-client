package net.bigpoint.cityrama.view.common.skins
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
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.StepMarkerBarComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class StepMarkerBarSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _940952062blendBar:HGroup;
      
      private var _2079454161markerHGroup:HGroup;
      
      private var _1131509414progressBar:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:StepMarkerBarComponent;
      
      public function StepMarkerBarSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(_loc3_ || _loc2_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc3_)
                  {
                     §§push(null);
                     if(_loc4_ && _loc1_)
                     {
                     }
                     addr56:
                     §§pop().§§slot[5] = §§pop();
                     if(!(_loc4_ && _loc3_))
                     {
                        this.mx_internal::_bindings = [];
                        if(!_loc4_)
                        {
                           this.mx_internal::_watchers = [];
                           if(!(_loc4_ && _loc2_))
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!(_loc4_ && _loc1_))
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                                 addr127:
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§pop().§§slot[2] = [];
                                    if(!_loc4_)
                                    {
                                       addr140:
                                       §§push(§§newactivation());
                                       if(!_loc4_)
                                       {
                                          §§pop().§§slot[3] = this;
                                          if(!_loc4_)
                                          {
                                             if(_watcherSetupUtil == null)
                                             {
                                                if(_loc3_ || Boolean(this))
                                                {
                                                }
                                                addr240:
                                                this.mxmlContent = [this._StepMarkerBarSkin_HGroup1_c(),this._StepMarkerBarSkin_HGroup2_c(),this._StepMarkerBarSkin_HGroup5_i()];
                                                if(_loc3_ || _loc1_)
                                                {
                                                }
                                                addr296:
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
                                                            if(!(_loc3_ || _loc3_))
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§newactivation());
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                               §§push(§§pop().§§slot[4]);
                                                               if(!_loc4_)
                                                               {
                                                                  §§push(uint(§§pop() + 1));
                                                                  if(_loc3_ || _loc2_)
                                                                  {
                                                                     §§push(§§newactivation());
                                                                     if(!(_loc4_ && _loc2_))
                                                                     {
                                                                        §§pop().§§slot[4] = §§pop();
                                                                        if(!(_loc3_ || _loc2_))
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
                                             addr190:
                                             _watcherSetupUtil.setup(this,function(param1:String):*
                                             {
                                                return target[param1];
                                             },function(param1:String):*
                                             {
                                                return StepMarkerBarSkin[param1];
                                             },bindings,watchers);
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr296);
                                          }
                                          §§push(§§newactivation());
                                          if(_loc4_)
                                          {
                                          }
                                          addr293:
                                          §§pop().§§slot[4] = 0;
                                          §§goto(addr296);
                                       }
                                    }
                                    addr201:
                                    mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                    if(_loc3_ || Boolean(this))
                                    {
                                    }
                                 }
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_skins_StepMarkerBarSkinWatcherSetupUtil");
                                 if(_loc3_)
                                 {
                                    addr168:
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr293);
                                 }
                                 §§goto(addr296);
                              }
                           }
                           addr273:
                           states = [new State({
                              "name":"normal",
                              "overrides":[]
                           }),new State({
                              "name":"disabled",
                              "overrides":[]
                           })];
                           if(_loc3_)
                           {
                              addr292:
                              §§goto(addr293);
                              §§push(§§newactivation());
                           }
                           §§goto(addr296);
                        }
                        this.currentState = "normal";
                        if(!(_loc4_ && _loc3_))
                        {
                           this.addEventListener("creationComplete",this.___StepMarkerBarSkin_SparkSkin1_creationComplete);
                           if(_loc3_)
                           {
                              §§goto(addr273);
                           }
                           §§goto(addr296);
                        }
                        §§goto(addr292);
                     }
                     super();
                     if(_loc3_)
                     {
                        mx_internal::_document = this;
                        if(_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                           }
                           §§goto(addr293);
                        }
                        §§goto(addr140);
                     }
                     §§goto(addr240);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!_loc4_)
                  {
                     §§goto(addr190);
                  }
                  §§goto(addr201);
               }
               mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
               if(_loc4_)
               {
               }
               §§goto(addr240);
            }
            §§pop().§§slot[3] = §§pop();
            if(!_loc4_)
            {
               §§push(§§newactivation());
               if(!_loc4_)
               {
                  §§goto(addr56);
                  §§push(null);
               }
            }
            §§goto(addr240);
         }
         §§pop().§§slot[1] = this._StepMarkerBarSkin_bindingsSetup();
         if(!(_loc4_ && _loc1_))
         {
            §§goto(addr127);
         }
         §§goto(addr168);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            StepMarkerBarSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Number = this.hostComponent.getStyle("tint") as uint;
         if(_loc3_)
         {
            TweenMax.to(this.blendBar,0,{"tint":_loc1_});
         }
      }
      
      private function _StepMarkerBarSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr78);
            }
            §§goto(addr59);
         }
         _loc1_.gap = 0;
         if(_loc3_ || Boolean(this))
         {
            addr59:
            _loc1_.mxmlContent = [this._StepMarkerBarSkin_BriskImageDynaLib1_c(),this._StepMarkerBarSkin_BriskImageDynaLib2_c(),this._StepMarkerBarSkin_BriskImageDynaLib3_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr78);
         }
         addr78:
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_left";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_middle";
               if(_loc2_)
               {
               }
               addr69:
               _loc1_.document = this;
               §§goto(addr72);
            }
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_right";
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.paddingLeft = 3;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr93);
            }
            _loc1_.paddingRight = 3;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr93);
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._StepMarkerBarSkin_Group1_i()];
         if(!_loc3_)
         {
            addr80:
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr93);
         }
         addr93:
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._StepMarkerBarSkin_HGroup3_c(),this._StepMarkerBarSkin_HGroup4_i()];
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.id = "progressBar";
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr73:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr78:
                  this.progressBar = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr83);
                  }
               }
               §§goto(addr83);
            }
            addr83:
            BindingManager.executeBindings(this,"progressBar",this.progressBar);
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _StepMarkerBarSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.mxmlContent = [this._StepMarkerBarSkin_BriskImageDynaLib4_c(),this._StepMarkerBarSkin_BriskImageDynaLib5_c(),this._StepMarkerBarSkin_BriskImageDynaLib6_c()];
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr90);
            }
         }
         addr90:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr63);
         }
         _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_left";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr63);
               }
            }
         }
         addr63:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr71);
               }
               §§goto(addr58);
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               addr58:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr71);
            }
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_right";
               if(_loc3_ && _loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.mxmlContent = [this._StepMarkerBarSkin_BriskImageDynaLib7_c(),this._StepMarkerBarSkin_BriskImageDynaLib8_c(),this._StepMarkerBarSkin_BriskImageDynaLib9_c()];
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr95);
            }
            _loc1_.id = "blendBar";
            if(_loc2_)
            {
            }
            §§goto(addr83);
         }
         BindingManager.executeBindings(this,"blendBar",this.blendBar);
         addr83:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr95:
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
         }
         this.blendBar = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_left";
               if(_loc3_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr64);
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_middle";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr87);
            }
            _loc1_.percentHeight = 100;
            §§goto(addr57);
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            addr57:
            if(_loc3_ || Boolean(_loc1_))
            {
               addr74:
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr87);
            }
            _loc1_.document = this;
            addr87:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _StepMarkerBarSkin_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcelevel_right";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _StepMarkerBarSkin_HGroup5_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               addr67:
               _loc1_.id = "markerHGroup";
               if(!_loc2_)
               {
                  addr72:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr99);
                  }
                  §§goto(addr89);
               }
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr89:
                  this.markerHGroup = _loc1_;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr99);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr99:
            BindingManager.executeBindings(this,"markerHGroup",this.markerHGroup);
            return _loc1_;
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               §§goto(addr67);
            }
            §§goto(addr89);
         }
         §§goto(addr72);
      }
      
      public function ___StepMarkerBarSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      private function _StepMarkerBarSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop()[0] = new Binding(this,function():String
                     {
                        var _loc1_:* = BlendMode.OVERLAY;
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"blendBar.blendMode");
                  }
                  §§goto(addr66);
               }
            }
            §§push(§§newactivation());
         }
         addr66:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get blendBar() : HGroup
      {
         return this._940952062blendBar;
      }
      
      public function set blendBar(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._940952062blendBar;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._940952062blendBar = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendBar",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get markerHGroup() : HGroup
      {
         return this._2079454161markerHGroup;
      }
      
      public function set markerHGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2079454161markerHGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2079454161markerHGroup = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"markerHGroup",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : Group
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1131509414progressBar = param1;
                  if(_loc4_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : StepMarkerBarComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:StepMarkerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr72:
      }
   }
}

