package net.bigpoint.cityrama.view.emergencyBook.ui.components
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
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProgressThresholdVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   use namespace mx_internal;
   
   public class ProgressThresholdIndicator extends Group implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _ProgressThresholdIndicator_BriskImageDynaLib11:BriskImageDynaLib;
      
      public var _ProgressThresholdIndicator_BriskImageDynaLib5:BriskImageDynaLib;
      
      private var _201073350bgGroup:HGroup;
      
      private var _1232143642dividerGroup:Group;
      
      private var _1281190588mockProgressBar:HGroup;
      
      private var _1911456873mockProgressBarMaskGroup:HGroup;
      
      private var _1705522728realProgressBar:HGroup;
      
      private var _1816737365realProgressBarMaskGroup:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean;
      
      private var _progressDirty:Boolean;
      
      private var _data:ProgressThresholdVo;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ProgressThresholdIndicator()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc3_)
         {
            §§push(null);
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_ || _loc3_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(_loc4_ || _loc3_)
                     {
                     }
                     addr67:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc4_)
                     {
                        addr71:
                        this.mx_internal::_bindings = [];
                        if(_loc4_ || Boolean(this))
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc4_)
                           {
                           }
                           addr105:
                           mx_internal::_document = this;
                           if(_loc4_ || _loc3_)
                           {
                              addr119:
                              §§push(§§newactivation());
                              if(_loc4_ || _loc3_)
                              {
                                 §§pop().§§slot[1] = this._ProgressThresholdIndicator_bindingsSetup();
                                 if(_loc4_)
                                 {
                                 }
                                 addr273:
                                 this.currentState = "normal";
                                 if(!_loc3_)
                                 {
                                    addr278:
                                    states = [new State({
                                       "name":"normal",
                                       "overrides":[]
                                    }),new State({
                                       "name":"disabled",
                                       "overrides":[]
                                    })];
                                    if(_loc3_)
                                    {
                                    }
                                    addr301:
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
                                                if(_loc3_)
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(_loc4_)
                                                {
                                                   §§push(§§pop().§§slot[4]);
                                                   if(!(_loc3_ && _loc2_))
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(!_loc3_)
                                                      {
                                                         §§push(§§newactivation());
                                                         if(!(_loc3_ && _loc2_))
                                                         {
                                                            §§pop().§§slot[4] = §§pop();
                                                            if(!(_loc4_ || _loc1_))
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
                                 addr297:
                                 §§push(§§newactivation());
                              }
                              §§pop().§§slot[4] = 0;
                              §§goto(addr301);
                           }
                           addr234:
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_ || Boolean(this))
                           {
                              addr256:
                              this.percentWidth = 100;
                              if(_loc4_ || Boolean(this))
                              {
                              }
                              §§goto(addr297);
                           }
                           §§goto(addr278);
                        }
                        §§push(§§newactivation());
                        if(_loc3_ && _loc1_)
                        {
                        }
                        addr189:
                        §§pop().§§slot[5]["init"](null);
                        if(_loc4_)
                        {
                           addr201:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ProgressThresholdIndicator[param1];
                           },bindings,watchers);
                           if(_loc4_ || _loc3_)
                           {
                           }
                           §§goto(addr297);
                        }
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_)
                        {
                           §§goto(addr234);
                        }
                     }
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ || _loc2_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                           super();
                           if(!_loc3_)
                           {
                              §§goto(addr105);
                           }
                           §§goto(addr119);
                        }
                     }
                     §§goto(addr278);
                  }
               }
               addr266:
               this.mxmlContent = [this._ProgressThresholdIndicator_Group2_c()];
               if(_loc4_)
               {
                  §§goto(addr273);
               }
               §§goto(addr278);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc4_)
            {
               §§push(§§newactivation());
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr67);
                  §§push(null);
               }
               §§goto(addr189);
            }
            §§goto(addr71);
         }
         §§pop().§§slot[2] = [];
         if(_loc4_)
         {
            §§push(§§newactivation());
            if(_loc4_)
            {
               §§pop().§§slot[3] = this;
               if(!(_loc3_ && _loc2_))
               {
                  if(_watcherSetupUtil == null)
                  {
                     if(_loc4_)
                     {
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_emergencyBook_ui_components_ProgressThresholdIndicatorWatcherSetupUtil");
                           if(_loc4_ || _loc1_)
                           {
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                              }
                           }
                           §§goto(addr278);
                        }
                        §§goto(addr119);
                     }
                     §§goto(addr278);
                  }
                  §§goto(addr201);
               }
               §§goto(addr266);
            }
            §§goto(addr71);
         }
         §§goto(addr256);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            ProgressThresholdIndicator._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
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
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._isDirty);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop());
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(§§pop());
                     if(_loc1_)
                     {
                        if(§§pop())
                        {
                           addr81:
                           if(_loc1_)
                           {
                              §§pop();
                              if(!_loc2_)
                              {
                                 §§push(this._data);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop());
                                    if(_loc1_ || _loc2_)
                                    {
                                    }
                                 }
                                 §§goto(addr272);
                              }
                              addr239:
                              §§goto(addr241);
                              §§push(this._data);
                           }
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(_loc1_)
                           {
                              this.setThresholds();
                              if(_loc2_ && _loc1_)
                              {
                              }
                           }
                           §§goto(addr272);
                        }
                        §§push(this._progressDirty);
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr272);
                     }
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           addr85:
                           §§pop();
                           if(_loc1_)
                           {
                              §§push(this._data);
                              if(!_loc2_)
                              {
                                 §§goto(addr272);
                              }
                              §§goto(addr163);
                           }
                           §§goto(addr264);
                        }
                     }
                     §§goto(addr272);
                  }
               }
               §§push(§§pop());
               if(_loc1_)
               {
                  §§goto(addr81);
               }
               §§goto(addr85);
            }
            this.realProgressBar.visible = false;
            if(!_loc2_)
            {
               §§goto(addr188);
            }
            addr272:
            if(§§pop())
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this._progressDirty = false;
                  if(_loc1_)
                  {
                     if(this.realProgressBarMaskGroup.width > 0)
                     {
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     else
                     {
                        this.realProgressBarMaskGroup.addEventListener(FlexEvent.CREATION_COMPLETE,this.handleRealMaskComplete);
                        if(_loc1_ || Boolean(this))
                        {
                           addr203:
                           if(this.mockProgressBarMaskGroup.width > 0)
                           {
                              if(!_loc2_)
                              {
                                 addr210:
                                 this.mockProgressBar.left = Math.floor(this.mockProgressBarMaskGroup.width * -1 * (1 - Math.min(Number(this._data.extraProgress),1)));
                                 if(_loc1_)
                                 {
                                    this.mockProgressBar.visible = true;
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 this.mockProgressBar.visible = false;
                                 if(_loc2_ && _loc1_)
                                 {
                                 }
                              }
                           }
                           else
                           {
                              this.realProgressBarMaskGroup.addEventListener(FlexEvent.CREATION_COMPLETE,this.handleMockMaskComplete);
                           }
                        }
                     }
                     addr264:
                  }
               }
               addr241:
               §§push(this._data);
               if(!_loc2_)
               {
                  addr163:
                  §§push(§§pop().progress);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(0);
                     if(!_loc2_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc1_ || _loc1_)
                           {
                           }
                           §§goto(addr210);
                        }
                        addr188:
                        §§goto(addr203);
                     }
                     addr250:
                     if(§§pop() == §§pop())
                     {
                        if(_loc1_)
                        {
                           §§goto(addr210);
                        }
                     }
                     §§goto(addr264);
                  }
                  addr249:
                  §§goto(addr250);
                  §§push(0);
               }
               §§goto(addr249);
               §§push(§§pop().extraProgress);
            }
            return;
         }
         this.realProgressBar.left = Math.floor(this.realProgressBarMaskGroup.width * -1 * (1 - Math.min(Number(this._data.progress),1)));
         if(_loc1_ || _loc1_)
         {
            this.realProgressBar.visible = true;
            if(!_loc2_)
            {
               §§goto(addr241);
            }
            §§goto(addr239);
         }
         §§goto(addr210);
      }
      
      private function handleRealMaskComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.realProgressBarMaskGroup.removeEventListener(FlexEvent.CREATION_COMPLETE,this.handleRealMaskComplete);
            if(_loc3_)
            {
               this._progressDirty = true;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr44);
         }
         this.commitProperties();
         addr44:
      }
      
      private function handleMockMaskComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.mockProgressBarMaskGroup.removeEventListener(FlexEvent.CREATION_COMPLETE,this.handleMockMaskComplete);
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         this._progressDirty = true;
         if(_loc2_)
         {
            §§goto(addr41);
         }
         addr41:
         this.commitProperties();
      }
      
      private function setThresholds() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         var _loc2_:* = NaN;
         if(_loc6_ || Boolean(this))
         {
            if(this.dividerGroup.width != 0)
            {
               if(_loc6_)
               {
                  this.dividerGroup.removeAllElements();
                  if(_loc6_ || Boolean(_loc1_))
                  {
                  }
                  addr47:
                  var _loc3_:int = 0;
                  var _loc4_:* = this._data.thresholds;
                  for each(_loc3_ in _loc4_)
                  {
                     §§push(_loc3_);
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        _loc2_ = §§pop();
                        if(!_loc5_)
                        {
                           §§push(_loc2_);
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(§§pop() == 0);
                              if(!(_loc5_ && Boolean(_loc3_)))
                              {
                                 §§push(!§§pop());
                                 if(_loc6_)
                                 {
                                 }
                                 addr116:
                                 if(!§§pop())
                                 {
                                    addr118:
                                    _loc1_ = new BriskImageDynaLib();
                                    if(_loc6_)
                                    {
                                       _loc1_.dynaBmpSourceName = "mini_infrabar_divider";
                                       if(_loc6_)
                                       {
                                          _loc1_.dynaLibName = "gui_popups_emergencyBook";
                                          if(_loc6_)
                                          {
                                             §§push(_loc1_);
                                             §§push(this.dividerGroup.width / 100);
                                             if(!_loc5_)
                                             {
                                                §§push(§§pop() * Math.round(_loc2_ / (this._data.maxValue / 100)));
                                             }
                                             §§pop().left = §§pop();
                                             if(!(_loc6_ || Boolean(_loc2_)))
                                             {
                                                continue;
                                             }
                                          }
                                          this.dividerGroup.addElement(_loc1_);
                                       }
                                    }
                                 }
                                 continue;
                              }
                              if(§§pop())
                              {
                                 if(_loc6_)
                                 {
                                    §§pop();
                                    if(_loc5_)
                                    {
                                    }
                                    §§goto(addr118);
                                 }
                              }
                              §§goto(addr116);
                           }
                        }
                        §§push(_loc2_);
                     }
                     §§push(§§pop() == this._data.maxValue);
                     if(_loc6_ || Boolean(this))
                     {
                     }
                     §§goto(addr116);
                  }
                  if(_loc6_)
                  {
                     addr177:
                     this._isDirty = false;
                     if(_loc6_ || Boolean(_loc2_))
                     {
                     }
                  }
               }
            }
            else
            {
               this.dividerGroup.addEventListener(FlexEvent.CREATION_COMPLETE,this.onDividerCreationComp);
            }
            return;
         }
         if(this._data.thresholds)
         {
            §§goto(addr47);
         }
         §§goto(addr177);
      }
      
      public function set data(param1:ProgressThresholdVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc2_)
               {
                  this._data = param1;
                  if(!_loc2_)
                  {
                     this._isDirty = true;
                     if(_loc2_)
                     {
                     }
                  }
                  addr51:
                  invalidateProperties();
               }
               this._progressDirty = true;
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr51);
               }
            }
         }
      }
      
      public function updateProgress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(this._data);
            if(!(_loc2_ && _loc3_))
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
                  addr77:
                  invalidateProperties();
               }
               §§goto(addr79);
            }
            §§goto(addr73);
         }
         if(!RandomUtilities.isEqual(param1,this._data.progress))
         {
            if(_loc3_ || _loc3_)
            {
               this._progressDirty = true;
               if(_loc3_ || _loc2_)
               {
                  addr73:
                  §§pop().progress = param1;
                  if(_loc3_)
                  {
                     §§goto(addr77);
                  }
                  addr79:
                  return;
                  §§push(this._data);
               }
            }
            §§goto(addr77);
         }
         §§goto(addr79);
      }
      
      public function updateXtraProgress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this._data);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  addr72:
                  invalidateProperties();
               }
               §§goto(addr74);
            }
            §§goto(addr68);
         }
         if(!RandomUtilities.isEqual(param1,this._data.extraProgress))
         {
            if(_loc3_ || _loc3_)
            {
               this._progressDirty = true;
               if(_loc3_ || Boolean(param1))
               {
                  addr68:
                  §§pop().extraProgress = param1;
                  if(!_loc2_)
                  {
                     §§goto(addr72);
                  }
                  addr74:
                  return;
                  §§push(this._data);
               }
            }
         }
         §§goto(addr74);
      }
      
      private function onDividerCreationComp(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.dividerGroup.removeEventListener(FlexEvent.CREATION_COMPLETE,this.onDividerCreationComp);
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr61);
         }
         if(this._data)
         {
            if(!(_loc2_ && _loc2_))
            {
               this.setThresholds();
            }
         }
         addr61:
      }
      
      private function _ProgressThresholdIndicator_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.mxmlContent = [this._ProgressThresholdIndicator_HGroup1_i(),this._ProgressThresholdIndicator_HGroup2_i(),this._ProgressThresholdIndicator_HGroup3_i(),this._ProgressThresholdIndicator_HGroup4_i(),this._ProgressThresholdIndicator_HGroup5_i(),this._ProgressThresholdIndicator_Group3_i()];
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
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
               }
               §§goto(addr68);
            }
            _loc1_.mxmlContent = [this._ProgressThresholdIndicator_BriskImageDynaLib1_c(),this._ProgressThresholdIndicator_BriskImageDynaLib2_c(),this._ProgressThresholdIndicator_BriskImageDynaLib3_c()];
            if(_loc3_ || Boolean(_loc1_))
            {
               addr68:
               _loc1_.id = "bgGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr100);
            }
            §§goto(addr105);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr100:
            this.bgGroup = _loc1_;
            if(!_loc2_)
            {
               addr105:
               BindingManager.executeBindings(this,"bgGroup",this.bgGroup);
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "mini_infrabar_bg_left";
         if(_loc3_)
         {
            _loc1_.width = 7;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         addr67:
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_bg_middle";
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
         }
         _loc1_.percentWidth = 100;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_bg_right";
               if(_loc2_)
               {
               }
               addr58:
               _loc1_.document = this;
            }
            _loc1_.width = 7;
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr58);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.left = 3;
                  if(_loc2_)
                  {
                     _loc1_.right = 3;
                     if(_loc2_)
                     {
                     }
                  }
                  _loc1_.visible = false;
                  if(_loc3_)
                  {
                  }
               }
               addr109:
               this.mockProgressBarMaskGroup = _loc1_;
               if(!_loc3_)
               {
                  addr114:
                  BindingManager.executeBindings(this,"mockProgressBarMaskGroup",this.mockProgressBarMaskGroup);
               }
               §§goto(addr120);
            }
            addr72:
            _loc1_.id = "mockProgressBarMaskGroup";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     addr99:
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr120:
                  return _loc1_;
               }
               §§goto(addr109);
            }
            §§goto(addr114);
         }
         _loc1_.mxmlContent = [this._ProgressThresholdIndicator_BriskImageDynaLib4_c(),this._ProgressThresholdIndicator_BriskImageDynaLib5_i(),this._ProgressThresholdIndicator_BriskImageDynaLib6_c()];
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr72);
         }
         §§goto(addr99);
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            addr64:
            _loc1_.document = this;
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "mini_infrabar_yellow_left";
         if(!(_loc2_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr67:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_yellow_middle";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr78);
            }
            _loc1_.id = "_ProgressThresholdIndicator_BriskImageDynaLib5";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         BindingManager.executeBindings(this,"_ProgressThresholdIndicator_BriskImageDynaLib5",this._ProgressThresholdIndicator_BriskImageDynaLib5);
         addr78:
         this._ProgressThresholdIndicator_BriskImageDynaLib5 = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_yellow_right";
               if(_loc3_ || _loc3_)
               {
               }
               addr59:
               _loc1_.document = this;
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr59);
            }
         }
         addr62:
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr84);
            }
            _loc1_.mxmlContent = [this._ProgressThresholdIndicator_BriskImageDynaLib7_c(),this._ProgressThresholdIndicator_BriskImageDynaLib8_c(),this._ProgressThresholdIndicator_BriskImageDynaLib9_c()];
            if(_loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.id = "mockProgressBar";
         if(!_loc3_)
         {
            addr62:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr84);
         }
         addr84:
         this.mockProgressBar = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            addr94:
            BindingManager.executeBindings(this,"mockProgressBar",this.mockProgressBar);
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_yellow_left";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_yellow_middle";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr63);
            }
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr63:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr68:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_yellow_right";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_HGroup4_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.left = 3;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.right = 3;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr77:
                     _loc1_.mxmlContent = [this._ProgressThresholdIndicator_BriskImageDynaLib10_c(),this._ProgressThresholdIndicator_BriskImageDynaLib11_i(),this._ProgressThresholdIndicator_BriskImageDynaLib12_c()];
                     if(!(_loc2_ && _loc3_))
                     {
                        addr93:
                        _loc1_.id = "realProgressBarMaskGroup";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_ || Boolean(_loc1_))
                              {
                              }
                           }
                        }
                     }
                  }
                  addr125:
                  this.realProgressBarMaskGroup = _loc1_;
                  if(_loc3_ || _loc2_)
                  {
                     BindingManager.executeBindings(this,"realProgressBarMaskGroup",this.realProgressBarMaskGroup);
                  }
               }
               _loc1_.visible = false;
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr77);
               }
               §§goto(addr93);
            }
            §§goto(addr141);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr125);
         }
         addr141:
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_left";
               if(_loc3_ || _loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib11_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_middle";
               if(_loc2_ || _loc3_)
               {
               }
               addr56:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr68:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr83:
                     BindingManager.executeBindings(this,"_ProgressThresholdIndicator_BriskImageDynaLib11",this._ProgressThresholdIndicator_BriskImageDynaLib11);
                  }
               }
               this._ProgressThresholdIndicator_BriskImageDynaLib11 = _loc1_;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr83);
               }
            }
            _loc1_.id = "_ProgressThresholdIndicator_BriskImageDynaLib11";
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr56);
            }
            §§goto(addr68);
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib12_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_right";
               if(_loc2_)
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_HGroup5_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ProgressThresholdIndicator_BriskImageDynaLib13_c(),this._ProgressThresholdIndicator_BriskImageDynaLib14_c(),this._ProgressThresholdIndicator_BriskImageDynaLib15_c()];
                  if(!_loc2_)
                  {
                     _loc1_.id = "realProgressBar";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.realProgressBar = _loc1_;
               if(_loc3_ || _loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"realProgressBar",this.realProgressBar);
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_left";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib14_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_middle";
               if(_loc3_)
               {
               }
            }
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_BriskImageDynaLib15_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_emergencyBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mini_infrabar_orange_right";
               if(_loc2_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.top = 2;
               if(!_loc2_)
               {
                  _loc1_.id = "dividerGroup";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               this.dividerGroup = _loc1_;
               if(_loc3_ || _loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"dividerGroup",this.dividerGroup);
         }
         return _loc1_;
      }
      
      private function _ProgressThresholdIndicator_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!_loc2_)
                  {
                     §§push(0);
                     if(_loc3_ || _loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return bgGroup.width - 7 - 7;
                        },null,"_ProgressThresholdIndicator_BriskImageDynaLib5.width");
                        if(!(_loc2_ && _loc3_))
                        {
                           §§push(§§newactivation());
                           if(!_loc2_)
                           {
                              addr195:
                              §§push(§§pop().§§slot[1]);
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(1);
                                 if(_loc2_ && _loc3_)
                                 {
                                 }
                                 addr198:
                                 §§pop()[§§pop()] = new Binding(this,function():Number
                                 {
                                    return realProgressBarMaskGroup.width;
                                 },null,"realProgressBar.width");
                                 if(_loc3_ || _loc2_)
                                 {
                                 }
                                 addr235:
                                 §§push(§§newactivation());
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    addr250:
                                    §§push(§§pop().§§slot[1]);
                                    if(!(_loc2_ && _loc1_))
                                    {
                                       addr259:
                                       §§pop()[7] = new Binding(this,null,null,"realProgressBar.mask","realProgressBarMaskGroup");
                                    }
                                    §§goto(addr269);
                                 }
                                 addr269:
                                 return §§pop();
                                 §§push(§§pop().§§slot[1]);
                              }
                              §§push(5);
                              if(!_loc2_)
                              {
                                 §§goto(addr198);
                              }
                              §§goto(addr259);
                           }
                        }
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           addr215:
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_ || _loc3_)
                           {
                              addr223:
                              §§push(6);
                              if(_loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Object
                                 {
                                    return realProgressBarMaskGroup.width * -1;
                                 },null,"realProgressBar.left");
                                 if(_loc3_)
                                 {
                                    §§goto(addr235);
                                 }
                              }
                              §§goto(addr259);
                           }
                           §§goto(addr269);
                        }
                        §§goto(addr198);
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return mockProgressBarMaskGroup.width;
                     },null,"mockProgressBar.width");
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(§§newactivation());
                        if(!_loc2_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr195);
                        }
                        §§goto(addr215);
                     }
                  }
                  §§push(2);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Object
                     {
                        return mockProgressBarMaskGroup.width * -1;
                     },null,"mockProgressBar.left");
                     if(!_loc2_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_ || _loc1_)
                        {
                        }
                        §§goto(addr250);
                     }
                     §§goto(addr198);
                  }
                  §§goto(addr259);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || _loc3_)
               {
                  §§push(3);
                  if(_loc3_)
                  {
                     §§pop()[§§pop()] = new Binding(this,null,null,"mockProgressBar.mask","mockProgressBarMaskGroup");
                     if(_loc3_ || _loc2_)
                     {
                        §§push(§§newactivation());
                        if(!_loc2_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_)
                           {
                              §§push(4);
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              §§goto(addr259);
                           }
                           §§goto(addr250);
                        }
                        §§goto(addr198);
                     }
                  }
                  §§pop()[§§pop()] = new Binding(this,function():Number
                  {
                     return bgGroup.width - 7 - 7;
                  },null,"_ProgressThresholdIndicator_BriskImageDynaLib11.width");
                  if(_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr215);
                  }
                  §§goto(addr198);
               }
               §§goto(addr195);
            }
            §§goto(addr198);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§goto(addr195);
         }
         §§goto(addr223);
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._201073350bgGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bgGroup",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr64);
            }
         }
         addr72:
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
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this._1232143642dividerGroup = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dividerGroup",_loc2_,param1));
               }
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get mockProgressBar() : HGroup
      {
         return this._1281190588mockProgressBar;
      }
      
      public function set mockProgressBar(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1281190588mockProgressBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1281190588mockProgressBar = param1;
                  if(_loc4_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mockProgressBar",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get mockProgressBarMaskGroup() : HGroup
      {
         return this._1911456873mockProgressBarMaskGroup;
      }
      
      public function set mockProgressBarMaskGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1911456873mockProgressBarMaskGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mockProgressBarMaskGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1911456873mockProgressBarMaskGroup = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get realProgressBar() : HGroup
      {
         return this._1705522728realProgressBar;
      }
      
      public function set realProgressBar(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1705522728realProgressBar;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1705522728realProgressBar = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"realProgressBar",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get realProgressBarMaskGroup() : HGroup
      {
         return this._1816737365realProgressBarMaskGroup;
      }
      
      public function set realProgressBarMaskGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1816737365realProgressBarMaskGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1816737365realProgressBarMaskGroup = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"realProgressBarMaskGroup",_loc2_,param1));
            }
         }
      }
   }
}

