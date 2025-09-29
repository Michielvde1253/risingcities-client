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
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class LevelBarComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1685398036leveLabel:LocaLabel;
      
      private var _1194071934levelProgressBar:HUDProgressBarComponent;
      
      private var _1981580913levelStarIcon:BriskImageDynaLib;
      
      private var _758945874progressGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _progress:Number;
      
      private var _progressDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function LevelBarComponent()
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
               if(!_loc3_)
               {
                  addr174:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(_loc4_ || Boolean(this))
                  {
                     addr191:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return LevelBarComponent[param1];
                     },bindings,watchers);
                     if(_loc4_ || _loc3_)
                     {
                        addr207:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(!(_loc3_ && _loc1_))
                        {
                           addr229:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(!_loc3_)
                           {
                              addr246:
                              this.percentWidth = 100;
                              if(_loc3_)
                              {
                              }
                              i = 0;
                              addr263:
                           }
                        }
                     }
                  }
                  this.mxmlContent = [this._LevelBarComponent_Group2_c()];
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr263);
                  }
               }
               addr267:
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
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(§§pop().§§slot[4]);
                              if(_loc4_ || _loc3_)
                              {
                                 §§push(uint(§§pop() + 1));
                                 if(_loc4_ || _loc2_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc4_ || _loc1_)
                                    {
                                       §§pop().§§slot[4] = §§pop();
                                       if(_loc3_ && _loc3_)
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
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                     }
                     §§goto(addr246);
                  }
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_ || _loc2_)
                  {
                     super();
                     if(!(_loc3_ && _loc1_))
                     {
                        mx_internal::_document = this;
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_ || _loc1_)
                           {
                              §§pop().§§slot[1] = this._LevelBarComponent_bindingsSetup();
                              if(_loc4_ || _loc2_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_ || _loc2_)
                                 {
                                    §§pop().§§slot[2] = [];
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    §§goto(addr246);
                                 }
                                 addr147:
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_hud_ui_components_LevelBarComponentWatcherSetupUtil");
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                              }
                              §§goto(addr267);
                           }
                        }
                        §§goto(addr246);
                     }
                     §§goto(addr191);
                  }
                  §§goto(addr229);
               }
               §§push(§§newactivation());
               if(!(_loc3_ && _loc1_))
               {
                  §§goto(addr174);
               }
               §§goto(addr246);
            }
            §§goto(addr207);
         }
         §§pop().§§slot[3] = this;
         if(_loc4_)
         {
            if(_watcherSetupUtil == null)
            {
               if(!(_loc3_ && _loc1_))
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr147);
                  }
                  §§goto(addr246);
               }
            }
            §§goto(addr191);
         }
         §§goto(addr246);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            LevelBarComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_ || _loc1_)
            {
               if(this._progressDirty)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr64);
            }
            this._progressDirty = false;
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr64);
         }
         this.levelProgressBar.progress = this._progress;
         addr64:
      }
      
      public function set progress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(this._progress,param1))
            {
               if(_loc3_ || Boolean(this))
               {
                  this._progress = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr63:
                  invalidateProperties();
               }
               this._progressDirty = true;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr63);
               }
            }
         }
      }
      
      public function get pixelBounds() : Rectangle
      {
         return this.levelProgressBar.pixelBounds;
      }
      
      private function _LevelBarComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._LevelBarComponent_Group3_c(),this._LevelBarComponent_BriskImageDynaLib7_i()];
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr81);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _LevelBarComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.left = 10;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr75:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr88);
            }
            §§goto(addr85);
         }
         _loc1_.mxmlContent = [this._LevelBarComponent_HGroup1_c(),this._LevelBarComponent_Group4_c(),this._LevelBarComponent_Group5_i()];
         if(!_loc2_)
         {
            §§goto(addr75);
         }
         addr85:
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _LevelBarComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._LevelBarComponent_BriskImageDynaLib1_c(),this._LevelBarComponent_BriskImageDynaLib2_c(),this._LevelBarComponent_BriskImageDynaLib3_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr82);
            }
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _LevelBarComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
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
            addr59:
            _loc1_.document = this;
            §§goto(addr62);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbar_left";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr62:
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _LevelBarComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_)
            {
            }
            _loc1_.percentHeight = 100;
            addr56:
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr86);
         }
         _loc1_.dynaBmpSourceName = "mainhud_outerbar_middle";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr56);
      }
      
      private function _LevelBarComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "mainhud_outerbar_right";
               if(_loc2_)
               {
               }
               addr47:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr47);
               }
            }
         }
         return _loc1_;
      }
      
      private function _LevelBarComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.left = 5;
            if(_loc2_)
            {
               _loc1_.percentWidth = 23;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr82:
               _loc1_.document = this;
               §§goto(addr85);
            }
            _loc1_.verticalCenter = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._LevelBarComponent_HGroup2_c(),this._LevelBarComponent_VGroup1_c()];
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            addr85:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr82);
            }
         }
         §§goto(addr82);
      }
      
      private function _LevelBarComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               addr65:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._LevelBarComponent_BriskImageDynaLib4_c(),this._LevelBarComponent_BriskImageDynaLib5_c(),this._LevelBarComponent_BriskImageDynaLib6_c()];
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr65);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _LevelBarComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_left";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _LevelBarComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_middle";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.percentHeight = 100;
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr71);
                  }
               }
            }
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _LevelBarComponent_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_right";
               if(_loc3_)
               {
               }
               addr47:
               _loc1_.document = this;
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr47);
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _LevelBarComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.height = 16;
                  if(!_loc3_)
                  {
                     _loc1_.paddingRight = 0;
                     if(!_loc3_)
                     {
                        _loc1_.paddingLeft = 22;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr93);
                     }
                  }
               }
               addr73:
               _loc1_.mxmlContent = [this._LevelBarComponent_LocaLabel1_i()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr93);
               }
            }
            _loc1_.document = this;
            §§goto(addr93);
         }
         _loc1_.paddingTop = 2;
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
            }
            addr93:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _LevelBarComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.styleName = "progressBarLabel";
            if(!_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "leveLabel";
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
               addr68:
               this.leveLabel = _loc1_;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr84);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr68);
         }
         addr78:
         BindingManager.executeBindings(this,"leveLabel",this.leveLabel);
         addr84:
         return _loc1_;
      }
      
      private function _LevelBarComponent_Group5_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.right = 5;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 74;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.mxmlContent = [this._LevelBarComponent_HUDProgressBarComponent1_i()];
                     if(!_loc2_)
                     {
                        _loc1_.id = "progressGroup";
                        if(_loc2_ && _loc3_)
                        {
                        }
                        §§goto(addr117);
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr111);
         }
         this.progressGroup = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr111:
            BindingManager.executeBindings(this,"progressGroup",this.progressGroup);
            §§goto(addr117);
         }
         addr117:
         return _loc1_;
      }
      
      private function _LevelBarComponent_HUDProgressBarComponent1_i() : HUDProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HUDProgressBarComponent = new HUDProgressBarComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dividerCount = 4;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr84:
                  this.levelProgressBar = _loc1_;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            _loc1_.id = "levelProgressBar";
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr79);
                  }
                  addr100:
                  return _loc1_;
               }
               §§goto(addr84);
            }
         }
         BindingManager.executeBindings(this,"levelProgressBar",this.levelProgressBar);
         §§goto(addr84);
      }
      
      private function _LevelBarComponent_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.left = 0;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "mainhud_icon_level";
                  if(_loc3_)
                  {
                     _loc1_.dynaLibName = "gui_main_hud";
                     if(_loc3_ || _loc2_)
                     {
                     }
                     addr57:
                     _loc1_.id = "levelStarIcon";
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr100);
               }
               §§goto(addr84);
            }
            _loc1_.visible = true;
            if(_loc3_)
            {
               §§goto(addr57);
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr84);
            }
            addr84:
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr89:
               this.levelStarIcon = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr100);
            }
            BindingManager.executeBindings(this,"levelStarIcon",this.levelStarIcon);
            addr100:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _LevelBarComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc2_)
            {
               §§push(§§newactivation());
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Array
                        {
                           var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                           return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                        },null,"leveLabel.filters");
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(§§newactivation());
                           if(!_loc2_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_ || _loc1_)
                              {
                                 §§push(1);
                              }
                           }
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Array
                     {
                        var _loc1_:* = HUDProgressBarComponent.LEVEL_COLOURS;
                        return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                     },null,"levelProgressBar.gradientColours");
                  }
                  §§goto(addr89);
               }
            }
            §§push(§§newactivation());
         }
         addr89:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get leveLabel() : LocaLabel
      {
         return this._1685398036leveLabel;
      }
      
      public function set leveLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1685398036leveLabel;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1685398036leveLabel = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leveLabel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelProgressBar() : HUDProgressBarComponent
      {
         return this._1194071934levelProgressBar;
      }
      
      public function set levelProgressBar(param1:HUDProgressBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1194071934levelProgressBar;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1194071934levelProgressBar = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelProgressBar",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get levelStarIcon() : BriskImageDynaLib
      {
         return this._1981580913levelStarIcon;
      }
      
      public function set levelStarIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1981580913levelStarIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1981580913levelStarIcon = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelStarIcon",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressGroup() : Group
      {
         return this._758945874progressGroup;
      }
      
      public function set progressGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._758945874progressGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._758945874progressGroup = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressGroup",_loc2_,param1));
         addr63:
      }
   }
}

