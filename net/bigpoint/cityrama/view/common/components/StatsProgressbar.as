package net.bigpoint.cityrama.view.common.components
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
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.StatsProgressBarTraitThresholdsVo;
   import net.bigpoint.cityrama.view.schoolBook.ui.events.SchoolBookEvent;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   use namespace mx_internal;
   
   public class StatsProgressbar extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1232143642dividerGroup:HGroup;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _563971436plusButton:MultistateButton;
      
      private var _1131540166progressbar:HGroup;
      
      private var _2131975515traitHGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:Number = 1;
      
      private var _dataIsDirty:Boolean = false;
      
      private var _creationCompleted:Boolean = false;
      
      private var _type:String;
      
      private var _traitThresholds:Vector.<StatsProgressBarTraitThresholdsVo>;
      
      private var _thresholdsChanged:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function StatsProgressbar()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc3_))
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc2_))
               {
                  addr137:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc2_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_components_StatsProgressbarWatcherSetupUtil");
                  if(_loc4_)
                  {
                     addr151:
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        addr154:
                        §§pop().§§slot[5]["init"](null);
                        if(!(_loc3_ && _loc3_))
                        {
                           addr171:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return StatsProgressbar[param1];
                           },bindings,watchers);
                           if(!_loc3_)
                           {
                              addr182:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 addr204:
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(_loc4_)
                                 {
                                 }
                              }
                           }
                           addr221:
                           this.mxmlContent = [this._StatsProgressbar_HGroup1_c()];
                           if(_loc3_ && _loc1_)
                           {
                           }
                        }
                        addr249:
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
                                    if(_loc3_ && Boolean(this))
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_ || _loc3_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(_loc4_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc4_)
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(!_loc4_)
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
                     §§pop().§§slot[4] = 0;
                     §§goto(addr249);
                  }
                  this.addEventListener("creationComplete",this.___StatsProgressbar_Group1_creationComplete);
                  if(_loc4_ || _loc3_)
                  {
                     addr245:
                     §§goto(addr246);
                     §§push(§§newactivation());
                  }
                  §§goto(addr249);
               }
               addr71:
               this.mx_internal::_bindingsBeginWithWord = {};
               if(_loc4_ || Boolean(this))
               {
                  super();
                  if(_loc4_ || _loc3_)
                  {
                     mx_internal::_document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr245);
                  }
                  §§goto(addr151);
               }
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               §§goto(addr154);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        §§goto(addr71);
                     }
                     §§goto(addr204);
                  }
                  addr121:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§pop().§§slot[3] = this;
                     if(_loc4_)
                     {
                        if(_watcherSetupUtil == null)
                        {
                           if(_loc4_)
                           {
                           }
                           §§goto(addr221);
                        }
                        §§goto(addr171);
                     }
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§goto(addr137);
                     }
                     §§goto(addr151);
                  }
                  §§goto(addr154);
               }
               §§goto(addr137);
            }
            §§goto(addr182);
         }
         §§pop().§§slot[1] = this._StatsProgressbar_bindingsSetup();
         if(_loc4_)
         {
            §§push(§§newactivation());
            if(!(_loc3_ && _loc3_))
            {
               §§pop().§§slot[2] = [];
               if(!_loc3_)
               {
                  §§goto(addr121);
               }
               §§goto(addr171);
            }
            §§goto(addr151);
         }
         §§goto(addr171);
      }
      
      private static function getImageByTraitTier(param1:uint) : BriskDynaVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1;
         if(_loc3_)
         {
            §§push(StatsProgressBarTraitThresholdsVo.TIER_BRONZE);
            if(!_loc4_)
            {
               §§push(_loc2_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                     }
                     addr118:
                     switch(§§pop())
                     {
                        case 0:
                           return new BriskDynaVo("gui_popups_schoolBook","bar_medal_bronze");
                        case 1:
                           return new BriskDynaVo("gui_popups_schoolBook","bar_medal_gold");
                        case 2:
                           return new BriskDynaVo("gui_popups_schoolBook","bar_medal_silver");
                        default:
                           return null;
                     }
                  }
                  else
                  {
                     §§push(StatsProgressBarTraitThresholdsVo.TIER_GOLD);
                     if(_loc3_)
                     {
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                        }
                        addr109:
                        if(§§pop() !== §§pop())
                        {
                           §§push(3);
                        }
                        §§goto(addr118);
                     }
                  }
                  addr110:
                  §§push(2);
                  if(_loc3_)
                  {
                     addr113:
                  }
                  §§goto(addr118);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || StatsProgressbar)
                  {
                     §§push(1);
                     if(!(_loc3_ || _loc3_))
                     {
                        §§goto(addr113);
                     }
                     else
                     {
                        addr105:
                     }
                  }
                  §§goto(addr118);
               }
               else
               {
                  §§push(StatsProgressBarTraitThresholdsVo.TIER_SILVER);
               }
               §§goto(addr110);
            }
            §§goto(addr109);
            §§push(_loc2_);
         }
         §§push(0);
         if(_loc4_)
         {
            §§goto(addr105);
         }
         §§goto(addr118);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            StatsProgressbar._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     return;
                  }
               }
            }
            §§goto(addr53);
         }
         this.__moduleFactoryInitialized = true;
         addr53:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set enablePlusClick(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.plusButton.visible = param1;
         }
      }
      
      public function set enableDividerGroup(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.dividerGroup.visible = param1;
            if(_loc3_)
            {
            }
            §§goto(addr30);
         }
         this.dividerGroup.includeInLayout = param1;
         addr30:
      }
      
      public function set progress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc3_)
               {
                  this._data = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     this._dataIsDirty = true;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr48);
         }
         invalidateProperties();
         addr48:
      }
      
      public function get progress() : Number
      {
         return this._data;
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:StatsProgressBarTraitThresholdsVo = null;
         var _loc2_:BriskImageDynaLib = null;
         if(_loc6_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(_loc6_)
            {
               §§push(this._dataIsDirty);
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  if(§§pop())
                  {
                     if(_loc6_ || Boolean(this))
                     {
                     }
                     addr72:
                     this._dataIsDirty = false;
                     addr87:
                     if(!(_loc5_ && Boolean(_loc1_)))
                     {
                        §§push(this._thresholdsChanged);
                     }
                     this.traitHGroup.includeInLayout = this.traitHGroup.visible = this._traitThresholds.length != 0;
                  }
                  §§goto(addr212);
               }
               if(§§pop())
               {
                  if(!_loc5_)
                  {
                     §§goto(addr87);
                  }
               }
               §§goto(addr212);
            }
            §§goto(addr110);
         }
         this.progressbar.percentWidth = this._data * 100;
         if(!_loc5_)
         {
            this.progressbar.visible = this.progressbar.percentWidth >= 1;
            if(_loc6_ || Boolean(_loc2_))
            {
               §§goto(addr72);
            }
         }
         addr110:
         do
         {
            if(this.traitHGroup.numElements <= 0)
            {
               if(!_loc5_)
               {
                  var _loc3_:int = 0;
                  if(_loc6_)
                  {
                     for each(_loc1_ in this._traitThresholds)
                     {
                        _loc2_ = new BriskImageDynaLib();
                        if(_loc6_ || Boolean(this))
                        {
                           _loc2_.briskDynaVo = getImageByTraitTier(_loc1_.tier);
                           if(!(_loc5_ && Boolean(_loc1_)))
                           {
                              _loc2_.toolTip = LocaUtils.getString("rcl.tooltips.schoolBook",_loc1_.localeId);
                              if(_loc5_ && Boolean(_loc3_))
                              {
                                 continue;
                              }
                              §§push(_loc2_);
                              §§push(this.traitHGroup.width * _loc1_.thresholdScalar);
                              if(!_loc5_)
                              {
                                 §§push(§§pop() - 13);
                              }
                              §§pop().left = §§pop();
                              if(_loc5_ && Boolean(_loc2_))
                              {
                                 continue;
                              }
                           }
                        }
                        this.traitHGroup.addElement(_loc2_);
                     }
                  }
               }
               break;
            }
            this.traitHGroup.removeElementAt(0);
         }
         while(!_loc5_);
         
         addr212:
      }
      
      private function handleCreationComplete(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.toolTip = LocaUtils.getString("rcl.education.skills",getStyle("tooltipName"));
         }
      }
      
      protected function handlePlusClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            dispatchEvent(new SchoolBookEvent(SchoolBookEvent.SCHOOL_USE_STAT_POINT,true));
         }
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function set type(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._type = param1;
         }
      }
      
      public function set traitThresholds(param1:Vector.<StatsProgressBarTraitThresholdsVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._traitThresholds = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               this._thresholdsChanged = true;
            }
         }
      }
      
      private function _StatsProgressbar_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr100);
            }
            _loc1_.mxmlContent = [this._StatsProgressbar_Group2_c(),this._StatsProgressbar_Group3_c(),this._StatsProgressbar_MultistateButton1_i()];
            addr77:
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr100);
            }
            §§goto(addr105);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 5;
            if(!_loc2_)
            {
               §§goto(addr77);
            }
            §§goto(addr105);
         }
         addr100:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr105:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 30;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._StatsProgressbar_BriskImageDynaLib1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr69);
               }
            }
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "icon";
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.icon = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"icon",this.icon);
         addr95:
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._StatsProgressbar_HGroup2_c(),this._StatsProgressbar_Group4_c(),this._StatsProgressbar_HGroup4_i(),this._StatsProgressbar_Group10_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr69);
            }
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _StatsProgressbar_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.mxmlContent = [this._StatsProgressbar_BriskImageDynaLib2_c(),this._StatsProgressbar_BriskImageDynaLib3_c(),this._StatsProgressbar_BriskImageDynaLib4_c()];
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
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
      
      private function _StatsProgressbar_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_bg_left";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_emergencyBook";
               if(_loc3_)
               {
               }
               §§goto(addr53);
            }
         }
         _loc1_.dynaBmpSourceName = "mini_infrabar_bg_middle";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr53);
         }
         addr53:
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_bg_right";
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr64);
            }
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.left = 3;
            if(_loc3_)
            {
               _loc1_.right = 3;
               if(_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.mxmlContent = [this._StatsProgressbar_HGroup3_i()];
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr79:
         return _loc1_;
      }
      
      private function _StatsProgressbar_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.gap = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr77:
                  _loc1_.document = this;
                  if(!(_loc3_ && _loc2_))
                  {
                     addr94:
                     this.progressbar = _loc1_;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr110);
               }
               _loc1_.mxmlContent = [this._StatsProgressbar_BriskImageDynaLib5_c(),this._StatsProgressbar_BriskImageDynaLib6_c(),this._StatsProgressbar_BriskImageDynaLib7_c()];
               if(_loc2_)
               {
                  _loc1_.id = "progressbar";
                  if(_loc2_)
                  {
                  }
                  addr110:
                  return _loc1_;
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr77);
                  }
               }
               §§goto(addr94);
            }
         }
         BindingManager.executeBindings(this,"progressbar",this.progressbar);
         §§goto(addr77);
      }
      
      private function _StatsProgressbar_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_left";
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr50);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaLibName = "gui_popups_emergencyBook";
               if(_loc2_ && _loc2_)
               {
               }
               addr64:
               _loc1_.document = this;
            }
            _loc1_.dynaBmpSourceName = "mini_infrabar_orange_middle";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_right";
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
      
      private function _StatsProgressbar_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.gap = 0;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.paddingLeft = 3;
                     if(_loc3_ || _loc3_)
                     {
                        _loc1_.paddingRight = 3;
                        if(_loc3_)
                        {
                           _loc1_.left = 0;
                           if(!(_loc2_ && _loc3_))
                           {
                              _loc1_.verticalCenter = 0;
                              if(_loc3_ || Boolean(this))
                              {
                                 _loc1_.mxmlContent = [this._StatsProgressbar_Group5_c(),this._StatsProgressbar_BriskImageDynaLib8_c(),this._StatsProgressbar_Group6_c(),this._StatsProgressbar_BriskImageDynaLib9_c(),this._StatsProgressbar_Group7_c(),this._StatsProgressbar_BriskImageDynaLib10_c(),this._StatsProgressbar_Group8_c(),this._StatsProgressbar_BriskImageDynaLib11_c(),this._StatsProgressbar_Group9_c()];
                                 if(_loc2_)
                                 {
                                 }
                                 §§goto(addr153);
                              }
                           }
                        }
                        addr115:
                        if(!_loc1_.document)
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              _loc1_.document = this;
                              if(_loc2_ && Boolean(_loc1_))
                              {
                              }
                              §§goto(addr147);
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.id = "dividerGroup";
            if(_loc3_)
            {
               §§goto(addr115);
            }
            §§goto(addr147);
         }
         this.dividerGroup = _loc1_;
         if(_loc3_)
         {
            addr147:
            BindingManager.executeBindings(this,"dividerGroup",this.dividerGroup);
            §§goto(addr153);
         }
         addr153:
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_divider";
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
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_divider";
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_divider";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group8_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr36);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr36);
            }
         }
         addr36:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _StatsProgressbar_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr49);
         }
         _loc1_.dynaBmpSourceName = "mini_infrabar_divider";
         if(!_loc2_)
         {
            addr49:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr59:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _StatsProgressbar_Group9_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr41);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr41);
            }
         }
         addr41:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _StatsProgressbar_Group10_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 270;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = -3;
               if(!_loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(!_loc3_)
                  {
                     _loc1_.visible = false;
                     if(!_loc3_)
                     {
                        _loc1_.id = "traitHGroup";
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr78:
                     this.traitHGroup = _loc1_;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.document = this;
               if(!_loc3_)
               {
                  §§goto(addr78);
               }
            }
            BindingManager.executeBindings(this,"traitHGroup",this.traitHGroup);
         }
         return _loc1_;
      }
      
      private function _StatsProgressbar_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.useSmallSkin = true;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.width = 30;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.imageNameLeft = "button_icon_positive";
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.libNameLeft = "gui_popups_shopBook";
                     if(_loc3_)
                     {
                     }
                  }
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr122);
                  }
                  this.plusButton = _loc1_;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     BindingManager.executeBindings(this,"plusButton",this.plusButton);
                  }
                  §§goto(addr122);
               }
               _loc1_.visible = false;
               if(_loc3_)
               {
                  _loc1_.addEventListener("click",this.__plusButton_click);
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr122);
            }
            _loc1_.id = "plusButton";
            if(_loc3_)
            {
               §§goto(addr84);
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr84);
         }
         addr122:
         return _loc1_;
      }
      
      public function __plusButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handlePlusClick(param1);
         }
      }
      
      public function ___StatsProgressbar_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _StatsProgressbar_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && _loc1_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(0);
                     if(!_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("dynaLibName");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"icon.dynaLibName");
                        if(_loc3_ || _loc1_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                     addr95:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("imageName");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"icon.dynaBmpSourceName");
                  }
                  addr94:
                  §§goto(addr95);
                  §§push(1);
               }
               §§push(§§pop().§§slot[1]);
               if(!_loc2_)
               {
                  §§goto(addr94);
               }
               §§goto(addr104);
            }
            §§push(§§newactivation());
         }
         addr104:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get dividerGroup() : HGroup
      {
         return this._1232143642dividerGroup;
      }
      
      public function set dividerGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1232143642dividerGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1232143642dividerGroup = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dividerGroup",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._3226745icon = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get plusButton() : MultistateButton
      {
         return this._563971436plusButton;
      }
      
      public function set plusButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._563971436plusButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._563971436plusButton = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plusButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressbar() : HGroup
      {
         return this._1131540166progressbar;
      }
      
      public function set progressbar(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131540166progressbar;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1131540166progressbar = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr69:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressbar",_loc2_,param1));
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr69);
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get traitHGroup() : Group
      {
         return this._2131975515traitHGroup;
      }
      
      public function set traitHGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2131975515traitHGroup;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._2131975515traitHGroup = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"traitHGroup",_loc2_,param1));
            }
         }
      }
   }
}

