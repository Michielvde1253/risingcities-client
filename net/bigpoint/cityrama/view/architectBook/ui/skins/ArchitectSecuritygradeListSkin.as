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
   import spark.components.List;
   import spark.core.NavigationUnit;
   import spark.effects.Animate;
   import spark.effects.animation.MotionPath;
   import spark.effects.animation.SimpleMotionPath;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class ArchitectSecuritygradeListSkin extends SparkSkin implements IBindingClient, IStateClient2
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
      
      public function ArchitectSecuritygradeListSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(_loc3_)
                     {
                     }
                     addr52:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc4_)
                     {
                        this.mx_internal::_bindings = [];
                        if(!_loc3_)
                        {
                           this.mx_internal::_watchers = [];
                           if(_loc4_ || _loc1_)
                           {
                           }
                           addr309:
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
                           if(_loc4_ || _loc1_)
                           {
                              addr342:
                              i = 0;
                              addr341:
                           }
                        }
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
                                 while(true)
                                 {
                                    if(§§pop() < §§pop().§§slot[1].length)
                                    {
                                       Binding(bindings[i]).execute();
                                       if(_loc3_ && _loc3_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc3_ && _loc2_)
                                       {
                                          continue loop1;
                                       }
                                       §§push(§§pop().§§slot[4]);
                                       if(!(_loc3_ && _loc1_))
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!_loc4_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc4_ || _loc2_))
                                       {
                                          continue;
                                       }
                                       §§pop().§§slot[4] = §§pop();
                                       if(!_loc3_)
                                       {
                                          break;
                                       }
                                    }
                                    return;
                                 }
                                 continue loop0;
                              }
                           }
                        }
                     }
                  }
                  addr131:
                  §§pop().§§slot[2] = [];
                  if(_loc4_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc3_ && _loc3_))
                     {
                        addr144:
                        §§pop().§§slot[3] = this;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           if(_watcherSetupUtil == null)
                           {
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_architectBook_ui_skins_ArchitectSecuritygradeListSkinWatcherSetupUtil");
                                    if(_loc4_ || _loc1_)
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_ && _loc3_)
                                       {
                                       }
                                    }
                                    §§goto(addr341);
                                 }
                                 §§pop().§§slot[5]["init"](null);
                                 addr187:
                                 if(_loc3_)
                                 {
                                 }
                                 addr293:
                                 this._ArchitectSecuritygradeListSkin_Animate1_i();
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    addr302:
                                    this.addEventListener("creationComplete",this.___ArchitectSecuritygradeListSkin_SparkSkin1_creationComplete);
                                    if(!_loc3_)
                                    {
                                       §§goto(addr309);
                                    }
                                 }
                                 §§goto(addr341);
                              }
                           }
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return ArchitectSecuritygradeListSkin[param1];
                           },bindings,watchers);
                           if(_loc4_ || _loc3_)
                           {
                              addr222:
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(_loc3_ && Boolean(this))
                              {
                              }
                              §§goto(addr302);
                           }
                           §§goto(addr341);
                        }
                        addr244:
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(!(_loc3_ && _loc2_))
                        {
                           addr266:
                           this.blendMode = "normal";
                           if(_loc4_ || _loc3_)
                           {
                           }
                           §§goto(addr302);
                        }
                        §§goto(addr293);
                     }
                     §§goto(addr342);
                  }
                  this.mxmlContent = [this._ArchitectSecuritygradeListSkin_Group1_c()];
                  if(!_loc3_)
                  {
                     this.currentState = "normal";
                     if(_loc4_ || _loc2_)
                     {
                        §§goto(addr293);
                     }
                     §§goto(addr309);
                  }
                  §§goto(addr302);
               }
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_ || _loc2_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_ || _loc2_)
                  {
                     super();
                     if(_loc4_)
                     {
                        addr95:
                        mx_internal::_document = this;
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(§§newactivation());
                           if(_loc4_ || _loc2_)
                           {
                              §§pop().§§slot[1] = this._ArchitectSecuritygradeListSkin_bindingsSetup();
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    §§goto(addr131);
                                 }
                                 §§goto(addr187);
                              }
                           }
                           §§goto(addr342);
                        }
                        §§goto(addr222);
                     }
                     §§goto(addr302);
                  }
                  §§goto(addr244);
               }
               §§goto(addr266);
            }
            §§pop().§§slot[3] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               §§goto(addr144);
            }
            §§goto(addr95);
         }
         §§goto(addr52);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            ArchitectSecuritygradeListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function scrollToPosition(param1:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Number = Number(this.dataGroup.layout.getHorizontalScrollPositionDelta(param1));
         if(!(_loc3_ && _loc3_))
         {
            §§push(_loc2_ == 0);
            if(_loc4_ || Boolean(param1))
            {
               §§push(!§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr76);
               }
            }
            §§pop();
            if(!(_loc3_ && Boolean(this)))
            {
               addr76:
               if(§§pop())
               {
                  if(_loc4_)
                  {
                  }
                  addr90:
                  this.scrollAnimation.play();
               }
               return;
               §§push(!this.scrollAnimation.isPlaying);
            }
            §§goto(addr90);
         }
         this.motionPath.valueBy = _loc2_;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr90);
         }
         §§goto(addr76);
      }
      
      private function scrollAnimation_effectStart() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.dataGroup.mouseChildren = false;
         }
      }
      
      private function scrollAnimation_effectEnd() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.dataGroup.mouseChildren = true;
            if(_loc1_)
            {
            }
            §§goto(addr28);
         }
         this.checkScroll();
         addr28:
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
               if(!_loc1_)
               {
                  this.checkScroll();
               }
            }
         }
      }
      
      private function checkScroll(param1:FlexEvent = null) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:Object = this.dataGroup.getElementAt(0);
         var _loc3_:Object = this.dataGroup.getElementAt(this.dataGroup.numElements - 1);
         if(_loc6_ || Boolean(param1))
         {
            if(this.dataGroup.numElements > 1)
            {
               if(!_loc5_)
               {
                  if(_loc2_)
                  {
                     if(!_loc5_)
                     {
                        §§push(this.leftButton);
                        if(_loc6_ || Boolean(this))
                        {
                           addr254:
                           §§push(this.leftButton);
                           if(_loc6_ || Boolean(_loc2_))
                           {
                              §§push(!this.dataGroup.scrollRect.containsRect(_loc2_.getBounds(this.dataGroup)));
                              if(_loc6_ || Boolean(this))
                              {
                                 addr253:
                                 §§push(§§pop());
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                    var _loc4_:* = §§pop();
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       §§pop().enabled = §§pop();
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          §§push(_loc4_);
                                          if(!(_loc5_ && Boolean(_loc2_)))
                                          {
                                             if(_loc6_)
                                             {
                                                §§pop().visible = §§pop();
                                                if(_loc5_ && Boolean(param1))
                                                {
                                                }
                                             }
                                             §§goto(addr258);
                                          }
                                          §§goto(addr257);
                                       }
                                       §§goto(addr256);
                                    }
                                    else
                                    {
                                       addr251:
                                    }
                                    addr255:
                                    addr256:
                                    addr257:
                                    §§pop().visible = §§pop();
                                    addr258:
                                    return;
                                    §§push(_loc4_);
                                 }
                                 _loc4_ = §§pop();
                              }
                              §§goto(addr253);
                              §§push(§§pop());
                           }
                           §§pop().enabled = §§pop();
                           §§goto(addr255);
                        }
                        this.rightButton.visible = _loc4_ = false;
                        addr221:
                        §§push(this.rightButton);
                        §§push(_loc4_);
                        if(!_loc5_)
                        {
                           _loc4_ = §§pop();
                           §§push(_loc4_);
                        }
                        §§pop().enabled = §§pop();
                        §§push(_loc4_);
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           §§goto(addr251);
                        }
                        §§goto(addr254);
                     }
                     addr140:
                     §§push(this.rightButton);
                     if(_loc6_ || Boolean(param1))
                     {
                        §§push(this.rightButton);
                        if(!_loc5_)
                        {
                           §§push(!this.dataGroup.scrollRect.containsRect(_loc3_.getBounds(this.dataGroup)));
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              addr210:
                              §§push(§§pop());
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 _loc4_ = §§pop();
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§pop().enabled = §§pop();
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       §§push(_loc4_);
                                       if(_loc6_)
                                       {
                                          if(_loc6_)
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc6_)
                                             {
                                             }
                                             addr216:
                                          }
                                          §§goto(addr258);
                                       }
                                       addr213:
                                       §§pop().visible = §§pop();
                                       if(_loc6_)
                                       {
                                          §§goto(addr216);
                                       }
                                       §§goto(addr258);
                                    }
                                    addr212:
                                    §§goto(addr213);
                                 }
                                 addr211:
                                 §§goto(addr212);
                                 §§push(_loc4_);
                              }
                              §§pop().enabled = §§pop();
                              §§goto(addr211);
                           }
                           addr209:
                           _loc4_ = §§pop();
                           §§goto(addr210);
                        }
                        addr208:
                        §§goto(addr209);
                        §§push(§§pop());
                     }
                     else
                     {
                        addr205:
                        §§push(this.rightButton);
                     }
                     §§goto(addr208);
                     §§push(true);
                  }
                  if(_loc3_)
                  {
                     if(_loc6_ || Boolean(this))
                     {
                        §§goto(addr140);
                     }
                  }
                  else
                  {
                     §§push(this.rightButton);
                  }
                  §§goto(addr205);
               }
            }
            else
            {
               §§push(this.leftButton);
            }
            §§goto(addr221);
            §§push(this.leftButton);
         }
         §§goto(addr216);
      }
      
      private function _ArchitectSecuritygradeListSkin_Animate1_i() : Animate
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Animate = new Animate();
         if(!_loc2_)
         {
            _loc1_.duration = 500;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.motionPaths = new <MotionPath>[this._ArchitectSecuritygradeListSkin_SimpleMotionPath1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
            §§goto(addr66);
         }
         _loc1_.addEventListener("effectStart",this.__scrollAnimation_effectStart);
         if(!_loc2_)
         {
            addr66:
            _loc1_.addEventListener("effectEnd",this.__scrollAnimation_effectEnd);
            if(_loc3_)
            {
               this.scrollAnimation = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
            BindingManager.executeBindings(this,"scrollAnimation",this.scrollAnimation);
            §§goto(addr84);
         }
         addr84:
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeListSkin_SimpleMotionPath1_i() : SimpleMotionPath
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SimpleMotionPath = new SimpleMotionPath();
         if(_loc2_ || _loc2_)
         {
            _loc1_.property = "horizontalScrollPosition";
            if(_loc2_ || _loc3_)
            {
               this.motionPath = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr52);
         }
         BindingManager.executeBindings(this,"motionPath",this.motionPath);
         addr52:
         return _loc1_;
      }
      
      public function __scrollAnimation_effectStart(param1:EffectEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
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
      
      private function _ArchitectSecuritygradeListSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._ArchitectSecuritygradeListSkin_Group2_c(),this._ArchitectSecuritygradeListSkin_Group3_i(),this._ArchitectSecuritygradeListSkin_Group4_c()];
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr82);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeListSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 16;
            if(_loc2_)
            {
               _loc1_.top = 8;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.left = 60;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr93);
                  }
               }
            }
            §§goto(addr80);
         }
         _loc1_.mxmlContent = [this._ArchitectSecuritygradeListSkin_DynamicImageButton1_i()];
         if(!(_loc3_ && _loc3_))
         {
            addr80:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr93);
         }
         addr93:
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeListSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(_loc3_ || _loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.styleName = "architectNeedsButtonLeft";
                  if(_loc3_)
                  {
                  }
               }
               addr86:
               this.leftButton = _loc1_;
               if(_loc3_)
               {
                  addr91:
                  BindingManager.executeBindings(this,"leftButton",this.leftButton);
               }
            }
            _loc1_.addEventListener("click",this.__leftButton_click);
            if(!_loc2_)
            {
               _loc1_.id = "leftButton";
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr86);
               }
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr86);
               }
            }
            §§goto(addr91);
         }
         return _loc1_;
      }
      
      public function __leftButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.scrollToPosition(NavigationUnit.PAGE_LEFT);
         }
      }
      
      private function _ArchitectSecuritygradeListSkin_Group3_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._ArchitectSecuritygradeListSkin_DataGroup1_i()];
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr85);
               }
            }
         }
         _loc1_.id = "mainGroup";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr85);
               }
            }
            this.mainGroup = _loc1_;
            if(_loc2_)
            {
               §§goto(addr85);
            }
         }
         addr85:
         BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.focusEnabled = false;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.layout = this._ArchitectSecuritygradeListSkin_HorizontalLayout1_i();
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.id = "dataGroup";
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr112);
                     }
                     addr91:
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr91);
                     }
                     §§goto(addr112);
                  }
               }
            }
            this.dataGroup = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr112);
         }
         BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
         addr112:
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeListSkin_HorizontalLayout1_i() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!_loc2_)
         {
            _loc1_.useVirtualLayout = true;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.clipAndEnableScrolling = true;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.verticalAlign = "top";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr90);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc2_)
            {
               _loc1_.requestedColumnCount = 1;
               if(_loc2_)
               {
               }
            }
            §§goto(addr84);
         }
         this.theLayout = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            addr84:
            BindingManager.executeBindings(this,"theLayout",this.theLayout);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.checkScroll();
         }
      }
      
      private function _ArchitectSecuritygradeListSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.top = 8;
            if(_loc2_ || _loc2_)
            {
               _loc1_.right = 60;
               if(_loc2_ || _loc3_)
               {
               }
               addr73:
               _loc1_.mxmlContent = [this._ArchitectSecuritygradeListSkin_DynamicImageButton2_i()];
               if(_loc2_)
               {
                  addr80:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
            _loc1_.document = this;
            addr88:
            return _loc1_;
         }
         _loc1_.width = 16;
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr73);
            }
         }
         §§goto(addr80);
      }
      
      private function _ArchitectSecuritygradeListSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.visible = false;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.styleName = "architectNeedsButtonRight";
                  if(_loc2_)
                  {
                     _loc1_.addEventListener("click",this.__rightButton_click);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "rightButton";
                        if(_loc2_)
                        {
                        }
                        addr80:
                        this.rightButton = _loc1_;
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  addr90:
                  BindingManager.executeBindings(this,"rightButton",this.rightButton);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr80);
         }
         return _loc1_;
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
      
      public function ___ArchitectSecuritygradeListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.creationComplete();
         }
      }
      
      private function _ArchitectSecuritygradeListSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr85);
            }
            §§push(§§newactivation());
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr85);
            }
         }
         addr85:
         §§push(§§newactivation());
         if(_loc2_)
         {
            §§push(§§pop().§§slot[1]);
            if(_loc2_ || _loc2_)
            {
               addr89:
               §§push(0);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop()[§§pop()] = new Binding(this,function():String
                  {
                     var _loc1_:* = getStyle("tooltipLeft");
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"leftButton.toolTip");
                  if(_loc3_ && _loc1_)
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
         §§push(§§pop().§§slot[1]);
         if(_loc2_)
         {
            §§goto(addr88);
         }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this._385593099dataGroup = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get leftButton() : DynamicImageButton
      {
         return this._1632457241leftButton;
      }
      
      public function set leftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1632457241leftButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr73);
         }
         this._1632457241leftButton = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftButton",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : Group
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._273241018mainGroup = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr65);
            }
         }
         addr73:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._721040133motionPath = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"motionPath",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr60);
            }
         }
         addr68:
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
               if(_loc3_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr77);
         }
         this._896282514rightButton = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rightButton",_loc2_,param1));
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
               if(_loc4_)
               {
               }
            }
            §§goto(addr51);
         }
         this._599151817scrollAnimation = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollAnimation",_loc2_,param1));
         addr51:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"theLayout",_loc2_,param1));
            }
            §§goto(addr77);
         }
         this._929968389theLayout = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr69);
               }
            }
         }
         addr77:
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
                  if(_loc4_ && Boolean(this))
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
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

