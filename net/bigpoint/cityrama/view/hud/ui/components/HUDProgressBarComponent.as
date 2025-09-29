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
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class HUDProgressBarComponent extends Group implements IBindingClient
   {
      public static const ENERGY_COLOURS:Array;
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         ENERGY_COLOURS = [10218751,51699,1103359];
         if(_loc1_)
         {
         }
         §§goto(addr38);
      }
      
      public static const HAPPINESS_COLOURS:Array = [14152339,9492739,10478869];
      
      if(!_loc2_)
      {
         §§goto(addr38);
      }
      addr38:
      
      public static const LEVEL_COLOURS:Array = [16638862,16626434,16760328];
      
      public var _HUDProgressBarComponent_HGroup2:HGroup;
      
      private var _1766862153bottomGradientEntry:GradientEntry;
      
      private var _1232143642dividerGroup:Group;
      
      private var _1856344179middleGradientEntry:GradientEntry;
      
      private var _717533617progressRect:Rect;
      
      private var _1318318899staticBG:HGroup;
      
      private var _1193926707topGradientEntry:GradientEntry;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var revertProgress:Boolean;
      
      private var _progress:Number;
      
      private var _dividerAsset:BriskDynaVo;
      
      private var _dividerCount:uint = 0;
      
      private var _gradientColours:Array;
      
      private var _dividerBuilt:Boolean;
      
      private var _progressDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function HUDProgressBarComponent()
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
            if(!(_loc4_ && Boolean(this)))
            {
               §§pop().§§slot[3] = §§pop();
               addr79:
               if(_loc3_)
               {
                  addr151:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_hud_ui_components_HUDProgressBarComponentWatcherSetupUtil");
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(§§newactivation());
                     if(_loc3_ || _loc2_)
                     {
                        addr178:
                        §§pop().§§slot[5]["init"](null);
                        if(_loc3_)
                        {
                           addr190:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return HUDProgressBarComponent[param1];
                           },bindings,watchers);
                           if(_loc3_)
                           {
                              addr201:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc3_ || _loc2_)
                              {
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc3_ || _loc2_)
                                 {
                                    addr245:
                                    this.percentWidth = 100;
                                    if(_loc4_ && _loc1_)
                                    {
                                    }
                                 }
                                 addr292:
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
                                             if(!_loc3_)
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(!_loc4_)
                                             {
                                                §§push(§§pop().§§slot[4]);
                                                if(_loc3_)
                                                {
                                                   §§push(uint(§§pop() + 1));
                                                   if(!_loc3_)
                                                   {
                                                      continue loop2;
                                                   }
                                                }
                                                §§push(§§newactivation());
                                                if(!(_loc4_ && _loc2_))
                                                {
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(_loc4_ && _loc3_)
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
                           addr255:
                           this.minWidth = 0;
                           if(_loc3_ || _loc3_)
                           {
                           }
                           addr281:
                           this.addEventListener("creationComplete",this.___HUDProgressBarComponent_Group1_creationComplete);
                           if(_loc4_)
                           {
                           }
                           §§goto(addr292);
                        }
                        this.mxmlContent = [this._HUDProgressBarComponent_HGroup1_i(),this._HUDProgressBarComponent_Group2_c(),this._HUDProgressBarComponent_HGroup2_i()];
                        if(!(_loc4_ && _loc1_))
                        {
                           §§goto(addr281);
                        }
                     }
                  }
                  §§push(§§newactivation());
               }
               mx_internal::_document = this;
               if(!(_loc4_ && _loc1_))
               {
                  addr93:
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§pop().§§slot[1] = this._HUDProgressBarComponent_bindingsSetup();
                     if(_loc3_)
                     {
                        addr107:
                        §§push(§§newactivation());
                        if(!_loc4_)
                        {
                           §§pop().§§slot[2] = [];
                           if(!_loc4_)
                           {
                              §§push(§§newactivation());
                              if(_loc3_ || _loc2_)
                              {
                                 §§pop().§§slot[3] = this;
                                 if(_loc3_ || Boolean(this))
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(_loc3_ || _loc2_)
                                       {
                                          addr143:
                                          §§push(§§newactivation());
                                          if(_loc4_ && Boolean(this))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr190);
                              }
                              §§goto(addr178);
                           }
                           §§goto(addr201);
                        }
                     }
                     §§goto(addr255);
                  }
                  §§goto(addr151);
               }
               §§goto(addr178);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_ || _loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && _loc1_))
                        {
                           super();
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr79);
                           }
                           §§goto(addr245);
                        }
                        §§goto(addr107);
                     }
                     §§goto(addr93);
                  }
                  §§goto(addr178);
               }
               §§goto(addr201);
            }
            §§goto(addr143);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr292);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || HUDProgressBarComponent)
         {
            HUDProgressBarComponent._watcherSetupUtil = param1;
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
         addr36:
         this.__moduleFactoryInitialized = true;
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
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!this._gradientColours)
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._gradientColours = [8421504,10526880,2105376];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr66);
            }
            this.setGradientColours();
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr66);
         }
         this.dividerGroup.percentWidth = 100;
         addr66:
      }
      
      public function get progress() : Number
      {
         return this._progress;
      }
      
      public function set progress(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 != this.progress)
            {
               if(_loc2_ || Boolean(param1))
               {
               }
               addr38:
               this._progress = param1;
               if(_loc2_ || Boolean(param1))
               {
                  addr55:
                  if(this.revertProgress)
                  {
                     if(_loc2_)
                     {
                        this._progress = 1 - this._progress;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  invalidateProperties();
               }
            }
            return;
         }
         this._progressDirty = true;
         if(_loc2_)
         {
            §§goto(addr38);
         }
         §§goto(addr55);
      }
      
      public function set dividerCount(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._dividerCount = param1;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr40);
         }
         invalidateProperties();
         addr40:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc2_)
            {
               §§push(this._dividerBuilt);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(!§§pop());
                  if(!(_loc1_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(!_loc1_)
                           {
                              §§push(this._dividerCount > 0);
                              if(_loc1_)
                              {
                              }
                           }
                           §§goto(addr108);
                        }
                     }
                  }
                  addr88:
                  if(§§pop())
                  {
                     if(_loc2_ || _loc2_)
                     {
                        addr96:
                        this._progressDirty = false;
                        if(_loc1_)
                        {
                        }
                     }
                     this.progressRect.percentWidth = this._progress * 100;
                  }
                  §§goto(addr108);
               }
               if(§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr96);
               }
            }
            this.setDivider();
            if(_loc1_ && _loc2_)
            {
            }
            addr108:
            return;
         }
         §§goto(addr88);
         §§push(this._progressDirty);
      }
      
      public function get pixelBounds() : Rectangle
      {
         return this.progressRect.transform.pixelBounds;
      }
      
      private function setDivider() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         var _loc2_:int = 0;
         if(_loc4_)
         {
            if(this.dividerGroup.width > 0)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this.dividerGroup.removeAllElements();
                  if(_loc4_)
                  {
                  }
                  addr48:
                  this._dividerAsset = new BriskDynaVo("gui_main_hud","mainhud_divider");
                  if(_loc4_)
                  {
                     addr56:
                     _loc2_ = 1;
                  }
               }
               addr58:
               while(_loc2_ <= this._dividerCount)
               {
                  _loc1_ = new BriskImageDynaLib();
                  if(_loc4_ || _loc3_)
                  {
                     _loc1_.briskDynaVo = this._dividerAsset;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this.dividerGroup.addElement(_loc1_);
                        if(!(_loc4_ || Boolean(_loc1_)))
                        {
                           continue;
                        }
                        _loc1_.left = _loc2_ * (this.dividerGroup.width / (this._dividerCount + 1));
                        if(!(_loc4_ || Boolean(_loc2_)))
                        {
                           continue;
                        }
                     }
                  }
                  _loc2_++;
               }
               if(_loc4_)
               {
                  this._dividerBuilt = true;
                  if(_loc3_)
                  {
                  }
               }
            }
            else
            {
               this.dividerGroup.addEventListener(FlexEvent.CREATION_COMPLETE,this.onDividerGroupCreated);
            }
            return;
         }
         if(!this._dividerAsset)
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr48);
            }
            §§goto(addr58);
         }
         §§goto(addr56);
      }
      
      private function onDividerGroupCreated(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.dividerGroup.removeEventListener(FlexEvent.CREATION_COMPLETE,this.onDividerGroupCreated);
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr39);
         }
         this.setDivider();
         addr39:
      }
      
      public function set gradientColours(param1:Array) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            if(param1 != this._gradientColours)
            {
               if(_loc2_ || Boolean(this))
               {
                  this._gradientColours = param1;
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.setGradientColours();
         addr50:
      }
      
      private function setGradientColours() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(this._gradientColours.length > 2)
            {
               if(_loc1_ || Boolean(this))
               {
                  this.topGradientEntry.color = this._gradientColours[0];
                  if(_loc2_)
                  {
                  }
               }
               addr69:
               this.bottomGradientEntry.color = this._gradientColours[2];
            }
            §§goto(addr76);
         }
         this.middleGradientEntry.color = this._gradientColours[1];
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr69);
         }
         addr76:
      }
      
      private function _HUDProgressBarComponent_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._HUDProgressBarComponent_BriskImageDynaLib1_c(),this._HUDProgressBarComponent_BriskImageDynaLib2_c(),this._HUDProgressBarComponent_BriskImageDynaLib3_c()];
            if(!(_loc2_ && _loc2_))
            {
               addr53:
               _loc1_.id = "staticBG";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr70:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr80:
                        BindingManager.executeBindings(this,"staticBG",this.staticBG);
                     }
                  }
                  addr75:
                  this.staticBG = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr80);
                  }
               }
               return _loc1_;
            }
            §§goto(addr70);
         }
         §§goto(addr75);
      }
      
      private function _HUDProgressBarComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_left";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.width = 5;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr82);
               }
               §§goto(addr79);
            }
            §§goto(addr69);
         }
         _loc1_.height = 16;
         if(!(_loc2_ && _loc3_))
         {
            addr69:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr79:
                  _loc1_.document = this;
                  §§goto(addr82);
               }
            }
            addr82:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _HUDProgressBarComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_middle";
               if(_loc3_ || _loc3_)
               {
               }
               addr64:
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr74:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr64);
            }
            §§goto(addr74);
         }
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_right";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.width = 5;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               _loc1_.height = 16;
               if(_loc2_ || Boolean(this))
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
      
      private function _HUDProgressBarComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.left = 1;
            if(_loc2_)
            {
            }
            §§goto(addr37);
         }
         _loc1_.top = 1;
         if(_loc3_)
         {
            §§goto(addr37);
         }
         addr37:
         _loc1_.right = 1;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._HUDProgressBarComponent_Rect1_i()];
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_Rect1_i() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 14;
               if(_loc2_)
               {
                  _loc1_.bottomLeftRadiusX = 3;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr141);
               }
               _loc1_.bottomLeftRadiusY = 3;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.bottomRightRadiusX = 1;
                  if(_loc2_)
                  {
                  }
                  addr96:
                  _loc1_.topRightRadiusY = 3;
                  if(!_loc3_)
                  {
                     _loc1_.fill = this._HUDProgressBarComponent_LinearGradient1_c();
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr141);
                  }
               }
               addr119:
               _loc1_.initialized(this,"progressRect");
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr130);
               }
            }
            _loc1_.bottomRightRadiusY = 3;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.topLeftRadiusX = 1;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.topLeftRadiusY = 3;
                  if(_loc2_)
                  {
                     _loc1_.topRightRadiusX = 1;
                     if(_loc2_)
                     {
                        §§goto(addr96);
                     }
                     §§goto(addr119);
                  }
               }
            }
            addr130:
            this.progressRect = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr141);
         }
         BindingManager.executeBindings(this,"progressRect",this.progressRect);
         addr141:
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LinearGradient = new LinearGradient();
         if(!_loc3_)
         {
            _loc1_.rotation = 90;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.entries = [this._HUDProgressBarComponent_GradientEntry1_i(),this._HUDProgressBarComponent_GradientEntry2_i(),this._HUDProgressBarComponent_GradientEntry3_i()];
            }
         }
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_GradientEntry1_i() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc2_ || _loc2_)
         {
            _loc1_.color = 8421504;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.ratio = 0.25;
         if(!(_loc3_ && _loc2_))
         {
            this.topGradientEntry = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr69);
         }
         BindingManager.executeBindings(this,"topGradientEntry",this.topGradientEntry);
         addr69:
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_GradientEntry2_i() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.color = 10526880;
            if(!_loc2_)
            {
               this.middleGradientEntry = _loc1_;
               if(_loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"middleGradientEntry",this.middleGradientEntry);
         }
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_GradientEntry3_i() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.color = 2105376;
            if(!(_loc2_ && Boolean(this)))
            {
               this.bottomGradientEntry = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr60);
         }
         BindingManager.executeBindings(this,"bottomGradientEntry",this.bottomGradientEntry);
         addr60:
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._HUDProgressBarComponent_Group3_i()];
                  if(_loc3_)
                  {
                     _loc1_.id = "_HUDProgressBarComponent_HGroup2";
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr92);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr92);
               }
            }
         }
         this._HUDProgressBarComponent_HGroup2 = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"_HUDProgressBarComponent_HGroup2",this._HUDProgressBarComponent_HGroup2);
         }
         addr92:
         return _loc1_;
      }
      
      private function _HUDProgressBarComponent_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "dividerGroup";
            if(_loc2_)
            {
            }
            §§goto(addr59);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         addr59:
         this.dividerGroup = _loc1_;
         if(_loc3_)
         {
            addr64:
            BindingManager.executeBindings(this,"dividerGroup",this.dividerGroup);
         }
         return _loc1_;
      }
      
      public function ___HUDProgressBarComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _HUDProgressBarComponent_bindingsSetup() : Array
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
               if(!_loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(0);
                     if(_loc3_ || Boolean(this))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return this.staticBG.width;
                        },null,"_HUDProgressBarComponent_HGroup2.width");
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(§§newactivation());
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr85:
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return this.staticBG.width - 3;
                     },null,"dividerGroup.width");
                  }
                  §§goto(addr94);
               }
               addr93:
               addr94:
               return §§pop();
               §§push(§§pop().§§slot[1]);
            }
            §§goto(addr93);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§goto(addr85);
            §§push(1);
         }
         §§goto(addr94);
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomGradientEntry() : GradientEntry
      {
         return this._1766862153bottomGradientEntry;
      }
      
      public function set bottomGradientEntry(param1:GradientEntry) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1766862153bottomGradientEntry;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomGradientEntry",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1766862153bottomGradientEntry = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get dividerGroup() : Group
      {
         return this._1232143642dividerGroup;
      }
      
      public function set dividerGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1232143642dividerGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1232143642dividerGroup = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dividerGroup",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get middleGradientEntry() : GradientEntry
      {
         return this._1856344179middleGradientEntry;
      }
      
      public function set middleGradientEntry(param1:GradientEntry) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1856344179middleGradientEntry;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1856344179middleGradientEntry = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleGradientEntry",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get progressRect() : Rect
      {
         return this._717533617progressRect;
      }
      
      public function set progressRect(param1:Rect) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._717533617progressRect;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressRect",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._717533617progressRect = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get staticBG() : HGroup
      {
         return this._1318318899staticBG;
      }
      
      public function set staticBG(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1318318899staticBG;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticBG",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1318318899staticBG = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get topGradientEntry() : GradientEntry
      {
         return this._1193926707topGradientEntry;
      }
      
      public function set topGradientEntry(param1:GradientEntry) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1193926707topGradientEntry;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1193926707topGradientEntry = param1;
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topGradientEntry",_loc2_,param1));
         addr72:
      }
   }
}

