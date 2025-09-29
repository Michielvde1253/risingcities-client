package net.bigpoint.cityrama.view.miniLayer.components.skins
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
   
   public class CitySquareDepositSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      public static const LOCKED:String = "Locked";
      
      public static const UNLOCKED:String = "UnLocked";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || CitySquareDepositSkin)
      {
         LOCKED = "Locked";
         if(!(_loc2_ && CitySquareDepositSkin))
         {
            UNLOCKED = "UnLocked";
         }
      }
      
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
      
      public function CitySquareDepositSkin()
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
            if(_loc4_ || Boolean(this))
            {
               §§pop().§§slot[1] = §§pop();
               if(!(_loc3_ && _loc1_))
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                     if(_loc3_)
                     {
                     }
                     addr52:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc4_ || _loc3_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc4_ || _loc3_)
                        {
                           addr71:
                           this.mx_internal::_watchers = [];
                           if(_loc4_ || _loc1_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(_loc4_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    super();
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       mx_internal::_document = this;
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push(§§newactivation());
                                          if(_loc4_)
                                          {
                                             addr122:
                                             §§pop().§§slot[1] = this._CitySquareDepositSkin_bindingsSetup();
                                             if(_loc4_ || _loc1_)
                                             {
                                                §§push(§§newactivation());
                                                if(_loc4_)
                                                {
                                                   §§pop().§§slot[2] = [];
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                                addr194:
                                                §§pop().§§slot[5]["init"](null);
                                                if(_loc4_ || _loc1_)
                                                {
                                                }
                                                addr319:
                                                i = 0;
                                             }
                                             addr322:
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
                                                            if(!(_loc4_ || _loc2_))
                                                            {
                                                               continue loop0;
                                                            }
                                                            §§push(§§newactivation());
                                                            if(_loc3_)
                                                            {
                                                               continue loop1;
                                                            }
                                                            §§push(§§pop().§§slot[4]);
                                                            if(_loc3_ && _loc1_)
                                                            {
                                                               break;
                                                            }
                                                            §§push(uint(§§pop() + 1));
                                                            if(_loc3_ && _loc3_)
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§newactivation());
                                                            if(_loc3_)
                                                            {
                                                               continue;
                                                            }
                                                            §§pop().§§slot[4] = §§pop();
                                                            if(_loc4_)
                                                            {
                                                               continue loop0;
                                                            }
                                                         }
                                                         return;
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                          addr149:
                                          §§pop().§§slot[3] = this;
                                          if(_loc4_ || _loc1_)
                                          {
                                             if(_watcherSetupUtil == null)
                                             {
                                                if(_loc4_)
                                                {
                                                   §§push(§§newactivation());
                                                   if(_loc4_ || _loc2_)
                                                   {
                                                   }
                                                   §§goto(addr319);
                                                }
                                             }
                                          }
                                       }
                                       _watcherSetupUtil.setup(this,function(param1:String):*
                                       {
                                          return target[param1];
                                       },function(param1:String):*
                                       {
                                          return CitySquareDepositSkin[param1];
                                       },bindings,watchers);
                                       if(_loc4_)
                                       {
                                          addr222:
                                          mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                          if(_loc4_ || _loc3_)
                                          {
                                          }
                                       }
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_ || _loc3_)
                                    {
                                       §§goto(addr149);
                                    }
                                 }
                              }
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc4_ || _loc3_)
                              {
                              }
                           }
                           addr294:
                           states = [new State({
                              "name":"normal",
                              "overrides":[]
                           }),new State({
                              "name":"disabled",
                              "overrides":[]
                           })];
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§goto(addr319);
                           }
                           §§goto(addr322);
                        }
                        this.mxmlContent = [this._CitySquareDepositSkin_HGroup1_c()];
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                     addr287:
                     this.addEventListener("creationComplete",this.___CitySquareDepositSkin_SparkSkin1_creationComplete);
                     if(_loc4_)
                     {
                        §§goto(addr294);
                     }
                     §§goto(addr319);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_components_skins_CitySquareDepositSkinWatcherSetupUtil");
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_ || _loc2_)
                     {
                     }
                     §§goto(addr194);
                  }
                  §§goto(addr222);
               }
               this.currentState = "normal";
               if(_loc4_)
               {
                  this._CitySquareDepositSkin_Animate1_i();
                  if(!_loc3_)
                  {
                     §§goto(addr287);
                  }
                  §§goto(addr294);
               }
               §§goto(addr194);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc4_)
            {
               §§push(§§newactivation());
               if(_loc4_)
               {
               }
               §§goto(addr122);
            }
            §§goto(addr71);
         }
         §§goto(addr52);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            CitySquareDepositSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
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
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            dispatchEvent(new Event(LOCKED,true));
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr39);
         }
         this.dataGroup.mouseChildren = false;
         addr39:
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super.updateDisplayList(param1,param2);
            if(_loc3_)
            {
               if(this._scrollPosDirty)
               {
                  if(!(_loc4_ && Boolean(param2)))
                  {
                     this._scrollPosDirty = false;
                     if(_loc3_ || Boolean(param2))
                     {
                        dispatchEvent(new Event(UNLOCKED,true));
                        if(_loc4_)
                        {
                        }
                        addr77:
                        this.dataGroup.mouseChildren = true;
                     }
                  }
               }
               §§goto(addr81);
            }
         }
         this.checkScroll();
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr77);
         }
         addr81:
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._scrollPosDirty = true;
            if(_loc1_)
            {
            }
            §§goto(addr23);
         }
         invalidateDisplayList();
         addr23:
      }
      
      private function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(!_loc3_)
         {
            §§push(_loc2_ == 0);
            if(_loc4_ || _loc3_)
            {
               §§push(!§§pop());
               if(_loc3_ && Boolean(param1))
               {
               }
               §§goto(addr59);
            }
            if(§§pop())
            {
               if(!_loc3_)
               {
                  §§goto(addr59);
               }
            }
            §§goto(addr66);
         }
         addr66:
         if(§§pop())
         {
            if(!_loc3_)
            {
               this.motionPath.valueBy = _loc2_;
               if(_loc4_)
               {
                  this.scrollAnimation.play();
               }
            }
         }
         addr59:
         §§pop();
         if(_loc4_)
         {
         }
         !this.scrollAnimation.isPlaying;
      }
      
      private function checkScroll() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Rectangle = null;
         var _loc4_:Rectangle = null;
         var _loc1_:Object = this.dataGroup.getElementAt(0);
         var _loc2_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(_loc6_ || Boolean(_loc1_))
         {
            if(this.dataGroup.numElements > 1)
            {
               if(_loc6_ || Boolean(_loc2_))
               {
               }
               addr98:
               §§push(this.scrollRightButton);
               if(!_loc7_)
               {
                  §§push(!this.dataGroup.scrollRect.containsRect(_loc2_.getBounds(this.dataGroup)));
                  if(_loc6_ || Boolean(_loc1_))
                  {
                     §§pop().visible = §§pop();
                     if(_loc7_ && Boolean(_loc1_))
                     {
                     }
                     addr140:
                  }
               }
               else
               {
                  addr136:
                  §§push(true);
               }
               §§pop().visible = §§pop();
               if(!_loc7_)
               {
                  §§goto(addr140);
               }
            }
            else
            {
               this.scrollLeftButton.visible = this.scrollRightButton.visible = false;
            }
            §§goto(addr152);
         }
         if(_loc1_)
         {
            if(_loc6_)
            {
               _loc3_ = this.dataGroup.scrollRect;
               _loc4_ = _loc1_.getBounds(this.dataGroup);
               if(_loc6_ || Boolean(_loc2_))
               {
                  this.scrollLeftButton.visible = !_loc3_.containsRect(_loc4_);
               }
            }
            §§goto(addr152);
         }
         if(_loc2_)
         {
            if(!(_loc7_ && Boolean(this)))
            {
               §§goto(addr98);
            }
            addr152:
            return;
         }
         §§push(this.scrollRightButton);
         §§goto(addr136);
      }
      
      private function onCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(!(_loc2_ && _loc2_))
            {
               this.scrollToPosition(NavigationUnit.HOME);
               if(_loc2_)
               {
               }
               §§goto(addr44);
            }
         }
         this.checkScroll();
         addr44:
      }
      
      private function _CitySquareDepositSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(_loc3_)
         {
            _loc1_.duration = 500;
            if(_loc3_)
            {
            }
            addr78:
            BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
            §§goto(addr84);
         }
         _loc1_.motionPaths = new <MotionPath>[this._CitySquareDepositSkin_SimpleMotionPath1_i()];
         if(!_loc2_)
         {
            _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
            if(_loc3_)
            {
               _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
               if(!_loc2_)
               {
                  this.scrollAnimation = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _CitySquareDepositSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(!_loc3_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(!_loc3_)
            {
               this.motionPath = _loc1_;
               if(_loc2_ || _loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"motionPath",this.motionPath);
         }
         return _loc1_;
      }
      
      public function __scrollAnimation_effectStart(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.scrollAnimation_effectStart();
         }
      }
      
      public function __scrollAnimation_effectEnd(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.scrollAnimation_effectEnd();
         }
      }
      
      private function _CitySquareDepositSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || _loc2_)
               {
               }
               addr75:
               _loc1_.document = this;
            }
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._CitySquareDepositSkin_VGroup1_c(),this._CitySquareDepositSkin_DataGroup1_i(),this._CitySquareDepositSkin_VGroup2_c()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr75);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareDepositSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.width = 41;
                  if(!_loc2_)
                  {
                     _loc1_.left = -5;
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.mxmlContent = [this._CitySquareDepositSkin_DynamicImageButton1_i()];
               if(_loc3_)
               {
               }
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr76);
            }
         }
         addr76:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareDepositSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "listLeft";
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.__scrollLeftButton_click);
               if(_loc2_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.id = "scrollLeftButton";
         if(!_loc2_)
         {
            addr49:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr81);
            }
            this.scrollLeftButton = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr81);
         }
         addr81:
         BindingManager.executeBindings(this,"scrollLeftButton",this.scrollLeftButton);
         return _loc1_;
      }
      
      public function __scrollLeftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _CitySquareDepositSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(!_loc2_)
         {
            _loc1_.width = 320;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.layout = this._CitySquareDepositSkin_HorizontalLayout1_c();
                     if(_loc2_)
                     {
                     }
                  }
                  addr92:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr97:
               this.dataGroup = _loc1_;
               if(!(_loc2_ && _loc2_))
               {
                  addr107:
                  BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
               }
            }
            _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.id = "dataGroup";
               if(_loc3_)
               {
               }
               §§goto(addr107);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr92);
               }
            }
            §§goto(addr97);
         }
         return _loc1_;
      }
      
      private function _CitySquareDepositSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.useVirtualLayout = true;
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.gap = 10;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr53:
            _loc1_.columnWidth = 320;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.clipAndEnableScrolling = true;
            §§goto(addr71);
         }
         addr71:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.checkScroll();
         }
      }
      
      private function _CitySquareDepositSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc3_)
            {
               _loc1_.width = 41;
               if(_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._CitySquareDepositSkin_DynamicImageButton2_i()];
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               addr75:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  §§goto(addr75);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareDepositSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "listRight";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.addEventListener("click",this.__scrollRightButton_click);
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.id = "scrollRightButton";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr97);
               }
               §§goto(addr76);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr76:
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                     addr86:
                     this.scrollRightButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr97);
               }
            }
            §§goto(addr86);
         }
         BindingManager.executeBindings(this,"scrollRightButton",this.scrollRightButton);
         addr97:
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
      
      public function ___CitySquareDepositSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.onCreationComplete(param1);
         }
      }
      
      private function _CitySquareDepositSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§push(0);
                     if(_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("tooltipScrollLeft");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"scrollLeftButton.toolTip");
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr74:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("tooltipScrollRight");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"scrollRightButton.toolTip");
                  }
                  addr73:
                  §§goto(addr74);
                  §§push(1);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr73);
               }
               §§goto(addr83);
            }
            §§push(§§newactivation());
         }
         addr83:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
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
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
         addr63:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this._599151817scrollAnimation = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
               }
            }
         }
         addr67:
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeftButton",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._75450170scrollLeftButton = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRightButton() : DynamicImageButton
      {
         return this._1993162593scrollRightButton;
      }
      
      public function set scrollRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1993162593scrollRightButton;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1993162593scrollRightButton = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRightButton",_loc2_,param1));
            }
         }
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

