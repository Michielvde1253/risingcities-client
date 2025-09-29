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
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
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
   
   public class ArchitectResidentListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _1632457241leftButton:DynamicImageButton;
      
      private var _273241018mainGroup:Group;
      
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
      
      public function ArchitectResidentListSkin()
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
            if(_loc3_ || _loc1_)
            {
               §§pop().§§slot[1] = §§pop();
               addr280:
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc1_)
                  {
                  }
                  addr60:
                  §§push(null);
               }
               this.mxmlContent = [this._ArchitectResidentListSkin_HGroup1_c()];
               if(!(_loc4_ && _loc1_))
               {
                  addr292:
                  this.currentState = "normal";
                  if(!_loc4_)
                  {
                     addr297:
                     this._ArchitectResidentListSkin_Animate1_i();
                     if(!_loc4_)
                     {
                        addr301:
                        this.addEventListener("creationComplete",this.___ArchitectResidentListSkin_SparkSkin1_creationComplete);
                        if(_loc3_)
                        {
                        }
                     }
                     i = 0;
                     addr335:
                  }
                  addr339:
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
                              if(!(_loc3_ || _loc2_))
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(!_loc4_)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 if(_loc3_ || _loc1_)
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_)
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
               if(!_loc4_)
               {
                  §§goto(addr335);
               }
               §§goto(addr339);
            }
            addr61:
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || _loc2_)
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc1_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     addr85:
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ && _loc3_)
                     {
                     }
                     addr238:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc3_)
                     {
                        addr255:
                        this.minWidth = 40;
                        if(_loc3_)
                        {
                           addr260:
                           this.height = 42;
                           if(!(_loc4_ && Boolean(this)))
                           {
                              addr270:
                              this.blendMode = "normal";
                              if(_loc3_ || _loc1_)
                              {
                                 §§goto(addr280);
                              }
                           }
                           §§goto(addr339);
                        }
                        §§goto(addr297);
                     }
                  }
                  §§goto(addr280);
               }
               this.mx_internal::_bindingsBeginWithWord = {};
               if(_loc3_)
               {
                  super();
                  if(_loc3_)
                  {
                     mx_internal::_document = this;
                     if(_loc3_)
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[1] = this._ArchitectResidentListSkin_bindingsSetup();
                           if(!_loc4_)
                           {
                              §§push(§§newactivation());
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§pop().§§slot[2] = [];
                                 if(_loc3_)
                                 {
                                    §§push(§§newactivation());
                                    if(!_loc4_)
                                    {
                                       §§pop().§§slot[3] = this;
                                       if(_loc3_ || _loc3_)
                                       {
                                          if(_watcherSetupUtil == null)
                                          {
                                             if(_loc3_ || _loc3_)
                                             {
                                             }
                                          }
                                          addr200:
                                          _watcherSetupUtil.setup(this,function(param1:String):*
                                          {
                                             return target[param1];
                                          },function(param1:String):*
                                          {
                                             return ArchitectResidentListSkin[param1];
                                          },bindings,watchers);
                                          if(_loc3_ || _loc3_)
                                          {
                                          }
                                          §§goto(addr301);
                                       }
                                       §§goto(addr260);
                                    }
                                 }
                                 §§goto(addr255);
                              }
                              addr161:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_architectBook_ui_skins_ArchitectResidentListSkinWatcherSetupUtil");
                              if(_loc3_ || _loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr297);
                              }
                              §§goto(addr255);
                           }
                        }
                        addr181:
                        §§pop().§§slot[5]["init"](null);
                        if(!_loc4_)
                        {
                           §§goto(addr200);
                        }
                     }
                     §§goto(addr270);
                  }
                  §§goto(addr292);
               }
               mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr238);
               }
               §§goto(addr270);
            }
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§goto(addr161);
            }
            §§goto(addr181);
         }
         §§push(null);
         if(_loc3_)
         {
            §§pop().§§slot[3] = §§pop();
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§newactivation());
               if(!(_loc4_ && _loc1_))
               {
                  §§goto(addr60);
               }
               §§goto(addr181);
            }
            §§goto(addr85);
         }
         §§goto(addr61);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            ArchitectResidentListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr54);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc3_))
            {
               addr54:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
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
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(!§§pop());
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr65:
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        this.motionPath.valueBy = _loc2_;
                        if(_loc4_)
                        {
                        }
                     }
                     this.scrollAnimation.play();
                  }
                  §§goto(addr82);
               }
            }
            §§pop();
            if(_loc3_ || Boolean(param1))
            {
            }
            addr82:
            return;
         }
         §§goto(addr65);
         §§push(!this.scrollAnimation.isPlaying);
      }
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.dataGroup.mouseChildren = false;
         }
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.dataGroup.mouseChildren = true;
            if(_loc1_ || _loc2_)
            {
               this.checkScroll();
            }
         }
      }
      
      private function creationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.scrollAnimation.target = this.dataGroup.layout;
            if(!_loc1_)
            {
               this.scrollToPosition(NavigationUnit.HOME);
               if(_loc2_)
               {
               }
               §§goto(addr39);
            }
         }
         this.checkScroll();
         addr39:
      }
      
      private function checkScroll(param1:FlexEvent = null) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = this.dataGroup.getElementAt(0);
         var _loc3_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(!_loc6_)
         {
            if(this.dataGroup.numElements >= 1)
            {
               if(_loc5_ || Boolean(this))
               {
                  if(_loc2_)
                  {
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(this.leftButton);
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(this.leftButton);
                           if(_loc5_)
                           {
                              §§push(!this.dataGroup.scrollRect.containsRect(_loc2_.getBounds(this.dataGroup)));
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop());
                                 if(_loc5_)
                                 {
                                    var _loc4_:* = §§pop();
                                    if(_loc5_)
                                    {
                                       §§pop().enabled = §§pop();
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§push(_loc4_);
                                          if(!_loc6_)
                                          {
                                             if(!_loc6_)
                                             {
                                                §§pop().visible = §§pop();
                                                if(_loc5_)
                                                {
                                                }
                                                addr196:
                                             }
                                          }
                                          addr251:
                                          §§pop().visible = §§pop();
                                       }
                                       addr250:
                                       §§goto(addr251);
                                    }
                                    addr249:
                                    §§goto(addr250);
                                    §§push(_loc4_);
                                 }
                              }
                              else
                              {
                                 addr246:
                                 §§push(§§pop());
                              }
                              _loc4_ = §§pop();
                           }
                           addr248:
                           §§pop().enabled = §§pop();
                           §§goto(addr249);
                        }
                        this.rightButton.visible = _loc4_ = false;
                        addr220:
                        §§push(this.rightButton);
                        §§push(_loc4_);
                        if(!_loc6_)
                        {
                           _loc4_ = §§pop();
                           §§push(_loc4_);
                        }
                        §§pop().enabled = §§pop();
                        §§push(_loc4_);
                        if(_loc5_)
                        {
                           §§goto(addr246);
                        }
                        §§goto(addr248);
                     }
                     §§goto(addr252);
                  }
                  if(_loc3_)
                  {
                     if(_loc5_ || Boolean(_loc3_))
                     {
                     }
                     §§goto(addr196);
                  }
                  else
                  {
                     §§push(this.rightButton);
                  }
                  addr204:
                  this.rightButton.enabled = _loc4_ = true;
                  addr207:
                  §§pop().visible = _loc4_;
                  if(_loc5_ || Boolean(_loc2_))
                  {
                  }
                  addr252:
                  return;
                  addr203:
                  addr202:
                  addr199:
                  addr201:
               }
               §§push(this.rightButton);
               if(_loc5_ || Boolean(param1))
               {
                  §§push(this.rightButton);
                  if(_loc5_ || Boolean(this))
                  {
                     §§push(!this.dataGroup.scrollRect.containsRect(_loc3_.getBounds(this.dataGroup)));
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop());
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           _loc4_ = §§pop();
                           if(_loc5_ || Boolean(this))
                           {
                              §§pop().enabled = §§pop();
                              if(!_loc6_)
                              {
                                 §§push(_loc4_);
                                 if(!(_loc6_ && Boolean(_loc3_)))
                                 {
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       §§pop().visible = §§pop();
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§goto(addr196);
                                       }
                                    }
                                    §§goto(addr252);
                                 }
                              }
                           }
                           §§goto(addr207);
                        }
                        §§goto(addr204);
                     }
                     §§goto(addr203);
                  }
                  §§goto(addr202);
               }
               else
               {
                  §§goto(addr199);
               }
            }
            else
            {
               §§push(this.leftButton);
            }
            §§goto(addr220);
            §§push(this.leftButton);
         }
         §§goto(addr252);
      }
      
      private function _ArchitectResidentListSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(!_loc2_)
         {
            _loc1_.duration = 500;
            if(!_loc2_)
            {
               _loc1_.motionPaths = new <MotionPath>[this._ArchitectResidentListSkin_SimpleMotionPath1_i()];
               if(!_loc2_)
               {
                  _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
                  if(!_loc2_)
                  {
                     _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
                     if(!(_loc2_ && _loc2_))
                     {
                        this.scrollAnimation = _loc1_;
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr89);
               }
            }
         }
         BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
         addr89:
         return _loc1_;
      }
      
      private function _ArchitectResidentListSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_ || _loc2_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(_loc2_ || _loc2_)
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
         if(_loc2_)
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
      
      private function _ArchitectResidentListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 2;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._ArchitectResidentListSkin_Group1_c(),this._ArchitectResidentListSkin_Group2_i(),this._ArchitectResidentListSkin_Group3_c()];
                  addr57:
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr57);
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _ArchitectResidentListSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 16;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ArchitectResidentListSkin_DynamicImageButton1_i()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr69);
               }
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr66:
               _loc1_.document = this;
               §§goto(addr69);
            }
         }
         addr69:
         return _loc1_;
      }
      
      private function _ArchitectResidentListSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_)
         {
            _loc1_.visible = false;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr106);
                  }
                  §§goto(addr100);
               }
               §§goto(addr90);
            }
            _loc1_.styleName = "architectNeedsButtonLeft";
            if(_loc3_)
            {
            }
            addr90:
            this.leftButton = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr100:
               BindingManager.executeBindings(this,"leftButton",this.leftButton);
               §§goto(addr106);
            }
            addr106:
            return _loc1_;
         }
         _loc1_.addEventListener("click",this.__leftButton_click);
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "leftButton";
            if(_loc2_)
            {
               §§goto(addr73);
            }
            §§goto(addr100);
         }
         §§goto(addr73);
      }
      
      public function __leftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _ArchitectResidentListSkin_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._ArchitectResidentListSkin_BriskImageDynaLib1_c(),this._ArchitectResidentListSkin_DataGroup1_i()];
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "mainGroup";
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               addr67:
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr72:
                  this.mainGroup = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr88);
               }
               BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
               addr88:
               return _loc1_;
            }
         }
         §§goto(addr72);
      }
      
      private function _ArchitectResidentListSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "options_frame";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popups_optionsPopup";
               if(_loc2_ || Boolean(this))
               {
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectResidentListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(!_loc3_)
                  {
                     _loc1_.layout = this._ArchitectResidentListSkin_HorizontalLayout1_i();
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr112);
            }
            _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.id = "dataGroup";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr106);
                  }
                  §§goto(addr96);
               }
            }
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            addr96:
            this.dataGroup = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr106:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            §§goto(addr112);
         }
         addr112:
         return _loc1_;
      }
      
      private function _ArchitectResidentListSkin_HorizontalLayout1_i() : HorizontalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.useVirtualLayout = true;
            if(!_loc3_)
            {
               _loc1_.clipAndEnableScrolling = true;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.gap = 2;
                  if(!_loc3_)
                  {
                     _loc1_.columnWidth = 40;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr66);
               }
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr66);
            }
            addr66:
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc2_)
            {
               _loc1_.requestedColumnCount = 1;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr104);
            }
            this.theLayout = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr104);
         }
         BindingManager.executeBindings(this,"theLayout",this.theLayout);
         addr104:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.checkScroll();
         }
      }
      
      private function _ArchitectResidentListSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.width = 16;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._ArchitectResidentListSkin_DynamicImageButton2_i()];
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr69);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         addr69:
         return _loc1_;
      }
      
      private function _ArchitectResidentListSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || _loc3_)
         {
            _loc1_.visible = false;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr78:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr90:
                        _loc1_.document = this;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  this.rightButton = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               addr105:
               BindingManager.executeBindings(this,"rightButton",this.rightButton);
            }
            return _loc1_;
         }
         _loc1_.styleName = "architectNeedsButtonRight";
         if(_loc2_)
         {
            _loc1_.addEventListener("click",this.__rightButton_click);
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "rightButton";
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr78);
               }
               §§goto(addr105);
            }
         }
         §§goto(addr90);
      }
      
      public function __rightButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_RIGHT);
         }
      }
      
      public function ___ArchitectResidentListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.creationComplete();
         }
      }
      
      private function _ArchitectResidentListSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc1_)
                  {
                     addr85:
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("tooltipLeft");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"leftButton.toolTip");
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr92:
                        §§push(§§newactivation());
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("tooltipRight");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"rightButton.toolTip");
                     §§goto(addr92);
                  }
                  §§goto(addr94);
               }
               §§goto(addr81);
            }
            §§push(§§newactivation());
            if(!_loc2_)
            {
               addr81:
               §§push(§§pop().§§slot[1]);
               if(!_loc2_)
               {
                  §§goto(addr85);
                  §§push(1);
               }
               §§goto(addr94);
            }
         }
         addr94:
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_)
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
         addr67:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1632457241leftButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : Group
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._273241018mainGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._273241018mainGroup = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr42);
               }
            }
         }
         addr50:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._721040133motionPath = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get rightButton() : DynamicImageButton
      {
         return this._896282514rightButton;
      }
      
      public function set rightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._896282514rightButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._896282514rightButton = param1;
                  if(!_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rightButton",_loc2_,param1));
         addr51:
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
            }
            §§goto(addr77);
         }
         this._599151817scrollAnimation = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr69);
               }
            }
         }
         addr77:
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._929968389theLayout = param1;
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"theLayout",_loc2_,param1));
         addr67:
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

