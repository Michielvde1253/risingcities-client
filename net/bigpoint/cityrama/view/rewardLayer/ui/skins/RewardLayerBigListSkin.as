package net.bigpoint.cityrama.view.rewardLayer.ui.skins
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
   import mx.events.EffectEvent;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.components.DataGroup;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.core.NavigationUnit;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class RewardLayerBigListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      public static const LOCKED:String = "Locked";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         LOCKED = "Locked";
         if(_loc1_ || _loc2_)
         {
         }
         §§goto(addr28);
      }
      
      public static const UNLOCKED:String = "UnLocked";
      
      addr28:
      
      private var _385593099dataGroup:DataGroup;
      
      private var _721040133motionPath:SimpleMotionPath;
      
      private var _599151817scrollAnimation:Animate;
      
      private var _75450170scrollLeftButton:DynamicImageButton;
      
      private var _1993162593scrollRightButton:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _scrollPosDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function RewardLayerBigListSkin()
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
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!(_loc3_ && _loc1_))
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr288:
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(§§newactivation());
                           if(!(_loc3_ && _loc1_))
                           {
                              §§push(null);
                           }
                        }
                        this._RewardLayerBigListSkin_Animate1_i();
                        if(_loc4_ || _loc3_)
                        {
                           addr297:
                           this.addEventListener("creationComplete",this.___RewardLayerBigListSkin_SparkSkin1_creationComplete);
                           if(_loc4_)
                           {
                           }
                           addr332:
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
                                       if(!_loc4_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc4_ || _loc3_)
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(!_loc3_)
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                §§push(§§newactivation());
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(_loc3_ && _loc1_)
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
                        states = [new State({
                           "name":"normal",
                           "overrides":[]
                        }),new State({
                           "name":"disabled",
                           "overrides":[]
                        })];
                        if(!(_loc3_ && _loc3_))
                        {
                           addr329:
                           i = 0;
                        }
                        §§goto(addr332);
                     }
                  }
                  addr151:
                  §§pop().§§slot[2] = [];
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr161:
                     §§push(§§newactivation());
                     if(_loc4_ || Boolean(this))
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc3_ && _loc1_)
                        {
                        }
                        addr196:
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                        }
                        §§goto(addr329);
                     }
                     addr209:
                     §§pop().§§slot[5]["init"](null);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr226:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return RewardLayerBigListSkin[param1];
                        },bindings,watchers);
                        if(_loc4_)
                        {
                           addr237:
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(_loc4_)
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(!(_loc3_ && _loc1_))
                              {
                                 this.mxmlContent = [this._RewardLayerBigListSkin_HGroup1_c()];
                                 if(!_loc3_)
                                 {
                                    this.currentState = "normal";
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr288);
                           }
                        }
                     }
                     §§goto(addr297);
                  }
                  §§goto(addr288);
               }
               if(_watcherSetupUtil == null)
               {
                  if(!(_loc3_ && _loc1_))
                  {
                     §§goto(addr196);
                  }
                  §§goto(addr297);
               }
               §§goto(addr226);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc2_))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc3_ && _loc1_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_ || _loc1_)
                        {
                           super();
                           if(!_loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                           §§goto(addr237);
                        }
                        §§goto(addr288);
                     }
                     addr206:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                        §§goto(addr209);
                     }
                     §§goto(addr329);
                  }
                  §§goto(addr226);
               }
               §§push(§§newactivation());
               if(_loc4_)
               {
                  §§pop().§§slot[1] = this._RewardLayerBigListSkin_bindingsSetup();
                  if(_loc4_ || _loc1_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_ || _loc2_)
                     {
                        §§goto(addr151);
                     }
                     §§goto(addr209);
                  }
                  §§goto(addr297);
               }
               §§goto(addr329);
            }
            §§goto(addr161);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_rewardLayer_ui_skins_RewardLayerBigListSkinWatcherSetupUtil");
         if(!_loc3_)
         {
            §§goto(addr206);
         }
         §§goto(addr288);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            RewardLayerBigListSkin._watcherSetupUtil = param1;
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
            §§goto(addr41);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr41);
         }
         addr41:
         this.__moduleFactoryInitialized = true;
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
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            dispatchEvent(new Event(LOCKED,true));
            if(_loc1_)
            {
            }
            §§goto(addr28);
         }
         this.dataGroup.mouseChildren = false;
         addr28:
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.updateDisplayList(param1,param2);
            if(_loc4_ || Boolean(param2))
            {
               if(this._scrollPosDirty)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr77);
            }
         }
         this._scrollPosDirty = false;
         if(_loc4_)
         {
            dispatchEvent(new Event(UNLOCKED,true));
            if(!_loc3_)
            {
               this.checkScroll();
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            §§goto(addr77);
         }
         this.dataGroup.mouseChildren = true;
         addr77:
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            this._scrollPosDirty = true;
            if(!_loc2_)
            {
               invalidateDisplayList();
            }
         }
      }
      
      private function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(_loc3_ || _loc3_)
         {
            §§push(_loc2_ == 0);
            if(!_loc4_)
            {
               §§push(!§§pop());
               if(_loc3_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
               }
               §§goto(addr75);
            }
            §§pop();
            if(_loc3_ || Boolean(_loc2_))
            {
               addr75:
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     this.motionPath.valueBy = _loc2_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               return;
               §§push(!this.scrollAnimation.isPlaying);
            }
         }
         this.scrollAnimation.play();
         §§goto(addr75);
      }
      
      private function checkScroll() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Rectangle = null;
         var _loc4_:Rectangle = null;
         var _loc1_:Object = this.dataGroup.getElementAt(0);
         var _loc2_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(_loc6_ || Boolean(_loc3_))
         {
            addr164:
            if(this.dataGroup.numElements > 3)
            {
               if(_loc6_ || Boolean(_loc2_))
               {
               }
               addr112:
               if(_loc2_)
               {
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     §§push(this.scrollRightButton);
                     if(!(_loc7_ && Boolean(_loc1_)))
                     {
                        §§push(!this.dataGroup.scrollRect.containsRect(_loc2_.getBounds(this.dataGroup)));
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           §§pop().visible = §§pop();
                           if(_loc7_)
                           {
                           }
                        }
                        addr173:
                        return;
                        addr161:
                     }
                     addr160:
                     §§pop().visible = §§pop();
                  }
                  §§goto(addr161);
               }
               else
               {
                  §§push(this.scrollRightButton);
               }
               §§goto(addr160);
               §§push(true);
            }
            else
            {
               §§push(this.scrollLeftButton);
            }
            §§pop().visible = this.scrollRightButton.visible = false;
            §§goto(addr173);
         }
         if(_loc1_)
         {
            if(_loc6_ || Boolean(this))
            {
               _loc3_ = this.dataGroup.scrollRect;
               _loc4_ = _loc1_.getBounds(this.dataGroup);
               if(!_loc7_)
               {
                  this.scrollLeftButton.visible = !_loc3_.containsRect(_loc4_);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     §§goto(addr112);
                  }
               }
               §§goto(addr173);
            }
         }
         else
         {
            §§push(this.scrollLeftButton);
            if(_loc6_ || Boolean(_loc1_))
            {
               §§push(true);
               if(_loc6_)
               {
                  §§pop().visible = §§pop();
                  if(_loc6_)
                  {
                     §§goto(addr112);
                  }
               }
            }
            else
            {
               §§goto(addr164);
            }
            §§goto(addr164);
         }
         §§goto(addr173);
      }
      
      private function onCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(_loc2_)
            {
               this.scrollToPosition(NavigationUnit.HOME);
               if(_loc3_ && _loc2_)
               {
               }
            }
            this.checkScroll();
         }
      }
      
      private function _RewardLayerBigListSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(!_loc2_)
         {
            _loc1_.duration = 50;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.motionPaths = new <MotionPath>[this._RewardLayerBigListSkin_SimpleMotionPath1_i()];
               if(!_loc2_)
               {
                  _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
                  if(!_loc2_)
                  {
                     _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
            }
            this.scrollAnimation = _loc1_;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
         addr94:
         return _loc1_;
      }
      
      private function _RewardLayerBigListSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!_loc2_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(_loc3_)
            {
               this.motionPath = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr43);
            }
         }
         BindingManager.executeBindings(this,"motionPath",this.motionPath);
         addr43:
         return _loc1_;
      }
      
      public function __scrollAnimation_effectStart(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.scrollAnimation_effectStart();
         }
      }
      
      public function __scrollAnimation_effectEnd(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.scrollAnimation_effectEnd();
         }
      }
      
      private function _RewardLayerBigListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  addr69:
                  _loc1_.document = this;
               }
               addr64:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr69);
                  }
               }
            }
            _loc1_.mxmlContent = [this._RewardLayerBigListSkin_VGroup1_c(),this._RewardLayerBigListSkin_DataGroup1_i(),this._RewardLayerBigListSkin_VGroup2_c()];
            if(_loc2_)
            {
               §§goto(addr64);
            }
         }
         return _loc1_;
      }
      
      private function _RewardLayerBigListSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 41;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr78);
               }
            }
            §§goto(addr70);
         }
         _loc1_.left = -5;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._RewardLayerBigListSkin_DynamicImageButton1_i()];
            if(!_loc3_)
            {
               addr70:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr75:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr78);
            }
            addr78:
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      private function _RewardLayerBigListSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.visible = false;
            if(_loc3_ || _loc3_)
            {
               _loc1_.styleName = "listLeft";
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr97);
            }
            _loc1_.addEventListener("click",this.__scrollLeftButton_click);
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr76);
         }
         _loc1_.id = "scrollLeftButton";
         if(!_loc2_)
         {
            addr76:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr97);
               }
               §§goto(addr91);
            }
            this.scrollLeftButton = _loc1_;
            if(_loc3_)
            {
               addr91:
               BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
            }
            §§goto(addr97);
         }
         addr97:
         return _loc1_;
      }
      
      public function __scrollLeftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _RewardLayerBigListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(!_loc2_)
         {
            _loc1_.width = 620;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr107);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.focusEnabled = false;
            if(_loc3_)
            {
               _loc1_.layout = this._RewardLayerBigListSkin_HorizontalLayout1_c();
               if(_loc3_ || _loc3_)
               {
                  _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.id = "dataGroup";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr97);
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            addr97:
            this.dataGroup = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr107);
         }
         addr107:
         BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
         return _loc1_;
      }
      
      private function _RewardLayerBigListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = 10;
            if(_loc2_)
            {
            }
            §§goto(addr50);
         }
         _loc1_.columnWidth = 200;
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.clipAndEnableScrolling = true;
            }
         }
         addr50:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.checkScroll();
         }
      }
      
      private function _RewardLayerBigListSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.width = 41;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
            §§goto(addr75);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._RewardLayerBigListSkin_DynamicImageButton2_i()];
            if(_loc2_)
            {
               addr75:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     addr80:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr80);
         }
         addr83:
         return _loc1_;
      }
      
      private function _RewardLayerBigListSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.styleName = "listRight";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.addEventListener("click",this.__scrollRightButton_click);
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr91:
                  BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
               }
               _loc1_.id = "scrollRightButton";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr91);
                     }
                  }
               }
               this.scrollRightButton = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr91);
               }
            }
         }
         return _loc1_;
      }
      
      public function __scrollRightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_RIGHT);
         }
      }
      
      public function ___RewardLayerBigListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.onCreationComplete(param1);
         }
      }
      
      private function _RewardLayerBigListSkin_bindingsSetup() : Array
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
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               §§goto(addr81);
            }
            addr78:
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§goto(addr81);
            }
            §§goto(addr98);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc2_))
         {
            §§push(0);
            if(_loc3_ || _loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = getStyle("tooltipScrollLeft");
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"scrollLeftButton.toolTip");
               if(!(_loc2_ && _loc1_))
               {
                  §§goto(addr78);
               }
               §§goto(addr98);
            }
            §§goto(addr90);
         }
         addr81:
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc1_))
         {
            addr90:
            §§pop()[1] = new Binding(this,function():String
            {
               var _loc1_:* = getStyle("tooltipScrollRight");
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"scrollRightButton.toolTip");
            addr98:
            §§push(result);
         }
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr69);
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get motionPath() : SimpleMotionPath
      {
         return this._721040133motionPath;
      }
      
      public function set motionPath(param1:SimpleMotionPath) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._721040133motionPath;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._721040133motionPath = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollAnimation() : Animate
      {
         return this._599151817scrollAnimation;
      }
      
      public function set scrollAnimation(param1:Animate) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._599151817scrollAnimation;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._599151817scrollAnimation = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeftButton() : DynamicImageButton
      {
         return this._75450170scrollLeftButton;
      }
      
      public function set scrollLeftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._75450170scrollLeftButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._75450170scrollLeftButton = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRightButton() : DynamicImageButton
      {
         return this._1993162593scrollRightButton;
      }
      
      public function set scrollRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1993162593scrollRightButton;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1993162593scrollRightButton = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr67:
      }
   }
}

