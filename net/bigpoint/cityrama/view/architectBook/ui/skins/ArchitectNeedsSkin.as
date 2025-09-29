package net.bigpoint.cityrama.view.architectBook.ui.skins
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
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import spark.components.DataGroup;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.core.NavigationUnit;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class ArchitectNeedsSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _1632457241leftButton:DynamicImageButton;
      
      private var _721040133motionPath:SimpleMotionPath;
      
      private var _896282514rightButton:DynamicImageButton;
      
      private var _599151817scrollAnimation:Animate;
      
      private var _929968389theLayout:HorizontalLayout;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function ArchitectNeedsSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§push(null);
            if(!(_loc4_ && _loc3_))
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                     if(_loc3_ || _loc1_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc3_ || _loc1_)
                        {
                           addr316:
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[4] = 0;
                        }
                        addr75:
                        this.mx_internal::_bindingsByDestination = {};
                        if(_loc3_ || _loc3_)
                        {
                           this.mx_internal::_bindingsBeginWithWord = {};
                           if(!(_loc4_ && _loc3_))
                           {
                              super();
                              if(_loc3_)
                              {
                                 mx_internal::_document = this;
                                 if(_loc3_ || _loc1_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc3_ || _loc1_)
                                    {
                                       §§pop().§§slot[1] = this._ArchitectNeedsSkin_bindingsSetup();
                                       if(_loc4_)
                                       {
                                       }
                                       addr135:
                                       §§push(§§newactivation());
                                       if(!(_loc4_ && _loc2_))
                                       {
                                          §§pop().§§slot[3] = this;
                                          if(_loc3_)
                                          {
                                          }
                                          addr245:
                                          this.minWidth = 112;
                                          if(!_loc4_)
                                          {
                                             addr250:
                                             this.blendMode = "normal";
                                             if(_loc3_ || _loc1_)
                                             {
                                                this.mxmlContent = [this._ArchitectNeedsSkin_HGroup1_c()];
                                                if(_loc3_ || _loc2_)
                                                {
                                                   this.currentState = "normal";
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                             }
                                             addr281:
                                             this.addEventListener("creationComplete",this.___ArchitectNeedsSkin_SparkSkin1_creationComplete);
                                             if(_loc3_)
                                             {
                                             }
                                          }
                                          this._ArchitectNeedsSkin_Animate1_i();
                                          if(_loc3_)
                                          {
                                             §§goto(addr281);
                                          }
                                       }
                                       §§goto(addr316);
                                    }
                                 }
                                 addr288:
                                 states = [new State({
                                    "name":"normal",
                                    "overrides":[]
                                 }),new State({
                                    "name":"disabled",
                                    "overrides":[new SetProperty().initializeFromObject({
                                       "name":"alpha",
                                       "value":0.5
                                    })]
                                 })];
                                 if(_loc3_)
                                 {
                                    addr315:
                                    §§goto(addr316);
                                    §§push(§§newactivation());
                                 }
                              }
                              §§push(§§newactivation());
                              if(!_loc4_)
                              {
                                 §§pop().§§slot[2] = [];
                                 if(!_loc4_)
                                 {
                                    §§goto(addr135);
                                 }
                                 §§goto(addr250);
                              }
                           }
                           addr158:
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                        if(_watcherSetupUtil == null)
                        {
                           if(!(_loc4_ && _loc1_))
                           {
                              §§goto(addr158);
                           }
                           §§goto(addr245);
                        }
                        addr195:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return ArchitectNeedsSkin[param1];
                        },bindings,watchers);
                        if(_loc3_ || _loc1_)
                        {
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(_loc3_)
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc3_)
                              {
                                 §§goto(addr245);
                              }
                              §§goto(addr288);
                           }
                           §§goto(addr315);
                        }
                        §§goto(addr245);
                     }
                  }
                  addr183:
                  §§pop().§§slot[5]["init"](null);
                  if(_loc3_)
                  {
                     §§goto(addr195);
                  }
                  §§goto(addr245);
               }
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
                              if(!(_loc3_ || Boolean(this)))
                              {
                                 continue loop0;
                              }
                              §§push(§§newactivation());
                              if(!_loc3_)
                              {
                                 continue loop1;
                              }
                              §§push(§§pop().§§slot[4]);
                              if(!_loc3_)
                              {
                                 break;
                              }
                              §§push(uint(§§pop() + 1));
                              if(!_loc3_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(!(_loc3_ || Boolean(this)))
                              {
                                 continue;
                              }
                              §§pop().§§slot[4] = §§pop();
                              if(_loc3_)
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
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ && _loc2_)
                  {
                  }
                  §§goto(addr195);
               }
               §§goto(addr250);
            }
            §§goto(addr75);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_architectBook_ui_skins_ArchitectNeedsSkinWatcherSetupUtil");
         if(!_loc4_)
         {
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§goto(addr183);
            }
            §§goto(addr316);
         }
         §§goto(addr245);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            ArchitectNeedsSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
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
      
      public function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(!_loc4_)
         {
            §§push(_loc2_ == 0);
            if(!(_loc4_ && _loc3_))
            {
               §§push(!§§pop());
               if(_loc3_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc4_ && Boolean(this))
                     {
                     }
                  }
               }
               addr75:
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     this.motionPath.valueBy = _loc2_;
                     if(_loc3_)
                     {
                        this.scrollAnimation.play();
                     }
                  }
               }
            }
            §§pop();
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr75);
               §§push(!this.scrollAnimation.isPlaying);
            }
         }
      }
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.dataGroup.mouseChildren = false;
         }
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.dataGroup.mouseChildren = true;
            if(_loc2_)
            {
               this.checkScroll();
            }
         }
      }
      
      private function creationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(_loc2_)
            {
               this.scrollToPosition(NavigationUnit.HOME);
               if(!_loc1_)
               {
                  this.checkScroll();
               }
            }
         }
      }
      
      private function checkScroll(param1:FlexEvent = null) : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:Object = null;
         var _loc4_:Rectangle = null;
         var _loc5_:Rectangle = null;
         var _loc2_:Vector.<int> = this.dataGroup.getItemIndicesInView();
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            if(_loc2_.length > 0)
            {
               if(_loc7_)
               {
               }
            }
            else
            {
               this.leftButton.visible = this.rightButton.visible = false;
            }
            §§goto(addr166);
         }
         _loc3_ = this.dataGroup.getElementAt(_loc2_[0]);
         _loc4_ = new Rectangle(0,0,_loc3_.width + this.theLayout.gap,_loc3_.height);
         _loc5_ = new Rectangle(_loc4_.width * (this.dataGroup.numElements - 1) - this.theLayout.gap,0,_loc4_.width,_loc4_.height);
         if(!_loc7_)
         {
            if(this.dataGroup.numElements > 3)
            {
               if(_loc8_ || Boolean(this))
               {
                  §§push(this.leftButton);
                  if(_loc8_)
                  {
                     §§push(!this.dataGroup.scrollRect.containsRect(_loc4_));
                     if(!_loc7_)
                     {
                        §§pop().visible = §§pop();
                        if(_loc8_)
                        {
                           this.rightButton.visible = !this.dataGroup.scrollRect.containsRect(_loc5_);
                           if(_loc8_ || Boolean(this))
                           {
                           }
                        }
                     }
                     §§goto(addr154);
                  }
                  §§goto(addr153);
               }
            }
            else
            {
               §§push(this.leftButton);
            }
            addr153:
            §§pop().visible = §§pop();
            addr154:
            addr166:
            return;
            §§push(this.rightButton.visible = false);
         }
         §§goto(addr154);
      }
      
      private function _ArchitectNeedsSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(_loc3_ || _loc2_)
         {
            _loc1_.duration = 500;
            if(!_loc2_)
            {
               _loc1_.motionPaths = new <MotionPath>[this._ArchitectNeedsSkin_SimpleMotionPath1_i()];
               if(_loc3_)
               {
               }
               §§goto(addr71);
            }
            _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
            if(!(_loc2_ && _loc3_))
            {
               addr71:
               _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
               if(_loc3_)
               {
               }
               §§goto(addr83);
            }
         }
         this.scrollAnimation = _loc1_;
         if(!_loc2_)
         {
            addr83:
            BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _ArchitectNeedsSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_ || _loc3_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(_loc2_ || _loc3_)
            {
               this.motionPath = _loc1_;
               if(_loc2_)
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
         if(!(_loc3_ && _loc3_))
         {
            this.scrollAnimation_effectStart();
         }
      }
      
      public function __scrollAnimation_effectEnd(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.scrollAnimation_effectEnd();
         }
      }
      
      private function _ArchitectNeedsSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 2;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._ArchitectNeedsSkin_Group1_c(),this._ArchitectNeedsSkin_DataGroup1_i(),this._ArchitectNeedsSkin_Group2_c()];
                  §§goto(addr61);
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         addr61:
         if(_loc3_ && _loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _ArchitectNeedsSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.width = 16;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            §§goto(addr55);
         }
         _loc1_.mxmlContent = [this._ArchitectNeedsSkin_DynamicImageButton1_i()];
         if(!(_loc3_ && Boolean(this)))
         {
            addr55:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  addr65:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr65);
      }
      
      private function _ArchitectNeedsSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.visible = false;
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ && _loc3_)
               {
               }
               addr57:
               _loc1_.addEventListener("click",this.__leftButton_click);
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "leftButton";
                  if(_loc3_)
                  {
                     addr74:
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr91);
               }
               _loc1_.document = this;
               if(!_loc2_)
               {
                  §§goto(addr91);
               }
            }
            _loc1_.verticalCenter = 2;
            if(!_loc2_)
            {
               _loc1_.styleName = "architectNeedsButtonLeft";
               if(_loc3_)
               {
                  §§goto(addr57);
               }
               §§goto(addr74);
            }
            §§goto(addr57);
         }
         BindingManager.executeBindings(this,"leftButton",this.leftButton);
         addr91:
         this.leftButton = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         return _loc1_;
      }
      
      public function __leftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _ArchitectNeedsSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.layout = this._ArchitectNeedsSkin_HorizontalLayout1_i();
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr112);
                  }
                  _loc1_.id = "dataGroup";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                        §§goto(addr112);
                     }
                  }
               }
            }
            §§goto(addr106);
         }
         this.dataGroup = _loc1_;
         if(_loc2_)
         {
            addr106:
            BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            §§goto(addr112);
         }
         addr112:
         return _loc1_;
      }
      
      private function _ArchitectNeedsSkin_HorizontalLayout1_i() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc2_ || _loc2_)
         {
            _loc1_.useVirtualLayout = true;
            if(!_loc3_)
            {
               _loc1_.clipAndEnableScrolling = true;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.gap = 3;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr88);
               }
               _loc1_.verticalAlign = "middle";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr78);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || _loc2_)
         {
            addr78:
            _loc1_.requestedColumnCount = 3;
            if(_loc2_)
            {
               this.theLayout = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr88);
               }
            }
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"theLayout",this.theLayout);
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.checkScroll();
         }
      }
      
      private function _ArchitectNeedsSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 16;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectNeedsSkin_DynamicImageButton2_i()];
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _ArchitectNeedsSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.visible = false;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.verticalCenter = 2;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr101);
               }
            }
            addr91:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr106);
               }
            }
            §§goto(addr101);
         }
         _loc1_.styleName = "architectNeedsButtonRight";
         if(_loc3_)
         {
            _loc1_.addEventListener("click",this.__rightButton_click);
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "rightButton";
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr106);
            }
            addr101:
            this.rightButton = _loc1_;
            if(_loc3_)
            {
               addr106:
               BindingManager.executeBindings(this,"rightButton",this.rightButton);
            }
            return _loc1_;
         }
         §§goto(addr91);
      }
      
      public function __rightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.scrollToPosition(NavigationUnit.PAGE_RIGHT);
         }
      }
      
      public function ___ArchitectNeedsSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.creationComplete();
         }
      }
      
      private function _ArchitectNeedsSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_ || Boolean(this))
         {
            §§pop().§§slot[1] = [];
            if(_loc2_)
            {
               §§goto(addr97);
            }
            §§push(§§newactivation());
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_ || _loc2_)
         {
            §§goto(addr88);
         }
         addr97:
         §§push(§§newactivation());
         if(_loc2_ || _loc3_)
         {
            §§push(§§pop().§§slot[1]);
            if(!(_loc3_ && _loc1_))
            {
               addr89:
               §§push(0);
               if(_loc2_)
               {
                  §§pop()[§§pop()] = new Binding(this,function():String
                  {
                     var _loc1_:* = getStyle("tooltipLeft");
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"leftButton.toolTip");
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr96:
                  §§push(§§newactivation());
               }
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = getStyle("tooltipRight");
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"rightButton.toolTip");
               §§goto(addr96);
            }
            addr88:
            §§goto(addr89);
            §§push(1);
         }
         return §§pop().§§slot[1];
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._385593099dataGroup = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get leftButton() : DynamicImageButton
      {
         return this._1632457241leftButton;
      }
      
      public function set leftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1632457241leftButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1632457241leftButton = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftButton",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get motionPath() : SimpleMotionPath
      {
         return this._721040133motionPath;
      }
      
      public function set motionPath(param1:SimpleMotionPath) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._721040133motionPath;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._721040133motionPath = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get rightButton() : DynamicImageButton
      {
         return this._896282514rightButton;
      }
      
      public function set rightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._896282514rightButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr58:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rightButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr77);
         }
         this._896282514rightButton = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            §§goto(addr58);
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollAnimation() : Animate
      {
         return this._599151817scrollAnimation;
      }
      
      public function set scrollAnimation(param1:Animate) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._599151817scrollAnimation;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._599151817scrollAnimation = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get theLayout() : HorizontalLayout
      {
         return this._929968389theLayout;
      }
      
      public function set theLayout(param1:HorizontalLayout) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._929968389theLayout;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._929968389theLayout = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"theLayout",_loc2_,param1));
                        }
                     }
                  }
               }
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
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
   }
}

