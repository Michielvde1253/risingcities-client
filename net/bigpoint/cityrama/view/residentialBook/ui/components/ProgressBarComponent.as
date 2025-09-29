package net.bigpoint.cityrama.view.residentialBook.ui.components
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
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class ProgressBarComponent extends Group implements IBindingClient
   {
      public static const BLUE_BAR:Array;
      
      public static const GREEN_BAR:Array;
      
      public static const YELLOW_BAR:Array;
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         BLUE_BAR = [10218751,51699,1103359];
         if(!_loc1_)
         {
            GREEN_BAR = [14152339,9492739,10478869];
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr65);
         }
         YELLOW_BAR = [16638862,16626434,16760328];
         if(_loc2_)
         {
         }
         §§goto(addr65);
      }
      
      public static const RED_BAR:Array = [16755616,16143924,16138005];
      
      addr65:
      
      public var _ProgressBarComponent_HGroup2:HGroup;
      
      private var _1766862153bottomGradientEntry:GradientEntry;
      
      private var _1232143642dividerGroup:Group;
      
      private var _1184053038labelDisplay:LocaLabel;
      
      private var _1856344179middleGradientEntry:GradientEntry;
      
      private var _717533617progressRect:Rect;
      
      private var _2011710186sparkle:BriskImageDynaLib;
      
      private var _1318318899staticBG:HGroup;
      
      private var _1193926707topGradientEntry:GradientEntry;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var revertProgress:Boolean;
      
      private var _label:String;
      
      private var _progress:Number;
      
      private var _dividerAsset:BriskDynaVo;
      
      private var _dividerCount:uint = 0;
      
      private var _dividerBuilt:Boolean;
      
      private var _gradientColours:Array;
      
      private var _progressDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ProgressBarComponent()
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
            if(_loc4_ || _loc2_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc1_))
               {
                  addr97:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[1] = this._ProgressBarComponent_bindingsSetup();
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr137:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_residentialBook_ui_components_ProgressBarComponentWatcherSetupUtil");
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(§§newactivation());
                        if(_loc4_ || _loc3_)
                        {
                           addr164:
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_ || Boolean(this))
                           {
                              addr181:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return ProgressBarComponent[param1];
                              },bindings,watchers);
                              if(_loc4_)
                              {
                              }
                              addr268:
                              §§push(§§newactivation());
                           }
                        }
                        §§pop().§§slot[4] = 0;
                        addr272:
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
                                    if(!(_loc4_ || Boolean(this)))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!_loc4_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc3_ && Boolean(this))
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
                     addr231:
                     this.percentWidth = 100;
                     if(_loc4_)
                     {
                        addr236:
                        this.mxmlContent = [this._ProgressBarComponent_HGroup1_i(),this._ProgressBarComponent_Group2_c(),this._ProgressBarComponent_LocaLabel1_i(),this._ProgressBarComponent_BriskImageDynaLib4_i(),this._ProgressBarComponent_HGroup2_i()];
                        if(_loc4_ || _loc1_)
                        {
                           addr256:
                           this.addEventListener("creationComplete",this.___ProgressBarComponent_Group1_creationComplete);
                           if(_loc3_ && _loc1_)
                           {
                           }
                        }
                        §§goto(addr272);
                     }
                     §§goto(addr268);
                  }
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(_loc4_)
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(!(_loc3_ && _loc1_))
                     {
                        §§goto(addr231);
                     }
                     §§goto(addr256);
                  }
                  §§goto(addr236);
               }
               addr71:
               super();
               if(!(_loc3_ && _loc3_))
               {
                  addr80:
                  mx_internal::_document = this;
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr97);
                     }
                  }
                  §§goto(addr256);
               }
               if(_watcherSetupUtil == null)
               {
                  if(!_loc3_)
                  {
                     addr134:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§goto(addr137);
                     }
                     §§goto(addr164);
                  }
                  §§goto(addr268);
               }
               §§goto(addr181);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                           §§goto(addr71);
                        }
                     }
                     §§goto(addr256);
                  }
                  §§goto(addr80);
               }
               §§goto(addr181);
            }
            §§goto(addr272);
         }
         §§pop().§§slot[2] = [];
         if(_loc4_ || _loc1_)
         {
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§pop().§§slot[3] = this;
               if(_loc4_)
               {
                  §§goto(addr71);
               }
               §§goto(addr236);
            }
            §§goto(addr164);
         }
         §§goto(addr134);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            ProgressBarComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.setGradientColours();
            if(!_loc2_)
            {
               this.labelDisplay.filters = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
               if(_loc2_)
               {
               }
            }
            this.dividerGroup.percentWidth = 100;
         }
      }
      
      public function get progress() : Number
      {
         return this._progress;
      }
      
      public function set progress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 != this.progress)
            {
               if(!_loc2_)
               {
                  this._progressDirty = true;
                  if(_loc3_ || _loc2_)
                  {
                     this._progress = param1;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(this.revertProgress)
                        {
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                     }
                  }
               }
               this._progress = 1 - this._progress;
               if(_loc3_)
               {
               }
            }
            §§goto(addr76);
         }
         this.commitProperties();
         addr76:
      }
      
      public function set dividerAsset(param1:BriskDynaVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._dividerAsset = param1;
            if(_loc3_)
            {
               invalidateProperties();
            }
         }
      }
      
      public function set dividerCount(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._dividerCount = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr27);
         }
         invalidateProperties();
         addr27:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.commitProperties();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this._dividerBuilt);
               if(_loc1_)
               {
                  §§push(!§§pop());
                  if(_loc1_)
                  {
                     §§push(§§pop());
                     if(!(_loc2_ && _loc1_))
                     {
                        if(§§pop())
                        {
                           if(!(_loc2_ && _loc2_))
                           {
                              §§pop();
                              §§goto(addr150);
                           }
                        }
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop();
                           if(_loc2_ && Boolean(this))
                           {
                           }
                           §§goto(addr128);
                        }
                     }
                     §§goto(addr104);
                  }
                  §§goto(addr130);
               }
               §§goto(addr101);
            }
            §§push(this._dividerAsset == null);
            if(_loc1_)
            {
               addr101:
               §§push(!§§pop());
               if(_loc1_)
               {
                  §§goto(addr104);
               }
               §§goto(addr130);
            }
            addr130:
            if(§§pop())
            {
               if(!(_loc2_ && _loc1_))
               {
                  this._progressDirty = false;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr150);
         }
         this.progressRect.percentWidth = this._progress * 100;
         addr150:
         if(_loc1_ || Boolean(this))
         {
            §§push(this._dividerCount > 0);
            if(_loc2_ && Boolean(this))
            {
            }
            addr104:
            if(§§pop())
            {
               if(!(_loc2_ && _loc2_))
               {
                  this.setDivider();
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            addr128:
            §§push(this._progressDirty);
         }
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
               if(_loc4_)
               {
               }
               addr35:
               while(_loc2_ <= this._dividerCount)
               {
                  _loc1_ = new BriskImageDynaLib();
                  if(_loc4_)
                  {
                     _loc1_.briskDynaVo = this._dividerAsset;
                     if(!_loc3_)
                     {
                        this.dividerGroup.addElement(_loc1_);
                        if(_loc3_)
                        {
                        }
                     }
                     _loc1_.left = _loc2_ * (this.dividerGroup.width / (this._dividerCount + 1));
                     if(_loc3_ && Boolean(this))
                     {
                        continue;
                     }
                  }
                  _loc2_++;
               }
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  this._dividerBuilt = true;
                  if(_loc4_)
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
         this.dividerGroup.removeAllElements();
         if(_loc4_)
         {
            _loc2_ = 1;
         }
         §§goto(addr35);
      }
      
      private function onDividerGroupCreated(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.dividerGroup.removeEventListener(FlexEvent.CREATION_COMPLETE,this.onDividerGroupCreated);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr31);
         }
         this.setDivider();
         addr31:
      }
      
      public function get label() : String
      {
         return this._label;
      }
      
      public function set label(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._label = param1;
            if(_loc2_)
            {
            }
            §§goto(addr31);
         }
         this.labelDisplay.text = this._label;
         addr31:
      }
      
      public function set barColours(param1:Array) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(RandomUtilities.isUnEqual(param1,this._gradientColours))
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr42);
         }
         this._gradientColours = param1;
         if(_loc2_ || _loc3_)
         {
            this.setGradientColours();
         }
         addr42:
      }
      
      private function setGradientColours() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._gradientColours);
            if(_loc2_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr52);
               }
               §§pop();
               if(_loc2_ || Boolean(this))
               {
                  §§push(this._gradientColours);
               }
            }
            addr52:
            if(§§pop())
            {
               if(!(_loc1_ && _loc1_))
               {
                  this.topGradientEntry.color = this._gradientColours[0];
                  if(_loc2_)
                  {
                     this.middleGradientEntry.color = this._gradientColours[1];
                     if(!(_loc1_ && Boolean(this)))
                     {
                        this.bottomGradientEntry.color = this._gradientColours[2];
                        if(_loc1_)
                        {
                        }
                     }
                  }
               }
            }
            else
            {
               this._gradientColours = BLUE_BAR;
               if(_loc2_)
               {
               }
            }
            return;
            §§push(§§pop().length == 3);
         }
         this.setGradientColours();
         §§goto(addr52);
      }
      
      private function _ProgressBarComponent_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ProgressBarComponent_BriskImageDynaLib1_c(),this._ProgressBarComponent_BriskImageDynaLib2_c(),this._ProgressBarComponent_BriskImageDynaLib3_c()];
                  if(_loc3_)
                  {
                     _loc1_.id = "staticBG";
                     if(_loc3_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr106);
                  }
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               addr90:
               this.staticBG = _loc1_;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr106);
            }
         }
         BindingManager.executeBindings(this,"staticBG",this.staticBG);
         addr106:
         return _loc1_;
      }
      
      private function _ProgressBarComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "timer_bar_left";
               if(_loc2_)
               {
                  _loc1_.width = 8;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr68);
               }
            }
         }
         _loc1_.height = 25;
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr68);
               }
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProgressBarComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "timer_bar_middle";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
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
         _loc1_.percentHeight = 100;
         if(_loc3_ && Boolean(_loc1_))
         {
         }
         §§goto(addr68);
      }
      
      private function _ProgressBarComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "timer_bar_right";
               if(_loc3_ || _loc3_)
               {
               }
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr79);
         }
         _loc1_.width = 9;
         if(!_loc2_)
         {
            _loc1_.height = 25;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr69);
         }
         addr79:
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _ProgressBarComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.left = 4;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.top = 4;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.right = 4;
                  if(_loc2_)
                  {
                  }
               }
               addr90:
               _loc1_.document = this;
            }
            §§goto(addr93);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._ProgressBarComponent_Rect1_i()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            addr93:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _ProgressBarComponent_Rect1_i() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 17;
               if(_loc2_)
               {
               }
               §§goto(addr92);
            }
            _loc1_.radiusX = 4;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.radiusY = 4;
               if(!_loc2_)
               {
                  _loc1_.fill = this._ProgressBarComponent_LinearGradient1_c();
                  if(_loc3_)
                  {
                     _loc1_.initialized(this,"progressRect");
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               this.progressRect = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr92);
         }
         BindingManager.executeBindings(this,"progressRect",this.progressRect);
         addr92:
         return _loc1_;
      }
      
      private function _ProgressBarComponent_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradient = new LinearGradient();
         if(_loc3_)
         {
            _loc1_.rotation = 90;
            if(_loc3_)
            {
               _loc1_.entries = [this._ProgressBarComponent_GradientEntry1_i(),this._ProgressBarComponent_GradientEntry2_i(),this._ProgressBarComponent_GradientEntry3_i()];
            }
         }
         return _loc1_;
      }
      
      private function _ProgressBarComponent_GradientEntry1_i() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc2_)
         {
            _loc1_.color = 10218751;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.ratio = 0.25;
         if(_loc2_)
         {
            this.topGradientEntry = _loc1_;
            if(_loc2_)
            {
               BindingManager.executeBindings(this,"topGradientEntry",this.topGradientEntry);
            }
         }
         addr52:
         return _loc1_;
      }
      
      private function _ProgressBarComponent_GradientEntry2_i() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc3_ || _loc2_)
         {
            _loc1_.color = 51699;
            if(!_loc2_)
            {
               this.middleGradientEntry = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr48);
         }
         BindingManager.executeBindings(this,"middleGradientEntry",this.middleGradientEntry);
         addr48:
         return _loc1_;
      }
      
      private function _ProgressBarComponent_GradientEntry3_i() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.color = 1103359;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr64);
         }
         this.bottomGradientEntry = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"bottomGradientEntry",this.bottomGradientEntry);
         }
         addr64:
         return _loc1_;
      }
      
      private function _ProgressBarComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc3_)
               {
               }
               addr50:
               _loc1_.styleName = "progressBarLabel";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.setStyle("paddingLeft",4);
                     if(!_loc2_)
                     {
                        _loc1_.setStyle("paddingRight",4);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr143);
                     }
                     addr110:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                        §§goto(addr143);
                     }
                     this.labelDisplay = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr143);
                  }
                  BindingManager.executeBindings(this,"labelDisplay",this.labelDisplay);
                  §§goto(addr143);
               }
               _loc1_.id = "labelDisplay";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr110);
            }
            _loc1_.height = 17;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr50);
               }
               §§goto(addr110);
            }
            addr143:
            return _loc1_;
         }
         _loc1_.setStyle("paddingTop",4);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr50);
         }
         §§goto(addr110);
      }
      
      private function _ProgressBarComponent_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(!_loc3_)
               {
                  _loc1_.visible = false;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr71:
                  _loc1_.id = "sparkle";
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                           addr98:
                           _loc1_.document = this;
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               this.sparkle = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr119);
            }
            _loc1_.top = -7;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.left = -5;
               if(!_loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc2_ || Boolean(this))
                  {
                     §§goto(addr71);
                  }
               }
            }
            §§goto(addr98);
         }
         BindingManager.executeBindings(this,"sparkle",this.sparkle);
         addr119:
         return _loc1_;
      }
      
      private function _ProgressBarComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.paddingLeft = 2;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.paddingRight = 2;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               addr106:
               this._ProgressBarComponent_HGroup2 = _loc1_;
               if(_loc3_)
               {
                  addr111:
                  BindingManager.executeBindings(this,"_ProgressBarComponent_HGroup2",this._ProgressBarComponent_HGroup2);
               }
            }
            _loc1_.mxmlContent = [this._ProgressBarComponent_Group3_i()];
            if(!_loc2_)
            {
               _loc1_.id = "_ProgressBarComponent_HGroup2";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     §§goto(addr111);
                  }
                  §§goto(addr106);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProgressBarComponent_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.id = "dividerGroup";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr75);
               }
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr69);
         }
         this.dividerGroup = _loc1_;
         if(_loc3_)
         {
            addr69:
            BindingManager.executeBindings(this,"dividerGroup",this.dividerGroup);
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      public function ___ProgressBarComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _ProgressBarComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return staticBG.width;
                        },null,"_ProgressBarComponent_HGroup2.width");
                        if(!(_loc2_ && _loc1_))
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                     }
                     addr85:
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return staticBG.width - 4;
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
         if(_loc3_ || Boolean(this))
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
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1766862153bottomGradientEntry = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomGradientEntry",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get dividerGroup() : Group
      {
         return this._1232143642dividerGroup;
      }
      
      public function set dividerGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1232143642dividerGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1232143642dividerGroup = param1;
                  if(_loc3_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dividerGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get labelDisplay() : LocaLabel
      {
         return this._1184053038labelDisplay;
      }
      
      public function set labelDisplay(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1184053038labelDisplay;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1184053038labelDisplay = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelDisplay",_loc2_,param1));
         addr73:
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
               if(_loc4_ || _loc3_)
               {
                  this._1856344179middleGradientEntry = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleGradientEntry",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressRect() : Rect
      {
         return this._717533617progressRect;
      }
      
      public function set progressRect(param1:Rect) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._717533617progressRect;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._717533617progressRect = param1;
                  if(_loc4_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressRect",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get sparkle() : BriskImageDynaLib
      {
         return this._2011710186sparkle;
      }
      
      public function set sparkle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2011710186sparkle;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2011710186sparkle = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sparkle",_loc2_,param1));
         addr68:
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1318318899staticBG = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"staticBG",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1193926707topGradientEntry = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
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

